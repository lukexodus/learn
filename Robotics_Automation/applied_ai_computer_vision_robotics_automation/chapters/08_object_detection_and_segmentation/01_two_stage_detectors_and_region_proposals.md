## Two-Stage Detectors and Region Proposals


### Overview

Two-stage detectors decompose object detection into a proposal generation stage (identifying candidate regions likely to contain objects) followed by a classification-and-refinement stage (assigning class labels and refining bounding box coordinates for each proposal). This architectural family — R-CNN through Faster R-CNN and its descendants — established many of the core concepts (anchors, RoI pooling, region proposal networks) that remain foundational to modern detection systems, including single-stage detectors that borrow concepts developed within this lineage.

### R-CNN: The Original Formulation

**[Confirmed]** R-CNN (Girshick et al., 2014) used an external, non-learned region proposal algorithm (Selective Search, a classical hierarchical segmentation-merging method) to generate approximately 2000 candidate regions per image, then independently ran each cropped and resized region through a CNN feature extractor followed by an SVM classifier per class, with a separate bounding-box regressor refining proposal coordinates.

**[Confirmed]** R-CNN's core practical limitation was computational: running a full CNN forward pass independently for each of roughly 2000 proposals per image made both training and inference extremely slow, since heavily overlapping proposals redundantly recomputed CNN features over largely shared image content — this specific inefficiency directly motivated the subsequent Fast R-CNN redesign.

### Fast R-CNN: Shared Feature Computation

**[Confirmed]** Fast R-CNN's key architectural change was computing CNN features **once** for the entire image, then extracting per-proposal features from this single shared feature map via **RoI (Region of Interest) Pooling**, rather than recomputing full CNN features per proposal — this eliminated the massive redundant computation that made R-CNN slow.

#### RoI Pooling

Given a proposal region (defined in original image coordinates) and the full-image convolutional feature map, RoI Pooling maps the proposal onto the feature map's spatial grid, divides the resulting (potentially non-integer-sized) region into a fixed number of sub-regions (e.g., $7\times7$), and applies max pooling within each sub-region to produce a fixed-size output regardless of the original proposal's size and aspect ratio:

$$\text{RoIPool}(\text{proposal}, \text{feature map}) \to \text{fixed-size feature vector}$$

**[Confirmed]** This fixed-size output is what allows a shared, fixed-architecture fully-connected classification head to process proposals of arbitrary original size and aspect ratio, resolving the dimensional mismatch that would otherwise prevent a single downstream network from handling variably-sized region proposals.

```mermaid
flowchart TD
    A[Input image] --> B[CNN backbone: single shared forward pass]
    B --> C[Full-image convolutional feature map]
    D[External region proposals, e.g. Selective Search] --> E[RoI Pooling: project proposals onto feature map]
    C --> E
    E --> F[Fixed-size per-proposal feature vector]
    F --> G[FC layers: classification + bbox regression heads]
```

**[Confirmed]** Fast R-CNN still relied on an external, non-learned proposal method (Selective Search) as an input, meaning proposal generation itself remained a non-differentiable, CPU-bound bottleneck external to the trainable network — this remaining bottleneck was the specific limitation addressed by Faster R-CNN.

### Faster R-CNN: The Region Proposal Network (RPN)

**[Confirmed]** Faster R-CNN's core contribution was replacing the external, non-learned proposal mechanism with a **Region Proposal Network (RPN)** — a small, fully convolutional network operating directly on the shared backbone feature map, trained jointly with the detection head, making the entire pipeline (feature extraction, proposal generation, classification, box refinement) end-to-end trainable and eliminating the external Selective Search dependency.

#### Anchors: The RPN's Core Mechanism

At each spatial location of the backbone feature map, the RPN evaluates a fixed set of predefined reference boxes called **anchors**, typically spanning multiple scales and aspect ratios (e.g., 3 scales × 3 aspect ratios = 9 anchors per spatial location):

```mermaid
flowchart TD
    A[Backbone feature map, spatial grid] --> B[At each grid location: evaluate k anchors, e.g. 9]
    B --> C[Objectness classification: 2 scores per anchor, object vs background]
    B --> D[Box regression: 4 coordinate offsets per anchor]
    C --> E[Rank anchors by objectness score]
    D --> E
    E --> F[Apply predicted offsets to anchor boxes]
    F --> G[Non-Maximum Suppression to remove redundant overlapping proposals]
    G --> H[Top-N proposals passed to RoI head]
```

For each anchor, the RPN predicts (1) an **objectness score** — a binary classification of whether the anchor contains an object of any class versus background — and (2) **bounding box regression offsets** refining the anchor's coordinates toward a tighter fit around any object present:

$$t_x = (x - x_a)/w_a, \quad t_y = (y-y_a)/h_a, \quad t_w = \log(w/w_a), \quad t_h = \log(h/h_a)$$

where $(x,y,w,h)$ are the predicted box parameters and $(x_a,y_a,w_a,h_a)$ are the anchor's parameters — this parameterization, predicting relative offsets from a known reference box rather than absolute coordinates directly, is standard practice since it normalizes the regression target scale and is generally documented as easier to optimize than direct absolute coordinate regression.

**[Confirmed]** The RPN's anchor-based design allows a single, relatively lightweight convolutional network (sliding a small classifier and regressor over the shared feature map) to efficiently generate a large number of candidate regions across the image at multiple scales and aspect ratios, replacing thousands of CPU-based Selective Search region proposals with a fast, GPU-computable, and end-to-end trainable alternative — this was the specific innovation that both improved detection accuracy (via joint training with the downstream task) and dramatically improved inference speed relative to Fast R-CNN plus Selective Search.

### Anchor Assignment During Training

During RPN training, anchors are labeled as positive or negative training examples based on their overlap (Intersection over Union, IoU) with ground-truth boxes: **[Confirmed]** the standard scheme (as in the original Faster R-CNN formulation) assigns positive labels to anchors with IoU above a high threshold (commonly 0.7) with any ground-truth box, negative labels to anchors with IoU below a low threshold (commonly 0.3) with all ground-truth boxes, and anchors in between are typically excluded from the training loss (neither definitively positive nor negative) to avoid ambiguous supervision signal.

### RoI Align: Addressing RoI Pooling's Quantization Error

**[Confirmed]** RoI Pooling's mapping of continuous proposal coordinates onto the discrete feature map grid involves rounding (quantization) at multiple stages, introducing small misalignments between the pooled features and the proposal's true spatial location — a minor issue for classification but a documented meaningful source of error for tasks requiring precise pixel-level spatial alignment, such as instance segmentation mask prediction. **RoI Align**, introduced in Mask R-CNN, replaces this quantized pooling with bilinear interpolation to sample feature values at precise (non-quantized) spatial locations, avoiding the rounding-induced misalignment:

$$\text{RoIAlign uses bilinear interpolation at exact sampling points, no rounding of proposal boundaries to the feature grid}$$

**[Confirmed]** This refinement was specifically documented to produce a substantial improvement in mask prediction accuracy for Mask R-CNN relative to using RoI Pooling for the same task, precisely because pixel-level segmentation accuracy is far more sensitive to small spatial misalignments than bounding-box-level classification and regression are.

#### Diagram: RoI Pooling vs. RoI Align (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 600 240">
<text x="300" y="24" font-size="16" text-anchor="middle" font-weight="bold">RoI Pooling vs RoI Align (svg_diagram)</text>
<g transform="translate(40,50)">
<text x="100" y="-10" font-size="12" text-anchor="middle">RoI Pooling (quantized)</text>
<rect x="0" y="0" width="200" height="150" fill="none" stroke="#ccc" />
<rect x="15" y="20" width="170" height="115" fill="none" stroke="#4A90D9" stroke-width="2" stroke-dasharray="3" />
<rect x="10" y="15" width="180" height="120" fill="none" stroke="#E27D60" stroke-width="2" />
<text x="100" y="170" font-size="9" text-anchor="middle">grid snapped to nearest integer pixel</text>
</g>
<g transform="translate(320,50)">
<text x="100" y="-10" font-size="12" text-anchor="middle">RoI Align (bilinear)</text>
<rect x="0" y="0" width="200" height="150" fill="none" stroke="#ccc" />
<rect x="15" y="20" width="170" height="115" fill="none" stroke="#57A773" stroke-width="2" />
<circle cx="15" cy="20" r="3" fill="#57A773" />
<circle cx="185" cy="135" r="3" fill="#57A773" />
<text x="100" y="170" font-size="9" text-anchor="middle">exact boundary, sub-pixel sampling points</text>
</g>
</svg>

### Mask R-CNN: Extending to Instance Segmentation

**[Confirmed]** Mask R-CNN extends Faster R-CNN by adding a parallel, small fully convolutional network branch predicting a per-pixel binary segmentation mask for each detected RoI, in addition to the existing classification and box regression branches — this multi-task design (classification + box regression + mask prediction, all sharing the same backbone and RoI-extracted features) is what enables the same overall architecture to produce instance-level segmentation masks rather than bounding boxes alone, with RoI Align (rather than RoI Pooling) being a necessary supporting change for the mask branch's pixel-level accuracy requirements.

### Two-Stage vs. Single-Stage: The Fundamental Trade-off

**[Confirmed]** The general, well-documented trade-off between two-stage and single-stage (e.g., YOLO, SSD, RetinaNet) detectors is that two-stage detectors have historically achieved higher accuracy, particularly for small or difficult objects, at the cost of slower inference speed due to the sequential proposal-then-classify pipeline, while single-stage detectors directly predict boxes and classes in a single forward pass, trading some accuracy for substantially faster inference — though **[Inference]** this accuracy gap has narrowed considerably over successive generations of single-stage detector research (e.g., through innovations like Focal Loss addressing single-stage detectors' foreground-background class imbalance), such that the practical accuracy advantage of two-stage approaches, while still often present, is generally smaller today than in the earlier RPN/YOLOv1-v2 era, and the specific magnitude of any remaining gap is dataset- and configuration-dependent rather than a fixed universal figure.

### Detector Family Selection Guide

```mermaid
flowchart TD
    A[Detection Task Requirements] --> B{Real-time inference required, e.g. onboard robot control loop?}
    B -->|Yes, hard latency constraint| C[Consider single-stage detector instead]
    B -->|No, offline/near-real-time acceptable| D{Need instance segmentation masks, not just boxes?}
    D -->|Yes| E[Mask R-CNN, RoI Align required]
    D -->|No, boxes sufficient| F{Maximum accuracy priority, especially small/dense objects?}
    F -->|Yes| G[Faster R-CNN with FPN backbone]
    F -->|No, balanced speed/accuracy| H[Consider single-stage detector as alternative]
```

### Relevance to Robotics Perception

**[Inference]** Two-stage detectors remain relevant in robotics contexts where inference can be performed offline or with more generous latency budgets than a tight real-time control loop allows (e.g., periodic scene analysis, quality inspection stations with dedicated processing time per part, offline annotation-assisted data pipelines), particularly when instance segmentation masks (via Mask R-CNN) rather than bounding boxes alone are needed for precise object boundary information relevant to manipulation planning or precise measurement tasks — whereas robotics applications with hard real-time constraints (obstacle avoidance during motion, high-frame-rate visual servoing) more commonly favor single-stage detectors specifically for their lower and more predictable inference latency.

**Related Topics**

- Single-stage detectors: YOLO, SSD, RetinaNet, and Focal Loss
- Feature Pyramid Networks for multi-scale two-stage detection
- Non-Maximum Suppression and its variants (Soft-NMS)
- Mask R-CNN and instance segmentation architectures
- Anchor-free detection methods as an alternative to anchor-based RPNs
- Loss function design for detection: classification, box regression, and objectness
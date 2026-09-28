## Software Architecture for Learning-Based Perception


### Overview

Software architecture for learning-based perception concerns how neural network-driven perception components — object detection, semantic segmentation, depth estimation, sensor fusion — are structured, integrated, and isolated within a robot's broader software stack. Unlike a standalone ML inference service, robotic perception architecture must satisfy hard real-time constraints, integrate with non-learned safety layers, tolerate model uncertainty gracefully, and remain testable and upgradable independently of the rest of the control stack.

### Architectural Goals for Learning-Based Perception

**Key Points**

- **Deterministic timing boundaries around non-deterministic inference**: Neural network inference latency can vary based on scene complexity or hardware contention, so the surrounding architecture must enforce timeout and deadline behavior rather than assuming constant latency.
- **Isolation of learned components from safety-critical control**: A common architectural pattern places the perception model's output through an independent, non-learned safety layer (e.g., a geometric collision check) rather than allowing the learned model's output to directly drive actuation.
- **Graceful degradation under model uncertainty**: The architecture must define explicit behavior when the perception model reports low confidence or produces no valid output within its deadline, rather than silently propagating a stale or invalid result downstream.
- **Independent upgradability**: Perception models are typically updated on a faster cadence than the rest of the software stack (see model versioning practices), so the architecture should allow model swaps without requiring changes to unrelated control logic.
- **Explainability and debuggability**: Because neural network failures are often harder to root-cause than traditional logic errors, the architecture typically includes hooks for capturing raw input, intermediate activations, or attention maps for post-hoc analysis of field failures.

### Layered Architecture Pattern

A common architectural pattern separates learning-based perception into distinct layers with well-defined interfaces:

```mermaid
flowchart TD
    A[Raw Sensor Streams] --> B[Preprocessing Layer]
    B --> C[Inference Engine - Neural Network]
    C --> D[Postprocessing / Decoding Layer]
    D --> E[Confidence and Sanity Check Layer]
    E --> F{Confidence Above Threshold?}
    F -->|Yes| G[Perception Output to Planning/Control]
    F -->|No| H[Fallback Behavior Trigger]
    E --> I[Independent Safety Layer - Non-Learned]
    I --> J[Actuation Gate]
    G --> J
    H --> J
```

The presence of an **independent, non-learned safety layer** running in parallel with (rather than downstream of) the learned perception pipeline is a defining architectural characteristic distinguishing safety-relevant robotic perception systems from typical ML-serving architectures, since it ensures a geometric or rule-based check can veto an unsafe action even if the learned model fails silently.

### Preprocessing and Input Validation

The preprocessing layer is responsible for transforming raw sensor data into the format expected by the inference engine, and for validating input sanity before it reaches the model:

- **Input range and format validation**: Rejecting or flagging malformed sensor input (e.g., a corrupted camera frame, an out-of-range LiDAR point cloud) before it is passed to inference, since a model's behavior on invalid input is generally undefined and untested.
- **Normalization and format conversion**: Applying the same normalization, resizing, and color-space conversion used during training, since a mismatch between training-time and inference-time preprocessing is a well-documented source of silent accuracy degradation.
- **Sensor synchronization**: For multi-sensor fusion models (e.g., combining camera and LiDAR), ensuring input streams are time-aligned within an acceptable tolerance before fusion, since misaligned inputs can produce systematically incorrect fused output.

### Inference Engine Integration

The inference engine layer wraps the actual neural network execution, typically via a hardware-optimized runtime (TensorRT, TFLite, ONNX Runtime) as discussed in onboard model deployment practice. Architectural considerations at this layer include:

- **Deadline-bounded execution**: Wrapping inference calls with an enforced timeout, so a slow or hung inference call cannot indefinitely block the downstream perception-to-control pipeline.
- **Resource isolation**: Running inference on a dedicated accelerator (GPU/NPU) or in a resource-isolated process/container to prevent contention with other real-time processes sharing the compute platform.
- **Batching and pipelining strategy**: Deciding whether to process sensor frames individually (lower latency, simpler reasoning about timing) or in small batches (potentially higher throughput but added latency), a trade-off usually resolved in favor of low latency for real-time robotic perception.

### Postprocessing, Confidence, and Sanity Checking

Raw model output (e.g., bounding boxes, segmentation masks, depth maps) typically requires postprocessing before it is usable by downstream planning and control:

- **Decoding raw network output**: Converting raw tensor output into structured, semantically meaningful objects (e.g., non-maximum suppression for object detection, converting a segmentation mask to labeled regions).
- **Confidence thresholding**: Filtering or flagging detections below a calibrated confidence threshold, with the threshold itself treated as a tunable, versioned parameter rather than a hardcoded constant.
- **Temporal consistency checking**: Comparing current-frame output against recent history to flag physically implausible discontinuities (e.g., an object's reported position jumping in a way inconsistent with plausible motion), which can indicate a transient model failure rather than a genuine scene change.
- **Cross-sensor consistency checking**: Where multiple independent sensing modalities are available, comparing their outputs for agreement and flagging significant disagreement as a signal warranting conservative fallback behavior.

**Example** — a simplified confidence and sanity-check gate before output is passed downstream:

```plaintext
def postprocess_detection(raw_output, confidence_threshold=0.7,
                           prior_detections=None):
    detections = decode_boxes(raw_output)
    detections = [d for d in detections
                  if d.confidence >= confidence_threshold]

    if prior_detections is not None:
        detections = filter_temporally_inconsistent(
            detections, prior_detections, max_jump_m=0.5)

    if len(detections) == 0 and raw_output.mean_confidence < 0.3:
        raise PerceptionLowConfidenceError(
            "Overall scene confidence below safety threshold"
        )

    return detections
```

### Fallback and Degradation Strategies

When the confidence/sanity check layer determines that perception output cannot be trusted, the architecture must define explicit fallback behavior rather than leaving it implicit:

| Degradation Level | Trigger | Typical Fallback |
| --- | --- | --- |
| Minor | Single-frame low confidence | Hold last valid output for bounded duration |
| Moderate | Sustained low confidence over N frames | Reduce robot speed, increase safety margins |
| Severe | No valid perception output within deadline | Trigger safe-stop via independent safety layer |
| Sensor-level failure | Sensor dropout or malformed input stream | Fall back to remaining sensor modalities if available, else safe-stop |

Explicitly documenting these degradation levels and their triggers connects directly to the technical documentation and traceability practices covering fail-safe behavior, since an undocumented implicit fallback is a common source of unexpected field behavior.

### Multi-Model and Sensor Fusion Architectures

Robotic perception systems frequently combine multiple models or sensing modalities rather than relying on a single monolithic model:

- **Early fusion**: Combining raw or lightly processed data from multiple sensors before a single model performs joint inference, potentially improving accuracy but tightly coupling the model to a specific sensor configuration.
- **Late fusion**: Running separate models per sensor modality and combining their outputs at the decision level, offering more architectural flexibility (e.g., independently upgrading the camera-based model without retraining the LiDAR-based model) at some cost to potential accuracy compared to early fusion.
- **Redundant/voting architectures**: Running independent models or algorithms performing the same perception task and using agreement/disagreement between them as an additional safety signal, distinct from pure accuracy-maximizing fusion.

[Inference] Late fusion and redundant/voting architectures are more common in safety-relevant robotic perception systems than early fusion, since the architectural flexibility and the explicit disagreement signal they provide are generally considered to outweigh the potential accuracy advantage of tightly coupled early fusion, though the specific choice depends on the sensing modalities and performance requirements involved.

### Debuggability and Field Failure Analysis

Because learning-based components can fail in ways that are harder to root-cause than deterministic logic, the architecture typically includes:

- **Structured logging of intermediate perception state**: Recording confidence scores, decoded detections, and sanity-check outcomes (not just final actuation commands) to telemetry, enabling reconstruction of the perception pipeline's behavior during field failure investigation.
- **Triggered raw sensor capture**: Automatically capturing and uploading raw sensor snapshots when a low-confidence or sanity-check failure event occurs, feeding directly into the field-data feedback loop for retraining or scenario regression suite expansion.
- **Replay/offline reprocessing capability**: Architecting the perception pipeline so captured raw sensor data can be replayed offline against updated model versions, supporting root-cause analysis and regression verification without requiring new field data collection.

### Common Anti-Patterns

- **Direct actuation from raw model output**: Allowing a learned model's output to drive actuators without an independent non-learned safety check, removing the ability to catch a silent model failure before it causes unsafe motion.
- **Unbounded inference latency**: Omitting a deadline/timeout mechanism around inference calls, allowing a slow inference cycle to stall the entire perception-to-control pipeline.
- **Implicit, undocumented fallback behavior**: Handling low-confidence or failure cases with ad hoc code paths that are not explicitly documented or tested, making the actual fail-safe behavior unclear to reviewers and auditors.
- **Preprocessing/training mismatch**: Allowing inference-time preprocessing to drift from training-time preprocessing (e.g., a different image resize method), causing silent accuracy degradation that is difficult to detect without dedicated consistency testing.

**Related Topics**

- Model versioning and deployment for onboard AI
- MLOps pipelines for perception and learning models
- Sensor fusion architectures (early vs. late fusion)
- Technical documentation standards for fail-safe and degraded-mode behavior
- Traceability between requirements, code, and tests
- Feedback loops from field data to development
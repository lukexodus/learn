## MLOps Pipelines for Perception and Learning Models


### Overview

MLOps is the discipline of applying DevOps-style automation, versioning, and monitoring to the machine learning lifecycle — data collection, training, evaluation, deployment, and monitoring of models in production. In robotics, MLOps most commonly governs perception models (object detection, semantic segmentation, SLAM-adjacent learned components) and increasingly learning-based control or planning models. Robotic MLOps differs from typical MLOps in that the "production" environment is a physical, resource-constrained edge device operating in an open, unpredictable environment, and a model regression can translate directly into unsafe physical behavior rather than a degraded recommendation or classification metric.

### Why Robotics MLOps Differs from General MLOps

**Key Points**

- **Edge deployment constraints**: Perception models typically run on resource-constrained onboard compute (embedded GPUs, NPUs) with strict latency and power budgets, requiring model optimization steps (quantization, pruning, distillation) not always central to cloud-serving MLOps.
- **Data comes from the physical world, not user interactions**: Training data originates from sensor logs (camera, LiDAR, radar) collected during robot operation, requiring specialized data pipelines for large binary sensor data rather than typical tabular or text data.
- **Distribution shift is physical, not just statistical**: A perception model trained in one lighting condition, geography, or sensor configuration can degrade sharply when deployed to a physically different environment, making out-of-distribution detection especially safety-relevant.
- **Model updates interact with the safety case**: A perception model that feeds a safety-relevant decision (e.g., obstacle detection for collision avoidance) may require re-validation of the safety case upon retraining, not just an accuracy metric check.
- **Simulation-to-reality gap**: Models trained partly or fully on simulated data must be validated against real sensor data before field deployment, since simulated sensor noise characteristics rarely match physical sensors exactly.

### The Robotics MLOps Lifecycle

```mermaid
flowchart TD
    A[Sensor Data Collection - Fleet] --> B[Data Ingestion and Storage]
    B --> C[Data Labeling / Auto-labeling]
    C --> D[Dataset Versioning]
    D --> E[Model Training]
    E --> F[Offline Evaluation - Held-out Dataset]
    F --> G[Simulation-based Evaluation]
    G --> H[Model Optimization - Quantization/Pruning]
    H --> I[Hardware-in-the-Loop Evaluation]
    I --> J{Meets Deployment Criteria?}
    J -->|Yes| K[Staged Fleet Rollout - Shadow Mode]
    J -->|No| E
    K --> L[Production Monitoring]
    L --> M[Drift Detection]
    M -->|Drift Detected| A
```

### Data Pipeline Considerations

Sensor data from a robot fleet is typically large, high-dimensional, and continuously generated, requiring pipeline design distinct from typical enterprise ML data pipelines:

- **Selective data upload**: Rather than uploading all raw sensor data continuously (often infeasible given bandwidth constraints), robots commonly run onboard triggers that flag "interesting" segments (e.g., near-misses, low model confidence events, novel scenes) for upload, a pattern sometimes called "data flywheel" or "active data collection."
- **Dataset versioning**: Tools such as DVC (Data Version Control) or specialized data lakehouse systems track exactly which sensor data snapshots were used to train a given model version, so a model's provenance is fully reconstructable.
- **Labeling pipelines**: Combining human annotation (for novel or safety-critical scenarios) with auto-labeling (using a prior model version or simulation ground truth) to scale label production, with mechanisms to periodically audit auto-labeled data quality.

**Example** — a dataset versioning manifest tying a training run to specific data snapshots:

```plaintext
model_version: perception-v4.2.0
training_dataset:
  dvc_hash: 3a91cf...
  snapshot_date: 2026-06-14
  source_fleets: [fleet-batac-01, fleet-batac-03]
  scenario_tags: [rain, low_light, occluded_pedestrian]
base_model_version: perception-v4.1.3
```

### Model Training and Experiment Tracking

Experiment tracking tools (MLflow, Weights & Biases, DVC pipelines) record hyperparameters, training data version, code commit hash, and resulting metrics for every training run, enabling reproducibility and comparison across iterations. In a robotics context, tracked metrics typically extend beyond standard ML metrics (accuracy, mAP, IoU) to include:

- Inference latency on the actual target embedded hardware, not just a development GPU.
- Performance stratified by scenario tag (e.g., accuracy specifically in rain, low-light, or occlusion conditions), since aggregate accuracy can mask safety-relevant weaknesses in specific operating conditions.
- Model size and memory footprint against the embedded deployment budget.

### Model Optimization for Edge Deployment

Because perception models typically run on constrained onboard hardware, an optimization stage is a standard part of the robotics MLOps pipeline, distinct from a cloud-serving pipeline where a model might run largely unmodified on ample GPU resources:

1. **Quantization**: Reducing numeric precision (e.g., FP32 to INT8) to reduce memory footprint and increase inference speed, typically followed by an accuracy-regression check to confirm the quantized model still meets the required accuracy threshold.
2. **Pruning**: Removing redundant network weights or structures to reduce model size, again followed by regression evaluation.
3. **Knowledge distillation**: Training a smaller "student" model to approximate a larger, more accurate "teacher" model's behavior, useful when the teacher model exceeds the target hardware's compute budget.
4. **Hardware-specific compilation**: Using tools such as TensorRT (NVIDIA), TFLite, or ONNX Runtime with hardware-specific execution providers to compile the model for the specific embedded accelerator present on the robot.

### Evaluation Beyond Aggregate Accuracy

**Key Points**

- **Simulation-based evaluation**: Running the candidate model within a simulated environment against scripted or procedurally generated scenarios, particularly rare or hazardous edge cases that are difficult or unsafe to collect real data for (e.g., a child suddenly entering the robot's path).
- **Shadow mode evaluation**: Deploying a new model version onboard the physical robot so it runs and logs predictions in parallel with the currently active production model, without its outputs controlling actuators, allowing real-world evaluation without safety risk.
- **Scenario-based regression suites**: Maintaining a curated, versioned set of known-difficult scenarios (analogous to a software regression test suite) that every candidate model must pass before promotion, preventing regression on previously-fixed failure modes.
- **Confidence calibration checks**: Verifying that the model's reported confidence scores are well-calibrated, since a downstream safety system may rely on confidence thresholds to decide when to defer to a more conservative fallback behavior.

### Staged Fleet Rollout for Models

Model deployment to a physical fleet typically follows a staged rollout pattern analogous to canary deployment in software:

| Stage | Description | Rollback Trigger |
| --- | --- | --- |
| Shadow mode | New model runs in parallel, no actuator control | Any crash or resource exhaustion |
| Canary units | Small subset of fleet, new model in control | Divergence from shadow-mode baseline metrics beyond threshold |
| Staged rollout | Gradually increasing fleet percentage | Fleet-wide anomaly rate exceeds threshold |
| Full rollout | Entire fleet | Any safety-relevant regression discovered post-rollout |

Each stage gate is typically defined by both statistical performance thresholds and, where the model feeds a safety-relevant function, explicit sign-off tied to the safety case.

### Production Monitoring and Drift Detection

Once deployed, perception models require ongoing monitoring distinct from typical software service monitoring:

- **Input distribution monitoring**: Tracking statistical properties of incoming sensor data (e.g., lighting histograms, point-cloud density) to detect when the robot is operating in conditions meaningfully different from its training distribution.
- **Prediction confidence monitoring**: Flagging sustained drops in model confidence or unusual prediction patterns as a proxy for potential degraded performance, since ground-truth labels are rarely available in real time.
- **Fallback behavior on detected drift**: Triggering a predefined conservative fallback behavior (e.g., reduced speed, request for human oversight) when drift indicators exceed a threshold, rather than continuing to rely on a model operating outside its validated distribution.

[Inference] Because ground-truth labels are rarely available in real time for a deployed robot, most production monitoring for robotics perception models relies on proxy signals (confidence, input distribution shift, disagreement between redundant sensors) rather than direct accuracy measurement, making the choice and calibration of these proxy signals a significant design decision in itself.

### Common Anti-Patterns

- **Aggregate-metric-only evaluation**: Approving a model for deployment based solely on overall accuracy improvement, without checking for regressions in specific safety-relevant scenario subsets.
- **Skipping shadow-mode validation**: Deploying a new model directly into actuator-controlling production due to time pressure, forgoing the risk-free real-world validation shadow mode provides.
- **Untracked training data provenance**: Training production models from ad hoc data pulls without dataset versioning, making it impossible to reproduce or audit a model's training data after the fact.
- **Treating model updates as exempt from safety review**: Applying rigorous change control to code changes but informally pushing model weight updates, despite model behavior having equivalent or greater safety impact.

**Related Topics**

- Dataset versioning tools (DVC, lakehouse architectures for sensor data)
- Model optimization for edge deployment (quantization, pruning, distillation)
- Shadow-mode and canary deployment strategies for robot fleets
- Simulation-based scenario testing for perception systems
- Traceability between requirements, code, and tests (extended to model artifacts)
- Digital twin simulation for pre-deployment model validation
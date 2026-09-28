## Model Versioning and Deployment for Onboard AI


### Overview

Model versioning and deployment for onboard AI addresses how machine learning artifacts — perception models, learned control policies, planning heuristics — are tracked, packaged, and delivered to physical robots as first-class, auditable deployment artifacts. This extends general MLOps versioning practice with robotics-specific concerns: models must be paired with compatible hardware/software configurations, deployed through mechanisms that respect physical safety constraints, and traceable back to their exact training provenance for both debugging and, where applicable, safety-case justification.

### Why Onboard Model Versioning Requires Special Treatment

**Key Points**

- **A model is a deployable artifact, not just a research output**: Once a trained model crosses from research/experimentation into fleet deployment, it must be versioned, tested, and released with the same rigor as firmware or application software — including compatibility declarations and rollback capability.
- **Model-hardware coupling**: A model compiled or optimized for a specific onboard accelerator (via TensorRT, TFLite, or similar) is tied to that hardware's compute capability; the same logical model version may require multiple hardware-specific compiled artifacts.
- **Model behavior can silently diverge from its documented version if retraining is not carefully controlled**: Two training runs with the same hyperparameters but different data snapshots or random seeds can produce meaningfully different behavior, so "model version" must map to an exact, reproducible artifact rather than a loosely defined checkpoint.
- **Safety-relevant models require change-controlled deployment**: A perception model feeding a collision-avoidance decision is subject to the same staged rollout, rollback, and audit requirements as safety-relevant firmware, not the more casual iteration cadence common in pure research contexts.

### Model Versioning Scheme

A robust onboard model versioning scheme typically captures more than a semantic version number; it ties the version identifier to a full provenance record.

**Example** — a model version manifest:

```plaintext
model_id: perception-obstacle-detector
model_version: v4.2.0
training:
  code_commit: a1b2c3d
  dataset_dvc_hash: 3a91cf...
  base_model_version: v4.1.3
  training_framework: pytorch-2.3
  hyperparameters_hash: 7f2e9a...
compiled_artifacts:
  - target_hardware: jetson-orin-nx
    format: tensorrt-int8
    artifact_hash: e4d5f6...
    inference_latency_ms: 18.2
  - target_hardware: jetson-xavier-nx
    format: tensorrt-fp16
    artifact_hash: b7c8d9...
    inference_latency_ms: 34.6
compatibility:
  min_firmware_version: v2.3.0
  required_sensor_config: [lidar-v2, camera-v3]
evaluation:
  offline_map: 0.891
  scenario_regression_pass: true
  shadow_mode_hours_validated: 240
```

This structure ensures that "model version v4.2.0" unambiguously identifies not just weights, but the exact code, data, hardware-specific compiled artifact, and validation evidence associated with it — the model equivalent of a firmware release manifest.

### Model Registry Architecture

A model registry serves as the central, version-controlled catalog of trained and validated models, analogous to a container image registry or artifact repository in software deployment.

```mermaid
flowchart TD
    A[Training Pipeline] --> B[Candidate Model Artifact]
    B --> C[Offline Evaluation Gate]
    C -->|Pass| D[Model Registry - Staged]
    C -->|Fail| A
    D --> E[Hardware-Specific Compilation]
    E --> F[Hardware-in-the-Loop Validation]
    F -->|Pass| G[Model Registry - Approved for Rollout]
    F -->|Fail| A
    G --> H[Fleet Deployment Orchestrator]
    H --> I[Shadow Mode on Fleet]
    I --> J[Staged Canary Rollout]
    J --> K[Full Fleet Deployment]
```

Common tooling for the registry layer includes MLflow Model Registry, purpose-built internal registries, or extensions of a general artifact repository (e.g., a package registry pattern applied to model binaries), typically indexed by model ID, version, target hardware, and approval status.

### Compatibility Matrices

Because onboard AI models are coupled to both software (firmware version, inference runtime) and hardware (accelerator type, sensor configuration), a compatibility matrix is a necessary companion artifact to the model registry — directly analogous to the compatibility gating used in OTA firmware rollout.

| Model Version | Compatible Hardware | Min Firmware | Required Sensors | Status |
| --- | --- | --- | --- | --- |
| v4.1.3 | Jetson Orin NX, Xavier NX | v2.2.0 | lidar-v2, camera-v2/v3 | Deprecated |
| v4.2.0 | Jetson Orin NX, Xavier NX | v2.3.0 | lidar-v2, camera-v3 | Approved |
| v4.3.0-rc1 | Jetson Orin NX only | v2.4.0 | lidar-v3, camera-v3 | Canary |

A deployment orchestrator consults this matrix before offering a model update to a given robot, exactly as an OTA firmware orchestrator checks hardware-revision compatibility, preventing an incompatible model from being pushed to a unit whose sensor suite or accelerator cannot support it.

### Deployment Mechanisms for Onboard Models

Several mechanisms are used, often in combination, to deliver model artifacts to physical robots:

1. **Bundled with firmware/software releases**: The model artifact is packaged as part of a broader software/firmware release, ensuring model and code compatibility are validated together but coupling model update cadence to the (typically slower) firmware release cycle.
2. **Independent model delivery channel**: The model is delivered through a separate OTA channel from firmware, allowing faster iteration on model updates without requiring a full firmware release, but requiring the compatibility matrix to be checked independently against the currently installed firmware.
3. **Dynamic model loading with local caching**: The onboard runtime downloads and caches the approved model version at startup or during a maintenance window, verified against a checksum/signature before being loaded into the inference pipeline.

**Example** — a simplified onboard model-loading sequence with integrity verification:

```mermaid
sequenceDiagram
    participant R as Robot Onboard System
    participant G as Fleet Model Registry
    R->>G: Query approved model version for hardware/firmware
    G-->>R: Return model manifest + download URL
    R->>R: Check local cache for matching version hash
    alt Not cached
        R->>G: Download compiled model artifact
        R->>R: Verify checksum/signature
    end
    R->>R: Load model into inference runtime
    R->>G: Report loaded model version in telemetry
```

### Rollback and Safe Fallback for Models

Model rollback follows the same principles as firmware rollback, adapted for the model artifact specifically:

- **Dual-model capability**: The onboard runtime retains the previous known-good model version alongside the newly deployed one, allowing an immediate fallback without requiring a network round-trip if the new model triggers a rollback condition.
- **Automated rollback triggers**: Sustained drops in confidence, elevated disagreement with redundant sensors, or explicit safety-event correlation with a specific model version can trigger automatic reversion to the last approved version.
- **Fallback to non-learned behavior**: For safety-critical functions, some architectures define a non-ML fallback (e.g., a conservative rule-based obstacle-avoidance behavior) that activates if the learned model's confidence or health signal falls below a defined threshold, rather than relying solely on reverting to a prior model version.

### Integration with Traceability and Safety Case

Model versioning connects directly to broader configuration management and safety practices:

- Every deployed model version is linked, via the version manifest, to the specific requirement(s) and hazard(s) it addresses, mirroring the traceability matrix structure used for code.
- Retraining that materially changes model behavior on safety-relevant scenarios may require re-validation of the associated portion of the safety case, not merely an updated accuracy metric.
- Incident investigation involving a robot's AI-driven decision requires the exact deployed model version (and its full manifest) to be reconstructable from fleet telemetry, which is why telemetry systems record the currently loaded model version as a standard field.

[Inference] Organizations operating safety-relevant onboard AI models generally converge on treating model releases with change-management rigor equivalent to firmware releases — staged rollout, compatibility gating, rollback capability, and audit trails — even though the faster iteration cadence typical of ML development can create organizational pressure to treat model updates more informally than code releases.

### Common Anti-Patterns

- **Loosely defined model versions**: Referring to a model by an informal label (e.g., "the new detector") without a manifest tying it to exact training code, data, and hardware-specific compiled artifacts, making the deployed behavior non-reproducible.
- **No hardware-specific validation**: Validating a model only on development hardware and assuming equivalent behavior on the target embedded accelerator, ignoring the accuracy and latency impact of quantization or hardware-specific compilation.
- **Single-model deployment with no fallback**: Deploying a new model version without retaining the previous known-good version or a non-learned fallback behavior, removing the ability to recover quickly from an unexpected regression.
- **Decoupled model and compatibility tracking**: Maintaining the model registry and the hardware/firmware compatibility matrix as separate, unsynchronized systems, risking an incompatible model being offered to a unit that cannot safely run it.

**Related Topics**

- MLOps pipelines for perception and learning models
- Over-the-air (OTA) update mechanisms and A/B partition schemes
- Fleet monitoring and telemetry systems
- Traceability between requirements, code, and tests (extended to model artifacts)
- Model optimization for edge deployment (quantization, pruning, distillation)
- Remote fleet management platforms
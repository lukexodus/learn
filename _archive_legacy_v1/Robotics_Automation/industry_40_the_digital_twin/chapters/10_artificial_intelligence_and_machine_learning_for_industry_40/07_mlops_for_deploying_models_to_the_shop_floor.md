## MLOps for Deploying Models to the Shop Floor


### Overview

MLOps (Machine Learning Operations) for shop floor deployment extends standard MLOps practices to account for constraints unique to industrial environments: intermittent connectivity, real-time inference requirements, hardware heterogeneity, and integration with OT (Operational Technology) systems that were never designed with ML lifecycle management in mind. The core challenge is bridging the gap between the data-center-centric assumptions of typical MLOps tooling and the edge/embedded reality of production floors.

**Key Points**

- Shop floor MLOps must account for a physical deployment target (PLC-adjacent edge devices, gateway computers) in addition to the standard model lifecycle stages
- Model versioning must be tightly coupled with the physical asset or production line it was trained against, since process drift is often line-specific
- Rollback mechanisms must be as fast and reliable as software rollback, because a faulty model in production can halt physical output

### The Extended MLOps Lifecycle for Industrial Deployment

```mermaid
flowchart TD
    A[Data Collection: Historian/SCADA/Sensors] --> B[Data Validation & Labeling]
    B --> C[Feature Engineering Pipeline]
    C --> D[Model Training]
    D --> E[Model Validation: Offline Metrics]
    E --> F{Meets Deployment Threshold?}
    F -->|No| D
    F -->|Yes| G[Model Registry]
    G --> H[Shadow Deployment: Parallel to Production]
    H --> I{Shadow Performance Acceptable?}
    I -->|No| D
    I -->|Yes| J[Canary Deployment: Subset of Lines]
    J --> K{Canary Metrics Stable?}
    K -->|No| L[Automated Rollback]
    K -->|Yes| M[Full Production Rollout]
    M --> N[Continuous Monitoring: Drift + Performance]
    N --> O{Drift Detected?}
    O -->|Yes| A
    O -->|No| N
    L --> G
```

### Data Pipeline Considerations Specific to Shop Floor Environments

#### Data Sourcing from OT Systems

Industrial data originates from heterogeneous sources with differing protocols, update frequencies, and reliability characteristics.

| Source | Protocol Examples | Typical Update Frequency | MLOps Consideration |
| --- | --- | --- | --- |
| PLC/Sensor tags | OPC-UA, Modbus, EtherNet/IP | Milliseconds to seconds | Requires edge buffering before ingestion to central pipeline |
| Historian databases | OSIsoft PI, Wonderware | Seconds to minutes (aggregated) | Primary source for training data; schema drift risk on historian upgrades |
| MES/ERP | REST APIs, database exports | Per batch/shift/order | Batch-level context features (product type, operator shift) |
| Manual quality inspection logs | CSV, spreadsheet exports, forms | Per inspection event | Labeling bottleneck; often the limiting factor on training data volume |

[Confirmed] OPC-UA (Open Platform Communications Unified Architecture) is an industrial interoperability standard providing a platform-independent, service-oriented architecture for secure and reliable data exchange between industrial equipment and enterprise systems.

#### Data Versioning and Lineage

Given that shop floor process parameters change (recipe updates, equipment maintenance, raw material lot changes), data versioning must capture not just the dataset snapshot but the process context at collection time.

**Example** — data lineage metadata schema:

```json
{
  "dataset_version": "v2026.03.14-line7",
  "collection_window": {
    "start": "2026-03-01T00:00:00Z",
    "end": "2026-03-14T23:59:59Z"
  },
  "production_line_id": "LINE-07",
  "equipment_firmware_version": "PLC-FW-3.2.1",
  "process_recipe_version": "RECIPE-A4-rev12",
  "known_anomalies_excluded": ["sensor_dropout_2026-03-08"],
  "labeling_source": "quality_inspection_log_v4"
}
```

[Inference] Because industrial processes undergo more frequent physical-world changes (tooling wear, raw material variation, maintenance events) than typical digital-only ML domains, data lineage tracking that captures process context is generally more critical for shop floor MLOps than for consumer-facing ML systems, where such fine-grained physical provenance tracking is less commonly necessary.

### Model Packaging and Edge Deployment

#### Containerization for Heterogeneous Edge Hardware

Shop floor edge devices range from industrial PCs to constrained gateway hardware, requiring model packaging strategies that account for hardware variability.

```mermaid
flowchart LR
    A[Trained Model: PyTorch/TensorFlow] --> B[Model Optimization]
    B --> C[Quantization: FP32 to INT8]
    B --> D[Pruning]
    B --> E[Format Conversion: ONNX/TensorRT]
    C --> F[Optimized Model Artifact]
    D --> F
    E --> F
    F --> G[Containerize: Docker/OCI Image]
    G --> H[Edge Device Deployment via Fleet Manager]
    H --> I[Industrial PC / Gateway]
    H --> J[Embedded Inference Accelerator]
```

**Example** ONNX export for cross-platform edge deployment:

```python
import torch

# Assume `model` is a trained PyTorch model for defect classification
model.eval()
dummy_input = torch.randn(1, 3, 224, 224)  # Example image input shape

torch.onnx.export(
    model,
    dummy_input,
    "defect_classifier_v3.onnx",
    export_params=True,
    opset_version=17,
    input_names=["input_image"],
    output_names=["defect_probability"],
    dynamic_axes={"input_image": {0: "batch_size"}}
)
```

[Confirmed] ONNX (Open Neural Network Exchange) is an open format for representing machine learning models that enables interoperability across different frameworks and deployment runtimes.

[Unverified] Actual inference latency and accuracy retention after quantization vary by model architecture, target hardware, and quantization scheme, and should be benchmarked on the specific edge device before production deployment rather than assumed from general quantization literature.

### Deployment Strategies: Shadow, Canary, and Rollback

Given the physical consequences of a faulty model (halted production lines, false quality rejections, missed defects), deployment strategies emphasize risk minimization over deployment speed.

#### Shadow Deployment

The new model runs in parallel with the production model, receiving live data but not influencing actual decisions. Its predictions are logged and compared against the incumbent model and ground truth (when available) before any production traffic is routed to it.

#### Canary Deployment

The new model is deployed to a limited subset of production lines or equipment units while the majority continue running the incumbent model, allowing real-world validation with contained blast radius.

**Example** canary rollout configuration:

```yaml
deployment:
  model_version: "defect-classifier-v4.2"
  strategy: canary
  canary_targets:
    - line_id: "LINE-03"
      traffic_percentage: 100
    - line_id: "LINE-07"
      traffic_percentage: 100
  rollback_triggers:
    - metric: "false_negative_rate"
      threshold: 0.05
      window: "1h"
    - metric: "inference_latency_p99_ms"
      threshold: 250
      window: "15m"
  rollback_action: "revert_to_previous_stable"
  promotion_criteria:
    min_observation_period: "72h"
    max_false_negative_rate: 0.03
```

**Key Points**

- Rollback triggers should be defined on business-relevant metrics (false negative rate on defect detection) rather than purely statistical metrics (accuracy), since the cost of different error types is rarely symmetric in industrial quality control
- Automated rollback requires the previous model version to remain warm/available on the edge device, not merely archived in the registry, to minimize downtime during reversion
- Canary line selection should represent typical process variation (not just the best-performing line) to validate generalization

### Monitoring: Data Drift and Concept Drift

Shop floor models are subject to both **data drift** (input distribution changes, e.g., new raw material supplier) and **concept drift** (the relationship between inputs and target changes, e.g., equipment wear altering the vibration-to-failure relationship).

| Drift Type | Definition | Industrial Example | Detection Method |
| --- | --- | --- | --- |
| Data Drift (Covariate Shift) | $P(X)$ changes, $P(Y\|X)$ stable | New sensor calibration shifts baseline readings | Population Stability Index, KL divergence on feature distributions |
| Concept Drift | $P(Y\|X)$ changes | Bearing wear pattern changes as equipment ages, altering failure signature | Performance monitoring against delayed ground truth labels |
| Label Drift | $P(Y)$ changes | Defect rate changes due to new supplier material quality | Monitoring class balance over time |

$$\text{PSI} = \sum_{i=1}^{n} (P_i - Q_i) \ln\left(\frac{P_i}{Q_i}\right)$$

where $P_i$ and $Q_i$ are the proportions of observations in bin $i$ for the reference and current distributions respectively; a PSI above approximately 0.2 is commonly used as a heuristic threshold indicating significant distribution shift, though [Inference] the appropriate threshold is domain- and risk-tolerance-dependent and should be calibrated against historical false-alarm rates for the specific process rather than applied as a universal constant.

```mermaid
flowchart TD
    A[Live Edge Inference] --> B[Log Predictions + Input Features]
    B --> C[Drift Detection Service]
    C --> D{PSI/KL Divergence above Threshold?}
    D -->|Yes| E[Alert: Data Drift Detected]
    B --> F[Delayed Ground Truth: Quality Inspection Results]
    F --> G[Performance Monitoring Service]
    G --> H{Accuracy/F1 Degradation?}
    H -->|Yes| I[Alert: Concept Drift Detected]
    E --> J[Trigger Retraining Pipeline]
    I --> J
    J --> K[Model Registry: New Candidate Version]
```

### Connectivity-Constrained and Air-Gapped Deployment Patterns

Many shop floor environments have limited, intermittent, or intentionally air-gapped network connectivity for security reasons (particularly in facilities following IEC 62443 industrial cybersecurity guidance).

**Design patterns for constrained connectivity:**

- **Store-and-forward telemetry**: edge devices buffer monitoring data locally and sync to central MLOps infrastructure during scheduled connectivity windows
- **Bundled model updates**: model artifacts are packaged with checksums and delivered via removable media or scheduled batch transfer rather than continuous CI/CD push, for fully air-gapped lines
- **Local fallback inference**: edge devices retain the last known-good model version and can continue inference autonomously if central connectivity is lost

[Inference] Because a fully air-gapped production line cannot receive real-time model updates or push live monitoring telemetry, MLOps practices in such environments necessarily shift toward periodic, batch-oriented update and audit cycles rather than the continuous deployment patterns common in cloud-native MLOps, which represents an architectural constraint rather than a maturity gap.

### Model Registry and Governance for Regulated Industries

For industries under quality or safety regulation (pharmaceutical, aerospace, automotive functional safety), the model registry must support full traceability from training data through deployment decision.

**Required registry metadata for auditability:**

| Field | Purpose |
| --- | --- |
| Training data version/hash | Reproducibility and data lineage |
| Training code commit hash | Exact reproduction of training procedure |
| Validation metrics + test set identity | Evidence of pre-deployment performance |
| Approving engineer/QA sign-off | Accountability chain for regulated deployment |
| Deployment target(s) and date | Traceability of which physical assets ran which model version |
| Rollback history | Record of any reversions and their triggering conditions |

### Comparison: Cloud-Native MLOps vs. Shop Floor MLOps

| Dimension | Cloud-Native MLOps | Shop Floor MLOps |
| --- | --- | --- |
| Connectivity assumption | Continuous, high-bandwidth | Intermittent, bandwidth-constrained, sometimes air-gapped |
| Deployment target | Homogeneous cloud instances/Kubernetes | Heterogeneous edge hardware, PLC-adjacent gateways |
| Rollback urgency | Business impact (revenue, UX) | Physical impact (halted production, safety risk) |
| Ground truth latency | Often near-immediate (click-through, conversion) | Often delayed (quality inspection results, failure occurrence) |
| Regulatory overhead | Varies by sector | Frequently high (ISO 9001, IEC 61508, industry-specific standards) |
| Monitoring cadence | Real-time dashboards | Real-time inference monitoring + delayed ground-truth reconciliation |

### Building a Shop Floor MLOps Pipeline: Implementation Checklist

**Next Steps**

- Establish data pipelines from OT sources (OPC-UA, historian) with explicit process-context lineage tracking, not just raw sensor values
- Define a model packaging and optimization pipeline (quantization, ONNX/TensorRT conversion) matched to actual target edge hardware, validated with on-device benchmarking
- Implement shadow and canary deployment infrastructure with automated, business-metric-driven rollback triggers
- Build drift detection covering both data drift (input distribution) and concept drift (delayed ground-truth performance degradation)
- Design for connectivity constraints explicitly: store-and-forward telemetry, local fallback inference, and batch update mechanisms for air-gapped lines
- Implement a model registry with full audit metadata sufficient for regulatory traceability where applicable
- Establish a retraining trigger policy tied to drift detection and performance degradation thresholds, rather than purely calendar-based retraining schedules

**Related Topics**

- Edge AI hardware selection and inference accelerator benchmarking
- OPC-UA and industrial data historian integration patterns
- IEC 62443 industrial cybersecurity for connected ML deployments
- Model quantization and pruning techniques for constrained edge devices
- Statistical process control integration with ML-based quality prediction
- Digital twin validation environments for pre-deployment model testing
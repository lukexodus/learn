## Artificial Intelligence and Machine Learning at the Edge


### Overview

**Artificial intelligence (AI) and machine learning (ML) at the edge**, often called **Edge AI**, is the practice of executing trained models on devices located at or near the physical process (edge-capable PLCs, industrial PCs, smart sensors, vision cameras, drives, and edge gateways) rather than in a remote data center or cloud. Model **training** typically occurs in a data-rich environment (cloud or on-premises server), while **inference** (applying the trained model to new data) runs locally, close to the PLC-controlled process.

**Key Points**

- The PLC remains the deterministic controller. Edge AI acts as an analytical layer that produces predictions, classifications, anomaly scores, or recommended setpoints that the PLC program validates before use.
- Local inference reduces latency, lowers bandwidth consumption, keeps sensitive data on-site, and allows operation during network outages.
- Edge devices are resource-constrained (CPU, memory, power, thermal envelope), so models are compressed and optimized for deployment.
- Inference on general-purpose operating systems is generally not hard real-time deterministic. Timing must be measured on the target hardware, and a deterministic fallback must exist.
- Safety functions remain in certified safety controllers and are not delegated to ML models.

---

### Why AI at the Edge

| Driver | Explanation |
| --- | --- |
| Latency | Decisions in milliseconds without WAN round trips (for example, vision-based reject gating) |
| Bandwidth | Raw high-rate data (images, vibration, audio) is reduced to events or features locally |
| Resilience | Inference continues during connectivity loss |
| Data privacy and sovereignty | Process data, recipes, and images remain on-premises |
| Cost | Reduced cloud ingestion, storage, and egress volume |
| Determinism of response | Local paths avoid variable internet delay (still not hard real-time on general-purpose OS layers) |

---

### Edge AI Architecture

```mermaid
flowchart TB
    subgraph Field["Field and Control"]
        A[Sensors, Cameras, Drives]
        B[PLC<br/>Deterministic Control]
        A --> B
    end
    subgraph Edge["Edge Node"]
        C[Data Acquisition<br/>OPC UA / MQTT / Fieldbus / Camera]
        D[Preprocessing<br/>Filtering, Windowing, Normalization]
        E[Inference Runtime<br/>ONNX Runtime / TFLite / OpenVINO / TensorRT]
        F[Post-processing and Decision Logic]
        G[Local Buffer and Historian]
        H[Model Manager<br/>Versioning, Rollback]
        C --> D --> E --> F
        D --> G
        H --> E
    end
    subgraph Cloud["Cloud or Site Server"]
        I[Data Lake]
        J[Training and Validation Pipeline]
        K[Model Registry]
        I --> J --> K
    end
    A --> C
    F -->|Scores, classes, alarms| B
    G -->|Selected data, store-and-forward| I
    K -.->|Signed model packages| H
```

#### Layered Responsibilities

1. **Acquisition layer:** Collect PLC tags, sensor streams, and images with source timestamps.
2. **Preprocessing layer:** Clean, normalize, window, and extract features consistent with training.
3. **Inference layer:** Run the optimized model in an accelerated runtime.
4. **Decision layer:** Apply thresholds, persistence, and business rules; write validated results to the PLC.
5. **Lifecycle layer:** Version, deploy, monitor, and retrain models.

---

### Deployment Topologies

| Topology | Description | Advantages | Trade-offs |
| --- | --- | --- | --- |
| Inference inside an edge-capable PLC | Model runs on the controller's general-purpose partition or a vendor AI module | Tight integration, fewer devices | Limited compute; must protect control task resources |
| Companion edge device | Industrial PC or gateway reads PLC data and runs models | Brownfield friendly, more compute | Extra device to secure and manage |
| Smart sensor or camera | Model embedded in the sensing device | Minimal latency, minimal data movement | Limited flexibility; vendor-specific tooling |
| Site server or GPU node | Shared inference for many machines | Higher compute, centralized management | Network dependency inside the plant |
| Hybrid edge-cloud | Lightweight model at the edge, heavy model in cloud | Balances latency and accuracy | Requires orchestration and fallback logic |

---

### Hardware for Edge Inference

| Class | Examples (illustrative) | Typical Use |
| --- | --- | --- |
| Microcontroller (TinyML) | ARM Cortex-M class devices | Tiny classifiers on sensor nodes (keyword spotting, simple vibration classification) |
| Application CPU | ARM Cortex-A, x86 industrial CPUs | Classical ML, small neural networks |
| GPU | Embedded or discrete GPUs (for example, NVIDIA Jetson class) | Vision, deep networks |
| NPU / AI accelerator | Integrated neural processing units, USB or M.2 accelerators | Efficient neural inference at low power |
| FPGA | Reconfigurable logic | Deterministic low-latency pipelines |
| VPU | Vision processing units | Camera-based inspection |

[Unverified] Specific product performance figures vary by model, precision, and workload; benchmark on the target hardware before committing to a design.

A first-order estimate of inference compute demand for a network requiring $O$ operations per inference at rate $f$ inferences per second:

$$R_{\text{compute}} = O \cdot f$$

The device's sustained throughput (in operations per second, after utilization losses) must exceed $R_{\text{compute}}$ with headroom. Peak vendor numbers are rarely achieved in practice.

---

### Core ML Tasks in PLC-Based Automation

| Task | Typical Inputs | Typical Output | Example |
| --- | --- | --- | --- |
| Anomaly detection | Current, temperature, cycle times | Anomaly score | Early drive or bearing degradation |
| Classification | Vibration spectra, images, signals | Class label | Defect type on a part |
| Regression | Process variables | Continuous estimate | Virtual sensor for a hard-to-measure quality variable |
| Forecasting | Time series | Future values | Energy demand, temperature trajectory |
| Object detection / segmentation | Images | Bounding boxes, masks | Presence, position, and counting on a conveyor |
| Remaining useful life | Degradation indicators | Time to failure | Predictive maintenance |
| Optimization / reinforcement learning | State, reward signals | Recommended actions | Parameter tuning (advisory or in simulation) |
| Natural language / generative | Text, logs, documentation | Text, code suggestions | Operator assistants, alarm summarization |

---

### Model Development Lifecycle

```mermaid
flowchart TD
    A[Define Use Case and Success Metrics] --> B[Collect and Label Data]
    B --> C[Data Cleaning and Feature Engineering]
    C --> D[Train Model in Cloud or Server]
    D --> E[Validate: Time-Based or Asset-Based Splits]
    E --> F{Meets Accuracy, Latency,<br/>and Robustness Targets?}
    F -->|No| C
    F -->|Yes| G[Optimize: Quantize, Prune, Convert]
    G --> H[Benchmark on Target Hardware]
    H --> I{Meets Timing and<br/>Resource Budget?}
    I -->|No| G
    I -->|Yes| J[Package, Sign, and Version]
    J --> K[Shadow Mode Deployment]
    K --> L[Controlled Production Rollout]
    L --> M[Monitor Drift and Performance]
    M --> N[Retrain or Roll Back]
    N --> D
```

#### Steps in Detail

1. **Define the decision:** Specify what action the prediction supports, the acceptable latency, and the cost of false positives and false negatives.
2. **Collect and label data:** Log PLC tags, images, or signals with context (machine state, product, recipe). Labels come from quality inspection, maintenance records, or operator annotation.
3. **Train:** Use cloud or on-premises compute with reproducible pipelines.
4. **Validate:** Use time-based or asset-based splits to avoid leakage; evaluate on realistic operating conditions.
5. **Optimize for the edge:** Reduce size and compute (see next section).
6. **Benchmark on target hardware:** Measure latency distribution, memory, CPU and accelerator load, and power.
7. **Deploy in shadow mode:** Run alongside production without acting on outputs, comparing predictions with outcomes.
8. **Roll out with governance:** Staged deployment with rollback.
9. **Monitor and retrain:** Track drift and business outcomes.

---

### Model Optimization Techniques

#### Quantization

Reduces numeric precision (for example, 32-bit floating point to 8-bit integer), shrinking model size and often speeding inference on hardware with integer acceleration. Affine quantization maps a real value $x$ to an integer $q$:

$$q = \text{clip}\left(\text{round}\left(\frac{x}{s}\right) + z,\; q_{\min},\; q_{\max}\right), \qquad \hat{x} = s\,(q - z)$$

where $s$ is the scale and $z$ is the zero point. Two common approaches:

- **Post-training quantization (PTQ):** Convert a trained model using a calibration dataset. Fast, but accuracy loss can occur.
- **Quantization-aware training (QAT):** Simulate quantization during training to preserve accuracy.

Approximate size reduction from 32-bit to 8-bit weights is a factor of 4, though actual results depend on which layers are quantized and on runtime overhead.

#### Pruning

Removes weights, channels, or filters that contribute little to output. **Unstructured** pruning yields sparse weights (benefit depends on sparse-compute support); **structured** pruning removes whole channels or filters and more reliably speeds inference.

#### Knowledge Distillation

A small "student" model is trained to mimic a larger "teacher." The distillation loss commonly combines a soft-target term with the standard task loss:

$$\mathcal{L} = \alpha\, \mathcal{L}_{\text{task}}(y, \hat{y}_s) + (1-\alpha)\, T^2\, \text{KL}\left(\sigma\left(\frac{z_t}{T}\right)\,\Big\|\, \sigma\left(\frac{z_s}{T}\right)\right)$$

where $z_t$ and $z_s$ are teacher and student logits, $T$ is the temperature, $\sigma$ is the softmax, and $\alpha$ balances the terms.

#### Architecture Selection

Choose architectures designed for efficiency (for example, depthwise-separable convolutions, MobileNet-style or EfficientNet-style networks, compact gradient-boosted trees for tabular data). For many PLC time-series problems, classical models (gradient boosting, random forests, linear models, statistical baselines) can match or exceed deep networks with far lower compute.

#### Operator Fusion and Graph Optimization

Runtimes fuse adjacent operations (for example, convolution, batch normalization, activation) and eliminate redundant nodes to reduce memory traffic and latency.

#### Summary of Techniques

| Technique | Primary Benefit | Main Risk |
| --- | --- | --- |
| Quantization | Smaller, faster | Accuracy loss on sensitive layers |
| Pruning | Fewer operations | Requires fine-tuning; benefit depends on hardware |
| Distillation | Compact model with retained accuracy | Needs a good teacher and training effort |
| Efficient architecture | Better accuracy per operation | Design and validation effort |
| Graph optimization | Lower latency | Runtime and version specific behavior |

---

### Inference Runtimes and Model Formats

| Runtime / Format | Notes |
| --- | --- |
| ONNX and ONNX Runtime | Open interchange format and cross-platform runtime with multiple execution providers |
| TensorFlow Lite (LiteRT) | Lightweight runtime for mobile, embedded, and microcontroller targets |
| OpenVINO | Optimized inference for Intel CPUs, integrated GPUs, and VPUs |
| TensorRT | Optimized inference for NVIDIA GPUs |
| PyTorch (ExecuTorch, TorchScript) | PyTorch-native deployment paths for edge and mobile |
| Apache TVM | Compiler stack targeting diverse hardware |
| Vendor SDKs | NPU and accelerator toolchains, with conversion tools specific to each device |
| scikit-learn, XGBoost, LightGBM | Classical ML; models can be exported to ONNX or compiled to C for small devices |

[Unverified] Runtime names, branding, and supported operator sets change across versions. Confirm compatibility between the exporting framework version, the model format, and the target runtime before deployment.

---

### Practical Examples

#### Example 1: Exporting a Model to ONNX and Running Edge Inference (Python)

Training and export, typically performed on a server:

```python
import numpy as np
from sklearn.ensemble import GradientBoostingClassifier
from skl2onnx import convert_sklearn
from skl2onnx.common.data_types import FloatTensorType

# Features: [rms, crest_factor, kurtosis, cycle_time_drift, temp_slope]
X = np.load("train_features.npy").astype(np.float32)
y = np.load("train_labels.npy")   # 0 = normal, 1 = degraded

clf = GradientBoostingClassifier(n_estimators=150, max_depth=3, random_state=42)
clf.fit(X, y)

onx = convert_sklearn(
    clf,
    initial_types=[("input", FloatTensorType([None, X.shape[1]]))],
    options={id(clf): {"zipmap": False}},
)
with open("motor_health.onnx", "wb") as f:
    f.write(onx.SerializeToString())
```

Inference on the edge device:

```python
import time
import numpy as np
import onnxruntime as ort

sess = ort.InferenceSession("motor_health.onnx", providers=["CPUExecutionProvider"])
input_name = sess.get_inputs()[0].name

def predict(feature_vector: np.ndarray):
    x = feature_vector.astype(np.float32).reshape(1, -1)
    t0 = time.perf_counter()
    label, proba = sess.run(None, {input_name: x})
    dt_ms = (time.perf_counter() - t0) * 1000.0
    return int(label[0]), float(proba[0][1]), dt_ms

label, p_degraded, latency_ms = predict(np.array([0.82, 3.1, 4.7, 0.06, 0.4]))
print(f"class={label} p_degraded={p_degraded:.3f} latency={latency_ms:.2f} ms")
```

**Output**

The edge service returns a class label, a degradation probability, and the measured inference latency. Latency should be sampled over many runs to obtain percentiles (p50, p95, p99), not a single value. Library APIs and conversion options may vary by version.

#### Example 2: Post-Training Quantization for a Neural Network (Python)

```python
import numpy as np
import tensorflow as tf

model = tf.keras.models.load_model("vibration_cnn.keras")

def representative_data():
    calib = np.load("calibration_windows.npy").astype(np.float32)
    for i in range(min(200, len(calib))):
        yield [calib[i:i + 1]]

converter = tf.lite.TFLiteConverter.from_keras_model(model)
converter.optimizations = [tf.lite.Optimize.DEFAULT]
converter.representative_dataset = representative_data
converter.target_spec.supported_ops = [tf.lite.OpsSet.TFLITE_BUILTINS_INT8]
converter.inference_input_type = tf.int8
converter.inference_output_type = tf.int8

tflite_model = converter.convert()
with open("vibration_cnn_int8.tflite", "wb") as f:
    f.write(tflite_model)
```

**Output**

A fully integer-quantized model file. Compare accuracy of the quantized model against the floating-point baseline on a held-out dataset before deployment. Converter options and packaging (TensorFlow Lite versus LiteRT) vary by release.

#### Example 3: Edge Inference Service Bridging MQTT and the PLC Interface (Python)

Subscribes to windowed features, runs inference, applies persistence logic, and publishes a health result that a PLC or gateway maps into tags.

```python
import json
import time
from collections import deque
import numpy as np
import onnxruntime as ort
import paho.mqtt.client as mqtt

BROKER = "localhost"
IN_TOPIC = "plant1/line2/motor07/features"
OUT_TOPIC = "plant1/line2/motor07/health"
THRESHOLD = 0.70          # probability threshold (tuned on validation data)
PERSIST_N = 5             # consecutive windows required
MODEL_VERSION = "motor-health-1.2.0"

sess = ort.InferenceSession("motor_health.onnx", providers=["CPUExecutionProvider"])
inp = sess.get_inputs()[0].name
recent = deque(maxlen=PERSIST_N)

def on_message(client, userdata, msg):
    d = json.loads(msg.payload)
    x = np.array([[d["rms"], d["crest"], d["kurt"], d["ct_drift"], d["temp_slope"]]],
                 dtype=np.float32)
    _, proba = sess.run(None, {inp: x})
    p = float(proba[0][1])
    recent.append(p > THRESHOLD)

    status = "NORMAL"
    if len(recent) == PERSIST_N and all(recent):
        status = "WARNING"

    client.publish(OUT_TOPIC, json.dumps({
        "ts": time.time(),
        "pDegraded": round(p, 4),
        "status": status,
        "modelVersion": MODEL_VERSION,
        "inputValid": bool(np.isfinite(x).all()),
    }), qos=1)

c = mqtt.Client()
c.on_message = on_message
c.connect(BROKER, 1883)
c.subscribe(IN_TOPIC, qos=1)
c.loop_forever()
```

**Output**

A health message per window containing the probability, a persistence-filtered status, the model version, and an input-validity flag. Requiring several consecutive exceedances reduces nuisance alarms from single-window outliers.

#### Example 4: PLC-Side Validation of an ML Result (Structured Text)

The PLC treats the ML output as advisory: it checks freshness, validity, and range, and it falls back to a deterministic default when the edge service is unavailable.

```iecst
FUNCTION_BLOCK FB_MlAdvisory
VAR_INPUT
    rScore        : REAL;       // Anomaly or degradation probability from edge (0..1)
    udiSeqIn      : UDINT;      // Sequence counter from edge service
    bInputValid   : BOOL;       // Validity flag from edge service
    rWarnLevel    : REAL := 0.70;
    rAlarmLevel   : REAL := 0.90;
    tStaleTimeout : TIME := T#5S;
END_VAR
VAR_OUTPUT
    bMlHealthy    : BOOL;       // TRUE when ML data is fresh and valid
    bWarning      : BOOL;
    bAlarm        : BOOL;
    bFallbackActive : BOOL;     // TRUE when using deterministic behavior
END_VAR
VAR
    udiSeqLast    : UDINT;
    tonStale      : TON;
    bFresh        : BOOL;
END_VAR

// Freshness: sequence must change within the timeout
bFresh := (udiSeqIn <> udiSeqLast);
udiSeqLast := udiSeqIn;
tonStale(IN := NOT bFresh, PT := tStaleTimeout);

bMlHealthy := bInputValid AND NOT tonStale.Q AND (rScore >= 0.0) AND (rScore <= 1.0);
bFallbackActive := NOT bMlHealthy;

IF bMlHealthy THEN
    bWarning := rScore >= rWarnLevel;
    bAlarm   := rScore >= rAlarmLevel;
ELSE
    bWarning := FALSE;   // Do not raise ML alarms from stale or invalid data
    bAlarm   := FALSE;   // A separate diagnostic alarm should flag the lost ML link
END_IF
```

**Output**

`bMlHealthy` indicates whether ML results can be trusted; `bFallbackActive` signals that the control program is running on its deterministic logic. Freshness and range checks protect against frozen publishers and corrupted values. Timer semantics differ across PLC platforms, and the sequence-change detection shown is a simplified illustration (it evaluates once per scan).

#### Example 5: Vision Inspection Gating Pattern

A camera-based classifier decides pass or reject. The PLC still controls the reject actuator with deterministic timing, using the position (encoder-tracked) of each part.

```mermaid
sequenceDiagram
    participant ENC as Encoder / Position Tracking (PLC)
    participant CAM as Camera Trigger (PLC output)
    participant EDGE as Edge Inference Node
    participant PLC as PLC Program
    participant REJ as Reject Actuator
    ENC->>PLC: Part enters inspection zone
    PLC->>CAM: Trigger exposure
    CAM->>EDGE: Image + part ID
    EDGE->>EDGE: Preprocess and infer
    EDGE-->>PLC: Result (part ID, class, confidence)
    PLC->>PLC: Match result to tracked part position
    alt Result arrives before reject point
        PLC->>REJ: Fire reject at tracked position if class = defect
    else Result late or missing
        PLC->>REJ: Apply defined fallback (for example reject or divert for manual check)
    end
```

**Key Points**

- The **PLC owns timing and actuation**; the edge node supplies only the classification tied to a part identifier.
- Define a latency budget from trigger to reject point, and a **fail-safe default** for late or missing results.
- Handle low-confidence predictions with a defined policy (for example, divert to manual inspection).

---

### Data Considerations at the Edge

- **Sampling and synchronization:** Use source timestamps and NTP or PTP so features, images, and PLC states align.
- **Contextualization:** Include machine state, recipe, and load. Models trained on mixed operating states often perform poorly.
- **Windowing:** For time-series, define window length and overlap; keep them identical between training and inference.
- **Feature parity:** Preprocessing at inference must match training exactly (scaling parameters, filter design, unit conversions). Mismatches ("training-serving skew") are a common cause of degraded performance.
- **Data selection for upload:** Send only informative data (anomalies, low-confidence samples, periodic snapshots) to reduce bandwidth and to support retraining.
- **Bad data handling:** Detect missing, frozen, or out-of-range values before inference.

---

### Real-Time and Determinism Considerations

- ML inference runs in a **non-deterministic** environment on most edge platforms. Latency varies with load, memory pressure, thermal throttling, and OS scheduling.
- **Measure tail latency** (p95, p99, maximum) under peak load rather than averages.
- **Isolate resources:** Use CPU pinning, container resource limits, or separate hardware so inference does not starve the control runtime.
- **Bound the response time:** Use watchdogs and timeouts; if inference does not respond in time, the PLC proceeds with fallback behavior.
- **Do not place ML inference inside a hard real-time control loop** unless timing has been validated on the target hardware and the failure behavior is safe. [Inference] Some platforms offer deterministic accelerator paths (for example, FPGA pipelines), which may change this trade-off but require case-by-case validation.

A simple end-to-end latency budget:

$$L_{\text{total}} = L_{\text{acq}} + L_{\text{pre}} + L_{\text{inf}} + L_{\text{post}} + L_{\text{comm}} \le L_{\text{budget}}$$

The budget $L_{\text{budget}}$ is derived from the process (for example, conveyor speed and distance to the actuator), and each term should be measured, not assumed.

---

### Model Monitoring and Drift

Over time, the input distribution or the input-output relationship changes because of wear, new products, sensor replacement, seasonal effects, or process changes.

- **Data drift:** Input distribution shifts. Quantify with statistics such as the Population Stability Index:

$$\text{PSI} = \sum_{i=1}^{B} \left(p_i - q_i\right)\ln\frac{p_i}{q_i}$$

where $p_i$ and $q_i$ are the proportions of samples in bin $i$ for the current and reference (training) distributions. Commonly cited rules of thumb treat values above roughly 0.25 as significant drift, but appropriate thresholds are domain dependent.

- **Concept drift:** The relationship between inputs and outcomes changes; detected by tracking prediction accuracy against ground truth when labels become available.
- **Operational monitoring:** Track inference latency, error rates, resource usage, and the fraction of low-confidence predictions.
- **Feedback loop:** Capture confirmed outcomes (maintenance findings, quality inspection results) to build new labeled data.
- **Retraining triggers:** Scheduled, drift-triggered, or performance-triggered, always followed by validation and staged rollout.

---

### MLOps for the Edge

| Capability | Description |
| --- | --- |
| Model registry | Versioned storage of models, metadata, training data lineage, and metrics |
| Signed artifacts | Cryptographic signatures verified before loading a model |
| Staged rollout | Canary groups, then progressive deployment across the fleet |
| Rollback | Automatic reversion on failed health checks or performance regression |
| Fleet management | Inventory of devices, model versions, and hardware capabilities |
| A/B and shadow testing | Compare candidate and production models on live data |
| Observability | Central collection of metrics, logs, and sampled inputs |
| Reproducibility | Pinned dependencies, containerized environments, and recorded training configuration |

Containerized deployment example (Docker Compose) with resource limits:

```yaml
services:
  inference:
    image: registry.example.com/edge/motor-health:1.2.0
    restart: unless-stopped
    environment:
      MODEL_PATH: /models/motor_health.onnx
      BROKER_HOST: broker
    volumes:
      - ./models:/models:ro
    deploy:
      resources:
        limits:
          cpus: "1.0"
          memory: 512M
    read_only: true
    user: "1000:1000"
```

**Key Points**

- Resource limits are a first line of defense against inference workloads interfering with control tasks. Real-time isolation typically also requires CPU pinning or core isolation at the OS or hypervisor level, and enforcement behavior depends on the runtime.
- Mount models read-only and run containers as non-root.

---

### Federated and Distributed Learning

**Federated learning** trains a shared model across multiple sites or machines without centralizing raw data. Each node trains locally and sends model updates to an aggregator. The classic federated averaging update is:

$$w_{t+1} = \sum_{k=1}^{K} \frac{n_k}{n}\, w_{t+1}^{(k)}$$

where $w_{t+1}^{(k)}$ is the locally updated weight vector from node $k$, $n_k$ is its number of local samples, and $n = \sum_k n_k$.

- **Benefits:** Data stays on-site (privacy and sovereignty), and fleet-wide learning improves generalization.
- **Challenges:** Non-identical data distributions across sites, communication cost, orchestration complexity, and the need to protect against poisoned updates. [Inference] Adoption in industrial settings is still emerging and tooling maturity varies.

---

### Generative AI and Large Language Models at the Edge

Emerging use cases include operator assistants, alarm and log summarization, documentation search, and code assistance for PLC programming.

- **Small language models (SLMs)** and quantized LLMs can run on capable edge hardware (GPU or NPU equipped) for local, private use.
- **Retrieval-augmented generation (RAG)** grounds responses in local manuals, procedures, and historical maintenance records, reducing reliance on the model's internal knowledge.
- **PLC code generation** (for example, IEC 61131-3 Structured Text) can accelerate drafting, but generated code must be reviewed, simulated, and tested before use.

**Key Points**

- LLM outputs are probabilistic and can be incorrect. They should not directly command actuators or modify safety-related logic.
- Apply human review, virtual commissioning, and change control to any AI-generated control code.
- [Unverified] Hardware requirements and achievable response times for on-device LLMs vary widely by model size, quantization, and device; benchmark before committing.

---

### Security Considerations

Edge AI extends the attack surface of the control environment.

- **Model integrity:** Sign and verify model packages; protect the model registry and deployment channel.
- **Data poisoning:** Corrupted training or feedback data can degrade or manipulate models.
- **Adversarial inputs:** Crafted or degraded inputs (for example, altered images or sensor spoofing) may cause misclassification.
- **Model theft:** Models embody intellectual property; encrypt at rest and restrict access.
- **Network segmentation:** Follow IEC 62443 zone-and-conduit principles; prefer outbound-only connections from the control zone.
- **Least privilege:** Non-root containers, minimal capabilities, role-based access for deployment and configuration.
- **Secure communications:** TLS for MQTT and HTTPS, OPC UA security policies, per-device certificates.
- **Auditability:** Log model versions, inputs (as appropriate), outputs, and configuration changes for traceability.

---

### Safety, Reliability, and Governance

- **Safety functions stay in certified safety systems.** ML models are not substitutes for safety-rated logic, emergency stops, or safe-torque-off functions.
- **Advisory by default:** Treat ML outputs as inputs to PLC logic and human decisions; automated actions require formal validation and change control.
- **Fail-safe fallbacks:** Define behavior for missing, stale, low-confidence, or invalid outputs.
- **Explainability:** Prefer interpretable features and provide evidence (top contributing features, comparison with baseline) so operators and maintenance teams can trust and verify alerts.
- **Validation in regulated industries:** Pharmaceutical, food, and other regulated processes may require documented validation of models and change control for retraining.
- **Regulatory awareness:** [Unverified] AI-related regulations and standards (for example, risk-based frameworks and functional-safety guidance on machine learning) are evolving; consult current legal and standards sources for the applicable jurisdiction.

---

### Comparison: Cloud AI versus Edge AI

| Attribute | Cloud AI | Edge AI |
| --- | --- | --- |
| Compute | Elastic, large | Fixed, constrained |
| Latency | Variable, network dependent | Low, local |
| Bandwidth need | High for raw data | Low (events, features) |
| Connectivity dependence | High | Low |
| Data privacy | Data leaves site | Data can remain on-site |
| Training | Well suited | Limited (mostly inference) |
| Model size | Large models feasible | Compact, optimized models |
| Fleet learning | Straightforward | Requires orchestration or federation |
| Operational burden | Provider-managed services | Device fleet, patching, lifecycle |

---

### Design Guidelines and Best Practices

1. **Start with the decision and the cost of errors.** Choose metrics (precision, recall, latency) that reflect operational cost.
2. **Establish a non-ML baseline.** Thresholds, SPC, or physics-based models are useful references and fallbacks.
3. **Choose the simplest model that meets requirements.** Classical ML often suffices for tabular and low-frequency PLC data.
4. **Condition on operating state.** Train and infer in comparable states and loads.
5. **Keep training and inference preprocessing identical.** Version and test the feature pipeline together with the model.
6. **Benchmark on the target device** under realistic load, reporting tail latency and memory.
7. **Protect the control task.** Isolate inference resources and never let a slow or failed model block deterministic control.
8. **Validate in shadow mode** before allowing any automated action.
9. **Design for degraded operation.** Implement freshness checks, confidence handling, and deterministic fallbacks in the PLC.
10. **Version everything together:** Model, feature code, runtime, PLC program, and sensor configuration.
11. **Monitor drift and outcomes,** and plan retraining with governance.
12. **Secure the pipeline:** Signed models, per-device identity, segmented networks, and audit logs.
13. **Measure business value** against a pre-project baseline.

---

### Common Challenges

- **Limited labeled data:** Failures and defects are rare; mitigate with anomaly detection, data augmentation, simulation or digital twins, and pooled multi-asset data.
- **Class imbalance:** Accuracy is misleading; use precision, recall, F1, and cost-weighted evaluation.
- **Training-serving skew:** Inconsistent preprocessing between environments.
- **Hardware fragmentation:** Different accelerators require different toolchains and operator support.
- **Resource contention:** Inference degrading scan time or other services.
- **Model drift and decay:** Changes in equipment, products, or sensors.
- **Alert fatigue:** Excessive false positives reduce trust and adoption.
- **Skills gap:** Requires collaboration among controls engineers, data scientists, IT, and maintenance teams.
- **Lifecycle mismatch:** Industrial equipment lives for decades while ML software stacks change rapidly.
- **Proving value:** Define KPIs and baselines before starting.

---

### Implementation Roadmap

1. **Select high-value use cases** with measurable KPIs (scrap reduction, downtime avoidance, energy savings).
2. **Audit data and sensing:** Confirm that PLC tags, sensors, or cameras capture the relevant signal at adequate rates and quality.
3. **Choose deployment topology:** Edge-capable PLC, companion device, smart sensor, or hybrid.
4. **Build data pipelines** with context, timestamps, and quality codes.
5. **Develop a baseline** using non-ML methods.
6. **Train and validate models** with time-based or asset-based splits.
7. **Optimize and benchmark** on the target hardware.
8. **Run in shadow mode,** comparing predictions with real outcomes.
9. **Integrate with the PLC** through validated, advisory interfaces with fallbacks.
10. **Roll out in stages,** with monitoring and rollback.
11. **Scale using templates** and centralized fleet management.
12. **Govern the lifecycle:** Ownership, retraining, security reviews, and documentation.

---

### Illustration: Edge Inference Pipeline with PLC Validation

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 820 300" width="820" height="300" font-family="Arial, sans-serif" font-size="13">
<title>Edge Inference Pipeline with PLC Validation (svg_diagram)</title>
<text x="410" y="22" text-anchor="middle" font-weight="bold">Edge Inference Pipeline with PLC Validation (svg_diagram)</text>
<rect x="15" y="70" width="120" height="80" rx="8" fill="#e6f4ea" stroke="#2e7d32" />
<text x="75" y="105" text-anchor="middle">Sensors and</text>
<text x="75" y="125" text-anchor="middle">Cameras</text>
<rect x="165" y="70" width="130" height="80" rx="8" fill="#fff4e5" stroke="#ef6c00" />
<text x="230" y="100" text-anchor="middle">Preprocessing</text>
<text x="230" y="120" text-anchor="middle">window, filter,</text>
<text x="230" y="136" text-anchor="middle">normalize</text>
<rect x="325" y="70" width="140" height="80" rx="8" fill="#f3e5f5" stroke="#6a1b9a" />
<text x="395" y="100" text-anchor="middle">Inference Runtime</text>
<text x="395" y="120" text-anchor="middle">quantized model</text>
<text x="395" y="136" text-anchor="middle">(CPU / NPU / GPU)</text>
<rect x="495" y="70" width="140" height="80" rx="8" fill="#e8f0fe" stroke="#3b5998" />
<text x="565" y="100" text-anchor="middle">Post-processing</text>
<text x="565" y="120" text-anchor="middle">threshold, persistence,</text>
<text x="565" y="136" text-anchor="middle">confidence</text>
<rect x="665" y="70" width="140" height="80" rx="8" fill="#e6f4ea" stroke="#2e7d32" />
<text x="735" y="100" text-anchor="middle">PLC Program</text>
<text x="735" y="120" text-anchor="middle">validate, fallback,</text>
<text x="735" y="136" text-anchor="middle">actuate</text>
<line x1="135" y1="110" x2="165" y2="110" stroke="#333" stroke-width="2" marker-end="url(#aiarrow)" />
<line x1="295" y1="110" x2="325" y2="110" stroke="#333" stroke-width="2" marker-end="url(#aiarrow)" />
<line x1="465" y1="110" x2="495" y2="110" stroke="#333" stroke-width="2" marker-end="url(#aiarrow)" />
<line x1="635" y1="110" x2="665" y2="110" stroke="#333" stroke-width="2" marker-end="url(#aiarrow)" />
<rect x="325" y="200" width="140" height="50" rx="8" fill="#eceff1" stroke="#455a64" />
<text x="395" y="222" text-anchor="middle">Model Manager</text>
<text x="395" y="238" text-anchor="middle" font-size="11">signed, versioned</text>
<line x1="395" y1="200" x2="395" y2="150" stroke="#455a64" stroke-width="1.5" stroke-dasharray="5,4" marker-end="url(#aiarrow)" />
<rect x="600" y="200" width="205" height="50" rx="8" fill="#fde7e9" stroke="#c62828" />
<text x="702" y="222" text-anchor="middle">Deterministic Fallback</text>
<text x="702" y="238" text-anchor="middle" font-size="11">stale, invalid, or low confidence</text>
<line x1="735" y1="150" x2="735" y2="200" stroke="#c62828" stroke-width="1.5" stroke-dasharray="5,4" marker-end="url(#aiarrow)" />
<text x="410" y="285" text-anchor="middle" font-size="12">Latency budget applies end to end; the PLC retains timing and actuation authority</text>
</svg>

---

### Summary

**Conclusion**

Artificial intelligence and machine learning at the edge bring trained models close to PLC-controlled processes, enabling low-latency anomaly detection, classification, prediction, and vision-based inspection while keeping data on-site and reducing bandwidth. Effective deployments train in data-rich environments, compress models through quantization, pruning, and distillation, benchmark on the target hardware, and run inference in isolated runtimes with measured tail latency. The PLC retains deterministic control, timing, and actuation authority, treats ML outputs as validated advisory inputs, and applies deterministic fallbacks when results are stale, invalid, or low confidence. Sustainable programs add MLOps practices (signed models, staged rollout, drift monitoring, retraining), rigorous security, and governance, while safety functions remain in certified safety systems. Model performance, latency, and economics vary by application and hardware, so validate results on the target equipment and measure outcomes against a baseline.

**Related Topics**

- Edge computing and edge-capable PLCs
- Predictive maintenance using PLC-generated data
- Digital twins in automation
- Cloud connectivity for industrial data
- TinyML and microcontroller-based inference
- Machine vision and deep-learning-based inspection
- Model quantization, pruning, and distillation techniques
- ONNX, TensorFlow Lite, OpenVINO, and TensorRT deployment workflows
- MLOps and fleet management for edge devices
- Federated learning in industrial environments
- Anomaly detection and time-series modeling for industrial signals
- Reinforcement learning and simulation-based optimization for control
- Large language models and retrieval-augmented generation for industrial assistants
- AI safety, functional safety, and regulatory considerations for machine learning in automation
- IEC 62443 security for AI-enabled control systems
## MLOps: Deployment, Monitoring, and Drift Detection


### Overview and Motivation

**MLOps** is the set of engineering practices that combines machine learning, DevOps, and data engineering to build, deploy, monitor, and continuously improve ML models in production. In Cyber-Physical Systems (CPS) and Industry 4.0 environments, a model sits inside a feedback loop with a physical process: sensors feed the model, the model's output drives alarms, setpoints, or maintenance decisions, and those actions change the process that generates the next batch of sensor data.

This raises the stakes compared with purely digital ML:

- A degraded model can cause scrap, unplanned downtime, equipment damage, or safety incidents, not just a worse recommendation.
- The data-generating process (machines, sensors, materials, operators, weather) changes continuously, so **distribution shift is the normal condition**, not an exception.
- Deployment targets are heterogeneous (cloud, plant servers, industrial PCs, gateways, microcontrollers) and often disconnected or tightly controlled.
- Ground-truth labels (confirmed failures, quality inspection results) are scarce and arrive late.

This reference covers three tightly coupled disciplines:

1. **Deployment**: packaging, releasing, and operating models on cloud, edge, and device targets.
2. **Monitoring**: observing infrastructure, data, predictions, and physical outcomes.
3. **Drift detection**: statistically detecting when the data or the input-output relationship has changed, and responding.

### The MLOps Lifecycle for CPS

```mermaid
flowchart TD
    subgraph DATA["Data Plane"]
        A[Sensors / PLCs / SCADA] --> B[Edge Gateway: validation and feature extraction]
        B --> C[Telemetry Bus: MQTT / Kafka]
        C --> D[Time-Series Store and Feature Store]
    end
    subgraph BUILD["Build Plane"]
        D --> E[Training and Evaluation Pipeline]
        E --> F{Evaluation Gates Pass?}
        F -- No --> E
        F -- Yes --> G[Model Registry: versioned and signed]
    end
    subgraph RUN["Run Plane"]
        G --> H[Shadow Deployment]
        H --> I[Canary on Subset of Assets]
        I --> J[Fleet Rollout]
        J --> K[Inference Service: edge / cloud]
    end
    subgraph OBSERVE["Observe Plane"]
        K --> L[Telemetry: inputs, predictions, latency]
        L --> M[Drift and Performance Monitors]
        M --> N{Alert or Retrain Trigger?}
        N -- Yes --> E
        N -- Rollback --> G
    end
    K --> O[Actuation / HMI / Maintenance System]
    O -. outcomes and labels .-> D
```

#### Commonly Described Maturity Levels

| Level | Description | Typical CPS Symptom |
| --- | --- | --- |
| 0 | Manual: notebooks, hand-copied model files | Model on one engineer's laptop, copied to a gateway via USB |
| 1 | Automated training pipeline, manual deployment | Retrains weekly, but rollout is a ticket to the OT team |
| 2 | CI/CD for pipelines and models, automated gates, monitored rollouts | Signed artifacts, staged fleet rollout, drift-triggered retraining |

### CPS-Specific Constraints

| Concern | Implication for MLOps |
| --- | --- |
| Latency and determinism | Inference must meet control-loop or scan-cycle deadlines. Track p99 and max latency, not just the mean |
| Intermittent connectivity | Edge nodes need store-and-forward telemetry and must run autonomously |
| Hardware heterogeneity | Multiple build targets (x86, ARM, GPU, NPU, MCU) and per-target accuracy and latency validation |
| Safety and certification | Learned components are wrapped by verified safety logic; changes follow change-management and approval |
| Label scarcity and delay | Failures are rare. Labels come from work orders or inspections days or weeks later |
| Feedback loops | Model-driven interventions (e.g., early maintenance) censor or alter future labels |
| Security | OT network segmentation, no inbound connections to control zones, signed artifacts (IEC 62443 concepts) |
| Long asset lifecycles | Machines live for decades, models and software stacks for months. Plan for long-term compatibility |
| Maintenance windows | Updates may only be possible during scheduled downtime or shift changes |

### Deployment

#### Deployment Topologies

| Topology | Typical Latency | Typical Use | Trade-offs |
| --- | --- | --- | --- |
| Cloud inference | 50 ms to seconds | Fleet-wide analytics, remaining useful life (RUL) dashboards, batch scoring | Elastic and easy to update, but depends on connectivity and raises data-egress concerns |
| Plant or fog server | 5 to 100 ms | Line-level analytics, multi-sensor fusion | Local control with moderate operational burden |
| Edge gateway or industrial PC | 1 to 50 ms | Condition monitoring, vision inspection | Low latency and offline-capable, but needs fleet management |
| On-device (TinyML, MCU, smart sensor) | Microseconds to a few ms | Anomaly detection at the sensor, keyword or vibration triggers | Extreme resource limits, hard to update |
| Hybrid | Mixed | Edge inference, cloud training and monitoring | Most common in practice, but more moving parts |

Latency ranges are indicative and depend on model size, hardware, and network.

#### Model Packaging and Formats

| Format or Runtime | Notes |
| --- | --- |
| **ONNX** and **ONNX Runtime** | Framework-neutral interchange format with many execution providers. A common default for heterogeneous fleets |
| **TorchScript / ExecuTorch** | PyTorch-native deployment paths. Tooling evolves quickly, so check current guidance |
| **TensorFlow Lite / LiteRT** | Mobile, embedded, and microcontroller targets |
| **TensorRT engines** | GPU-specific optimized engines. Not portable across GPU architectures or TensorRT versions |
| **OpenVINO IR** | Optimized for Intel CPUs, iGPUs, and NPUs |
| **Pickle / joblib** | Avoid for production artifacts. Deserialization can execute arbitrary code. Prefer ONNX or safer formats, and sign artifacts |

**Optimization techniques** (each must be re-validated on accuracy and latency afterward):

- **Post-training quantization (PTQ)**: converts weights and activations to INT8 using calibration data. Calibration data must represent *current* operating conditions, otherwise quantization error grows under drift.
- **Quantization-aware training (QAT)**: simulates quantization during training for better accuracy at low precision.
- **Pruning and distillation**: reduce model size and compute.
- **Operator fusion and graph optimization**: handled by runtimes such as ONNX Runtime or TensorRT.

**Conversion parity test** (verify the exported model matches the reference):

```python
import numpy as np
import onnxruntime as ort
import torch

def assert_onnx_parity(torch_model, onnx_path, sample_batch, rtol=1e-3, atol=1e-5):
    torch_model.eval()
    with torch.no_grad():
        ref = torch_model(torch.from_numpy(sample_batch)).numpy()
    sess = ort.InferenceSession(onnx_path, providers=["CPUExecutionProvider"])
    out = sess.run(None, {sess.get_inputs()[0].name: sample_batch})[0]
    np.testing.assert_allclose(out, ref, rtol=rtol, atol=atol)
```

#### Serving Patterns

| Pattern | Description | CPS Example |
| --- | --- | --- |
| Embedded in-process | Model loaded inside the application on the gateway | Vibration classifier inside an edge agent |
| Online service (REST/gRPC) | Model behind a network API | Quality-inspection microservice called by a line controller |
| Streaming | Consumes a topic and emits predictions to another topic | Anomaly scores from an MQTT or Kafka stream |
| Batch | Scheduled scoring of stored data | Nightly RUL estimation for all assets |
| Multi-model server | One server hosts many models with dynamic batching | Triton or KServe in a plant cluster |

#### Reference Implementation: ONNX Inference Service with Guards and Metrics

**Example**

```python
import os, time
import numpy as np
import onnxruntime as ort
from fastapi import FastAPI, HTTPException
from pydantic import BaseModel, Field
from prometheus_client import Counter, Histogram, make_asgi_app
from scipy.stats import chi2

MODEL_PATH = os.getenv("MODEL_PATH", "/models/fault_classifier.onnx")
MODEL_VERSION = os.getenv("MODEL_VERSION", "unknown")
N_FEATURES = 12

session = ort.InferenceSession(MODEL_PATH, providers=["CPUExecutionProvider"])
INPUT_NAME = session.get_inputs()[0].name

LATENCY = Histogram(
    "inference_latency_seconds", "Model inference latency", ["model_version"],
    buckets=(0.001, 0.0025, 0.005, 0.01, 0.025, 0.05, 0.1, 0.25),
)
PRED_COUNT = Counter("predictions_total", "Predictions by class", ["model_version", "predicted_class"])
REJECTED = Counter("input_rejected_total", "Inputs rejected by guard", ["reason"])
FALLBACKS = Counter("fallback_total", "Fallback-to-rule events", ["reason"])
CONFIDENCE = Histogram(
    "prediction_confidence", "Max class probability", ["model_version"],
    buckets=(0.5, 0.6, 0.7, 0.8, 0.9, 0.95, 0.99, 1.0),
)

class InputGuard:
    """Plausibility and out-of-distribution checks fitted on training data."""
    def __init__(self, train_X: np.ndarray, margin=0.2, ood_quantile=0.999):
        self.lo = train_X.min(axis=0) - margin * np.ptp(train_X, axis=0)
        self.hi = train_X.max(axis=0) + margin * np.ptp(train_X, axis=0)
        self.mu = train_X.mean(axis=0)
        cov = np.cov(train_X, rowvar=False) + 1e-6 * np.eye(train_X.shape[1])
        self.prec = np.linalg.inv(cov)
        self.d2_max = chi2.ppf(ood_quantile, df=train_X.shape[1])  # approximate for near-Gaussian features

    def check(self, x: np.ndarray):
        if not np.all(np.isfinite(x)):
            return False, "non_finite"
        if np.any(x < self.lo) or np.any(x > self.hi):
            return False, "out_of_range"
        d = x - self.mu
        if float(d @ self.prec @ d) > self.d2_max:
            return False, "ood_mahalanobis"
        return True, "ok"

# In production, load the fitted guard (parameters saved alongside the model artifact)
guard = InputGuard(np.load(os.getenv("GUARD_REF", "/models/train_features.npy")))

def rule_based_fallback(x: np.ndarray) -> int:
    """Conservative deterministic logic maintained by process engineers."""
    return 1 if x[0] > 4.5 else 0   # e.g., RMS vibration above alarm limit

class PredictRequest(BaseModel):
    asset_id: str
    timestamp: float
    features: list[float] = Field(min_length=N_FEATURES, max_length=N_FEATURES)

app = FastAPI()
app.mount("/metrics", make_asgi_app())

@app.post("/predict")
def predict(req: PredictRequest):
    x = np.asarray(req.features, dtype=np.float32)
    ok, reason = guard.check(x)
    if not ok:
        REJECTED.labels(reason).inc()
        FALLBACKS.labels(reason).inc()
        return {"asset_id": req.asset_id, "model_version": MODEL_VERSION,
                "source": "fallback_rule", "reason": reason,
                "prediction": rule_based_fallback(x)}

    t0 = time.perf_counter()
    # Assumes probabilities are exported as a [1, n_classes] tensor (e.g., ZipMap disabled)
    probs = session.run(None, {INPUT_NAME: x[None, :]})[-1][0]
    LATENCY.labels(MODEL_VERSION).observe(time.perf_counter() - t0)

    cls = int(np.argmax(probs)); conf = float(probs[cls])
    PRED_COUNT.labels(MODEL_VERSION, str(cls)).inc()
    CONFIDENCE.labels(MODEL_VERSION).observe(conf)
    return {"asset_id": req.asset_id, "model_version": MODEL_VERSION,
            "source": "model", "prediction": cls, "confidence": conf}
```

**Key Points**

- The model never sees non-finite, implausible, or strongly out-of-distribution inputs. A deterministic rule takes over instead.
- Every response carries `model_version` and `source`, enabling audit and per-version comparison.
- Metrics labeled by `model_version` allow canary versus baseline comparison.
- Output layout depends on how the model was exported. Verify against your converter. Pydantic v1 uses `min_items` where v2 uses `min_length`.

#### Safety Architecture for Learned Components

In CPS, a learned component is usually not the last line of defense. Common patterns:

- **Simplex architecture**: a high-performance (possibly learned) controller runs alongside a simpler, verified safety controller. A decision module switches to the safety controller when a safety envelope is about to be violated.
- **Runtime monitors**: input plausibility (range, rate-of-change, stuck-at), OOD detection (Mahalanobis distance, reconstruction error), and output sanity checks.
- **Calibrated confidence thresholds**: low-confidence predictions defer to rules or human review. Calibration (Platt scaling, isotonic regression) must itself be re-checked after drift.
- **Watchdogs and heartbeats**: detect a hung or crashed inference service and trigger fail-safe behavior.
- **Fail-safe vs fail-operational**: define explicitly what the plant should do if the model is unavailable (stop, hold last value, switch to rules).

#### Release Strategies

```mermaid
stateDiagram-v2
    [*] --> Registered: training pipeline passes gates
    Registered --> Staging: integration tests, hardware-in-the-loop
    Staging --> Shadow: approved for non-actuating run
    Shadow --> Canary: shadow metrics acceptable
    Canary --> Production: canary SLOs met
    Production --> Retired: superseded
    Shadow --> Staging: regressions found
    Canary --> RolledBack: SLO breach or drift alarm
    Production --> RolledBack: incident
    RolledBack --> Registered: fix and retrain
    Retired --> [*]
```

| Strategy | How It Works | CPS Considerations |
| --- | --- | --- |
| **Shadow** | The new model receives live inputs and logs predictions but does not actuate | Safest for control-adjacent models. Needs enough time to cover process regimes (shifts, products, seasons) |
| **Canary** | The new model serves a small subset of assets, lines, or sites | Pick comparable, lower-criticality assets. Define rollback criteria in advance |
| **Blue/green** | Two full environments, with traffic switched atomically | Fits plant servers. Atomic switchback is valuable |
| **A/B test** | Randomized split to compare business metrics | Hard in CPS because assets differ. Use paired or stratified designs |
| **Champion/challenger** | Challenger scores in parallel and is promoted when it outperforms | Common for predictive maintenance where decisions are advisory |
| **Staged fleet rollout** | Progressive waves by plant, line, or asset class | Combine with maintenance windows and OTA update tooling |

**Example: Argo Rollouts canary (Kubernetes or K3s)**

```yaml
apiVersion: argoproj.io/v1alpha1
kind: Rollout
metadata:
  name: fault-classifier
spec:
  replicas: 4
  selector:
    matchLabels: {app: fault-classifier}
  strategy:
    canary:
      steps:
        - setWeight: 10
        - pause: {duration: 30m}
        - setWeight: 50
        - pause: {duration: 30m}
        # An AnalysisTemplate querying Prometheus (latency, rejection rate,
        # prediction-distribution shift) can gate promotion automatically.
  template:
    metadata:
      labels: {app: fault-classifier, model_version: "v14"}
    spec:
      containers:
        - name: server
          image: registry.plant.local/fault-classifier:v14
          env:
            - {name: MODEL_VERSION, value: "v14"}
          readinessProbe:
            httpGet: {path: /metrics, port: 8000}
          resources:
            requests: {cpu: "500m", memory: "512Mi"}
            limits:   {cpu: "1",    memory: "1Gi"}
```

Argo Rollouts' schema and traffic-routing options vary by version and cluster setup. Verify against current documentation.

#### Model Registry and Versioning

A **model registry** is the system of record for model artifacts, their lineage (code commit, data snapshot, hyperparameters), evaluation results, and lifecycle state.

**Example: MLflow registration with aliases**

```python
import mlflow
from mlflow import MlflowClient

mlflow.set_tracking_uri("http://mlflow.plant.local:5000")

with mlflow.start_run() as run:
    mlflow.log_params({"model": "hist_gbm", "data_snapshot": "dvc:3f9a1c", "git_sha": "a1b2c3d"})
    mlflow.log_metrics({"val_f1_macro": 0.912, "val_recall_fault": 0.947})
    # Newer MLflow releases use `name=`; older ones use `artifact_path=`. Check your version.
    mlflow.sklearn.log_model(model, name="model", registered_model_name="bearing-fault-classifier")

client = MlflowClient()
latest = client.search_model_versions("name='bearing-fault-classifier'")[0].version
client.set_registered_model_alias("bearing-fault-classifier", "challenger", latest)
# After shadow and canary success:
client.set_registered_model_alias("bearing-fault-classifier", "champion", latest)

# Consumers resolve by alias, not by hard-coded version:
champion = mlflow.pyfunc.load_model("models:/bearing-fault-classifier@champion")
```

Aliases are the current MLflow mechanism for lifecycle labeling. The older "stages" API is deprecated in recent releases.

#### CI/CD/CT Pipeline

MLOps extends CI/CD with **Continuous Training (CT)**, in which the pipeline retrains and re-evaluates models automatically on triggers (schedule, drift, new labels).

| Stage | Checks |
| --- | --- |
| Code CI | Linting, unit tests for feature code, type checks |
| Data validation | Schema, ranges, missingness, timestamp monotonicity, sampling-rate consistency (Great Expectations, Pandera, TFDV) |
| Training | Reproducible environment, pinned seeds and dependencies, data versioning (DVC, lakeFS) |
| Evaluation gates | Aggregate and per-slice metrics (per asset class, operating regime, sensor vendor), compared with champion |
| Robustness tests | Added sensor noise, dropout of channels, calibration offsets, time misalignment |
| Conversion and parity | ONNX or TFLite export, numerical parity test, quantization accuracy check |
| Hardware validation | Latency and memory on target device or hardware-in-the-loop (HIL) bench |
| Security and supply chain | Dependency scanning, SBOM, artifact signing (e.g., Sigstore cosign) |
| Registration and approval | Registry entry with lineage, with human approval for safety-relevant systems |

**Example: evaluation gate script**

```python
import json, sys

cand = json.load(open("candidate_metrics.json"))
champ = json.load(open("champion_metrics.json"))

GATES = [
    ("recall_fault",   lambda c, h: c >= h - 0.005, "Fault recall must not regress by more than 0.5 pts"),
    ("false_alarm_rate", lambda c, h: c <= h * 1.10, "False alarms must not increase by more than 10%"),
    ("p99_latency_ms", lambda c, _: c <= 10.0,       "p99 latency must fit the 10 ms budget"),
]

failures = [msg for key, ok, msg in GATES if not ok(cand[key], champ[key])]
# Per-slice floor: no operating regime may fall below a minimum recall
failures += [f"Slice {s} recall {v:.3f} < 0.85" for s, v in cand["slice_recall"].items() if v < 0.85]

if failures:
    print("GATE FAILED:\n- " + "\n- ".join(failures)); sys.exit(1)
print("All gates passed")
```

**Example: pipeline skeleton (GitHub Actions)**

```yaml
name: model-ci
on: {push: {branches: [main]}}
jobs:
  build-validate:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v4
      - run: pip install -r requirements.lock
      - run: pytest tests/ -q                       # feature code and data-contract tests
      - run: python pipelines/train.py --config configs/prod.yaml
      - run: python pipelines/export_onnx.py && python tests/parity_test.py
      - run: python pipelines/evaluate.py && python pipelines/gate.py
      - run: python pipelines/register.py           # push to the model registry
```

Hosted CI runners cannot reach air-gapped OT networks. Real deployments typically separate CI (IT side) from a controlled promotion path into the plant.

#### Avoiding Training-Serving Skew

**Training-serving skew** occurs when features computed at inference differ from those used in training. Typical causes in CPS: different resampling or filtering on the edge versus the offline pipeline, firmware changes to sensor preprocessing, and clock or timezone mismatches.

Mitigations:

- Share one feature-computation library between training and serving, or use a feature store (e.g., Feast).
- Log the *served* features and regularly compare them with offline recomputation from raw data.
- Include window definitions, sampling rate, and filter parameters in the model's metadata.

#### Over-the-Air (OTA) Updates for Edge Fleets

- **Atomic, A/B partition updates**: write the new image to the inactive partition, switch on reboot, and revert automatically if health checks fail (tools like Mender, RAUC, SWUpdate, Eclipse hawkBit).
- **Signed and verified artifacts**: verify signatures on-device before activation.
- **Staged waves with health gates**: promote only if telemetry from the previous wave is healthy.
- **Pull-based updates**: devices initiate outbound connections, avoiding inbound firewall holes into OT zones.
- **Rollback path**: keep the previous model and runtime on-device.
- **Compatibility matrix**: track which model versions run on which runtime, firmware, and hardware revisions.

Edge orchestration platforms include K3s, KubeEdge, AWS IoT Greengrass, and Azure IoT Edge. Product support lifecycles change, so verify current status before committing.

### Monitoring

#### The Four Monitoring Layers

| Layer | Questions | Example Signals |
| --- | --- | --- |
| **1. Infrastructure and service health** | Is the service up, fast, and within resources? | CPU, memory, GPU and device temperature, p50/p95/p99 latency, error rate, queue depth, restarts |
| **2. Data quality** | Is the incoming data valid? | Missing rate, schema violations, out-of-range values, stuck-at sensors, timestamp gaps, sampling-rate changes, staleness |
| **3. Model behavior** | Are inputs and outputs behaving as expected? | Feature distributions, prediction distribution, confidence distribution, rejection and fallback rates, drift scores |
| **4. Outcomes** | Is the model producing value in the physical world? | Precision/recall (when labels arrive), RUL error, false alarm rate, unplanned downtime, scrap rate, OEE |

The first two layers are available immediately. The fourth is the "truth" but is delayed. Layer 3 acts as the **early warning system** between them.

#### Telemetry Design for Constrained Environments

- **Aggregate at the edge**: send histograms, quantile sketches (e.g., t-digest), and summary statistics per window instead of raw high-rate waveforms.
- **Sample raw data selectively**: keep full-resolution windows around alarms, low-confidence predictions, and drift events.
- **Store-and-forward**: buffer telemetry locally during outages with bounded disk usage and backfill on reconnection.
- **Time synchronization**: use NTP/PTP-synchronized timestamps. Drift detection across assets assumes comparable clocks.
- **Privacy and IP**: process data can be commercially sensitive. Define what may leave the plant.

**Example inference record**

```json
{
  "ts": "2026-10-06T08:15:02.113Z",
  "asset_id": "press-14",
  "model": "bearing-fault-classifier",
  "model_version": "v14",
  "feature_set_version": "fs-7",
  "features_summary": {"rms": 2.31, "kurtosis": 3.4, "crest": 4.1},
  "prediction": 0,
  "confidence": 0.93,
  "source": "model",
  "latency_ms": 3.2
}
```

#### Instrumentation and Alerting

**Example: Prometheus alerting rules**

```yaml
groups:
  - name: ml-monitoring
    rules:
      - alert: InferenceLatencyHigh
        expr: histogram_quantile(0.99, sum by (le, model_version) (rate(inference_latency_seconds_bucket[5m]))) > 0.010
        for: 10m
        labels: {severity: warning}
        annotations: {summary: "p99 latency above 10 ms budget"}

      - alert: FallbackRateHigh
        expr: sum(rate(fallback_total[15m])) / sum(rate(predictions_total[15m])) > 0.05
        for: 15m
        labels: {severity: warning}
        annotations: {summary: "More than 5% of requests are served by the rule-based fallback"}

      - alert: FeatureDriftMajor
        expr: max by (model, feature) (ml_feature_psi) > 0.25
        for: 30m
        labels: {severity: critical}
        annotations: {summary: "Major distribution shift on feature {{ $labels.feature }}"}
```

**Alerting principles for CPS**

- Route alerts to the right audience. Data-quality alarms often belong to OT or instrumentation engineers, not ML engineers.
- Use `for:` durations and hysteresis to suppress transients (start-ups, shutdowns, changeovers).
- Suppress or contextualize alerts during known events (maintenance, recipe changes) using plant-state signals.
- Distinguish **warning** (investigate) from **critical** (act, e.g., switch to fallback).
- Track alert precision. Alarm fatigue is a real operational risk.

#### Ground Truth and Delayed Labels

| Label Source | Typical Delay | Pitfalls |
| --- | --- | --- |
| Maintenance work orders (CMMS) | Days to weeks | Free-text, inconsistent coding, missing timestamps |
| Quality inspection / lab results | Minutes to days | Sampled, not exhaustive |
| Operator feedback on alarms | Minutes to hours | Subjective, selective |
| Run-to-failure outcomes | Weeks to months | Rare, and interventions censor outcomes |

**Selective labels problem**: if the model triggers maintenance that prevents a failure, the counterfactual "would have failed" is never observed. Metrics computed only on observed outcomes are biased. Mitigations include periodic randomized holdouts of non-intervention (when safe), survival-analysis methods that handle censoring, and expert-reviewed samples.

**Label-free performance estimation**: when labels lag, methods such as confidence-based performance estimation (CBPE, popularized by NannyML) estimate classification metrics from calibrated confidence scores. These depend on calibration quality and on covariate shift being the dominant shift type. They degrade under concept drift, so treat them as indicators, not replacements for labels.

### Drift Detection

#### Formal Definitions

Let $X$ be the input features and $Y$ the target. The joint distribution factorizes as:

$$P(X, Y) = P(Y \mid X)\,P(X) = P(X \mid Y)\,P(Y)$$

Drift means this joint distribution at deployment time $t$ differs from the training distribution $s$:

| Type | Formal Condition | CPS Example |
| --- | --- | --- |
| **Covariate shift** (data drift) | $P_t(X) \neq P_s(X)$ while $P_t(Y \mid X) = P_s(Y \mid X)$ | Ambient temperature rises, or a new product mix changes load profiles. The physics linking vibration to bearing health is unchanged |
| **Prior (label) shift** | $P_t(Y) \neq P_s(Y)$ while $P_t(X \mid Y) = P_s(X \mid Y)$ | Fault frequency increases because a batch of components is defective |
| **Concept drift** | $P_t(Y \mid X) \neq P_s(Y \mid X)$ | A replacement bearing grade changes the vibration signature of a "healthy" machine, or a retrofit alters failure modes |
| **Prediction drift** | Distribution of model outputs changes | Fraction of "anomaly" predictions doubles. Observable without labels |

Covariate shift does not necessarily harm accuracy, especially if the model is well-calibrated across the shifted region. Concept drift always invalidates the learned mapping. Monitoring must therefore connect input drift to actual impact.

When the conditional $P(Y \mid X)$ is stable, covariate shift can be corrected with importance weights:

$$w(x) = \frac{p_t(x)}{p_s(x)} \approx \frac{P(d = t \mid x)}{P(d = s \mid x)} \cdot \frac{n_s}{n_t}$$

where $d$ is the output of a domain classifier distinguishing source (training) from target (current) samples.

#### Temporal Patterns of Drift

| Pattern | Description | CPS Cause |
| --- | --- | --- |
| **Sudden (abrupt)** | Instant change | Sensor replacement, firmware update, recipe change |
| **Gradual** | Old and new regimes interleave, with the new one winning over time | Supplier transition, phased retrofit |
| **Incremental** | Slow continuous change | Sensor aging, fouling, ambient trends |
| **Recurring (seasonal)** | Regimes repeat | Day/night temperature, summer/winter, shift patterns |
| **Transient / outlier** | Brief excursion | Start-up, shutdown, power glitch. Not true drift |

#### CPS-Specific Drift Sources

- **Sensor degradation and recalibration**: offset (bias), gain change, increased noise, or hysteresis. Replacing a sensor can cause a step change in the feature distribution.
- **Processing changes**: firmware updates that alter filtering, sampling rate, or units. This is a frequent source of silent breaks.
- **Process and product changes**: new materials, recipes, tooling, or production rates.
- **Environmental factors**: temperature, humidity, vibration from adjacent equipment.
- **Control changes**: retuned controllers change closed-loop signals even when the plant is unchanged.
- **Feedback effects**: model-driven actions change the data the model later sees.
- **Malicious manipulation**: spoofed or tampered sensor data may present as drift, so drift monitors are also a security signal.

> **Important nuance**: In predictive maintenance, gradual *degradation* of equipment is typically the **signal** the model is designed to detect, not drift. Drift is a change in the relationship between observations and condition, or in the baseline of healthy behavior.

#### Drift vs Sensor Fault vs Real Process Change

| Observation | Likely Cause | Diagnostic Step |
| --- | --- | --- |
| One channel shifts, correlated channels do not | Sensor fault or recalibration | Cross-sensor consistency, physics checks, maintenance log |
| Step change at a firmware or deployment timestamp | Processing change | Compare feature-pipeline versions around the timestamp |
| Many channels shift on one asset only | Asset-specific change (repair, retrofit) | Per-asset comparison and work orders |
| Shift across the fleet at a calendar boundary | Seasonality or supplier change | Compare to the same period last year |
| Inputs shifted, labeled performance stable | Benign covariate shift | Monitor, possibly widen the reference window |
| Inputs stable, labeled performance drops | Concept drift (or label-quality change) | Inspect label pipeline, investigate process changes |

#### Univariate Detection Methods

Compare a **reference window** (training data or a validated stable period) with a **current window** for each feature.

**Population Stability Index (PSI)** over $B$ bins with reference proportions $p_i$ and current proportions $q_i$:

$$\mathrm{PSI} = \sum_{i=1}^{B} (q_i - p_i)\,\ln\frac{q_i}{p_i}$$

A widely used rule of thumb from credit-risk practice treats PSI below 0.1 as stable, 0.1 to 0.25 as moderate shift, and above 0.25 as major shift. [Inference] These thresholds are heuristics and may not transfer directly to sensor data. Calibrate them on historical stable and drifted periods.

**Two-sample Kolmogorov–Smirnov (KS) test** for continuous features:

$$D = \sup_x \left| F_{\mathrm{ref}}(x) - F_{\mathrm{cur}}(x) \right|$$

**Kullback–Leibler and Jensen–Shannon divergence**:

$$D_{\mathrm{KL}}(P \parallel Q) = \sum_i P(i)\ln\frac{P(i)}{Q(i)}, \qquad \mathrm{JS}(P \parallel Q) = \tfrac{1}{2}D_{\mathrm{KL}}(P \parallel M) + \tfrac{1}{2}D_{\mathrm{KL}}(Q \parallel M), \quad M = \tfrac{1}{2}(P+Q)$$

JS is symmetric and bounded, which makes thresholds easier to set. Note that `scipy.spatial.distance.jensenshannon` returns the *distance* (the square root of the divergence).

**Wasserstein-1 (Earth Mover's) distance** in one dimension:

$$W_1(F, G) = \int_{-\infty}^{\infty} \left| F(x) - G(x) \right| dx$$

It is expressed in the feature's own units, so it is directly interpretable (e.g., "the RMS distribution moved by 0.15 mm/s on average").

**Chi-square test** for categorical features (machine mode, product type, alarm codes), applied to a contingency table of counts.

| Method | Data Type | Strengths | Weaknesses |
| --- | --- | --- | --- |
| PSI | Continuous (binned), categorical | Simple, widely understood | Sensitive to binning and bin counts |
| KS test | Continuous | Non-parametric, no binning | Over-sensitive at large $n$, assumes independent samples |
| JS divergence | Binned or categorical | Symmetric, bounded | Needs binning |
| Wasserstein | Continuous | Interpretable units, shift-sensitive | Harder to threshold universally |
| Chi-square | Categorical | Standard test | Requires adequate expected counts per cell |

#### Statistical Pitfalls for Sensor Data

1. **Autocorrelation violates independence**: consecutive samples from a 1 kHz sensor are strongly correlated. Tests like KS then produce far too many false positives. Mitigate by computing **window-level features** (RMS, kurtosis, crest factor, spectral band energies) and comparing distributions of those, or by subsampling and block-bootstrapping.
2. **Large samples make everything "significant"**: p-values shrink with $n$. Always require both significance **and** a minimum effect size (e.g., PSI or Wasserstein threshold).
3. **Multiple testing**: with $d$ features at level $\alpha$, expect about $d\alpha$ false alarms. Use Bonferroni ($\alpha' = \alpha/d$), Benjamini–Hochberg, or alert on the *share* of drifted features.
4. **Operating-mode confounding**: pooling start-up, idle, and full-load data creates multimodal distributions. Condition on operating mode, or compare like with like.
5. **Seasonality**: a reference window from summer will "drift" every winter. Use seasonally matched references or models that include seasonal covariates.

#### Multivariate Detection

Per-feature tests miss changes in correlations (e.g., two features each unchanged marginally, but their relationship broken).

- **Domain classifier**: train a classifier to distinguish reference from current samples. A cross-validated ROC AUC near 0.5 indicates no detectable shift. Higher values indicate drift, and feature importances localize the cause.
- **Maximum Mean Discrepancy (MMD)** with kernel $k$:

$$\mathrm{MMD}^2(P, Q) = \mathbb{E}_{x,x'}[k(x,x')] + \mathbb{E}_{y,y'}[k(y,y')] - 2\,\mathbb{E}_{x,y}[k(x,y)]$$

- **Reconstruction error**: train an autoencoder or PCA on reference data. Rising reconstruction error signals structural change.
- **Embedding drift**: for images or learned representations, apply the above to model embeddings.

**Example: domain classifier and MMD permutation test**

```python
import numpy as np
from scipy.spatial.distance import pdist
from sklearn.ensemble import HistGradientBoostingClassifier
from sklearn.metrics import roc_auc_score
from sklearn.metrics.pairwise import rbf_kernel
from sklearn.model_selection import StratifiedKFold, cross_val_predict

def domain_classifier_auc(X_ref, X_cur, seed=0):
    X = np.vstack([X_ref, X_cur])
    y = np.r_[np.zeros(len(X_ref)), np.ones(len(X_cur))]
    clf = HistGradientBoostingClassifier(max_depth=4, random_state=seed)
    cv = StratifiedKFold(n_splits=5, shuffle=True, random_state=seed)
    proba = cross_val_predict(clf, X, y, cv=cv, method="predict_proba")[:, 1]
    return roc_auc_score(y, proba)   # ~0.5: indistinguishable, near 1.0: strong drift
    # For autocorrelated data, prefer blocked (non-shuffled) splits to avoid leakage.

def mmd_permutation_test(X, Y, n_perm=200, seed=0):
    rng = np.random.default_rng(seed)
    Z = np.vstack([X, Y]); n = len(X)
    sub = Z[rng.choice(len(Z), size=min(len(Z), 1000), replace=False)]
    gamma = 1.0 / (2.0 * np.median(pdist(sub)) ** 2 + 1e-12)   # median heuristic
    K = rbf_kernel(Z, gamma=gamma)

    def mmd2(ix, iy):
        return K[np.ix_(ix, ix)].mean() + K[np.ix_(iy, iy)].mean() - 2 * K[np.ix_(ix, iy)].mean()

    idx = np.arange(len(Z))
    observed = mmd2(idx[:n], idx[n:])
    exceed = 0
    for _ in range(n_perm):
        rng.shuffle(idx)
        exceed += mmd2(idx[:n], idx[n:]) >= observed
    return observed, (exceed + 1) / (n_perm + 1)     # statistic, permutation p-value
```

The kernel matrix is $O(n^2)$ in memory. Subsample for large windows.

#### Streaming (Sequential) Change Detectors

For online monitoring of a scalar stream (an error rate, an anomaly score, a feature mean), sequential detectors run in constant memory.

**CUSUM** (detects a mean shift from a known baseline $\mu_0$, $\sigma$, with slack $k$):

$$S_t = \max\!\left(0,\; S_{t-1} + \frac{x_t - \mu_0}{\sigma} - k\right), \quad \text{alarm if } S_t > h$$

**Page–Hinkley** (detects an increase in the mean, using the running mean $\bar{x}_t$ and tolerance $\delta$):

$$m_T = \sum_{t=1}^{T}\left(x_t - \bar{x}_t - \delta\right), \qquad M_T = \min_{t \le T} m_t, \qquad \text{alarm if } m_T - M_T > \lambda$$

**ADWIN (Adaptive Windowing)** maintains a variable-length window and splits it into two sub-windows $W_0$ and $W_1$. It signals drift when their means differ by more than a threshold:

$$\left|\hat{\mu}_{W_0} - \hat{\mu}_{W_1}\right| > \varepsilon_{\mathrm{cut}}, \qquad \varepsilon_{\mathrm{cut}} \approx \sqrt{\frac{1}{2m}\ln\frac{4}{\delta'}}$$

where $m$ is the harmonic mean of the two sub-window sizes and $\delta'$ a confidence parameter. This is a simplified Hoeffding-style form. The published algorithm uses a variance-aware bound and an efficient bucket structure.

**DDM / EDDM** monitor the error rate of a classifier and its standard deviation, signaling warning and drift levels. They require a stream of correctness labels.

| Detector | Input | Needs Labels | Detects | Key Parameters |
| --- | --- | --- | --- | --- |
| CUSUM | Scalar stream | No (needs baseline) | Small persistent mean shifts | $k$, $h$ |
| Page–Hinkley | Scalar stream | No | Mean increase (negate for decrease) | $\delta$, $\lambda$ |
| ADWIN | Scalar stream | No | Mean change at multiple scales | $\delta$ |
| DDM / EDDM | Error indicators | Yes | Classifier error-rate increase | Warning/drift levels |

Tuning trades off **average run length to false alarm** (ARL$_0$, higher is better) against **detection delay** (lower is better). Sensitive settings detect faster but alarm more often.

**Example: Page–Hinkley from scratch and ADWIN with `river`**

```python
import numpy as np

class PageHinkley:
    """Detects an increase in the mean of a stream. Feed -x to detect a decrease."""
    def __init__(self, delta=0.005, threshold=50.0, min_samples=30):
        self.delta, self.threshold, self.min_samples = delta, threshold, min_samples
        self.reset()

    def reset(self):
        self.n, self.mean, self.m, self.m_min = 0, 0.0, 0.0, 0.0

    def update(self, x: float) -> bool:
        self.n += 1
        self.mean += (x - self.mean) / self.n          # running mean
        self.m += x - self.mean - self.delta
        self.m_min = min(self.m_min, self.m)
        return self.n >= self.min_samples and (self.m - self.m_min) > self.threshold

rng = np.random.default_rng(42)
stream = np.r_[rng.normal(0.0, 1.0, 1000), rng.normal(1.0, 1.0, 500)]   # mean shift at t=1000

ph = PageHinkley(delta=0.05, threshold=30.0)
for t, x in enumerate(stream):
    if ph.update(x):
        print(f"Page-Hinkley alarm at t={t}")
        break

# ADWIN via river (API details differ by version, so check your installed release)
from river import drift
adwin = drift.ADWIN(delta=0.002)
for t, x in enumerate(stream):
    adwin.update(x)
    if adwin.drift_detected:
        print(f"ADWIN drift at t={t}")
        break
```

**Output** (illustrative; exact indices depend on seed, parameters, and library version)

```text
Page-Hinkley alarm at t=1040
ADWIN drift at t=1055
```

Both detectors fire shortly after the true change point at $t = 1000$. The gap is the **detection delay**.

#### A Complete Feature-Drift Monitor

**Example**

```python
from dataclasses import dataclass
import numpy as np
from scipy import stats
from prometheus_client import Gauge

PSI_GAUGE = Gauge("ml_feature_psi", "PSI versus reference window", ["model", "feature"])
KS_P_GAUGE = Gauge("ml_feature_ks_pvalue", "KS p-value versus reference window", ["model", "feature"])

@dataclass
class FeatureReference:
    name: str
    edges: np.ndarray    # quantile bin edges from reference data
    probs: np.ndarray    # reference bin probabilities
    sample: np.ndarray   # retained subsample for KS

def build_reference(name, values, bins=10, sample_size=5000, seed=0):
    rng = np.random.default_rng(seed)
    values = np.asarray(values, dtype=float)
    values = values[np.isfinite(values)]
    edges = np.unique(np.quantile(values, np.linspace(0, 1, bins + 1)))
    if len(edges) < 2:                      # constant feature
        edges = np.array([-np.inf, np.inf])
    else:
        edges[0], edges[-1] = -np.inf, np.inf
    counts, _ = np.histogram(values, bins=edges)
    return FeatureReference(
        name, edges, counts / counts.sum(),
        rng.choice(values, size=min(sample_size, len(values)), replace=False),
    )

def psi_score(ref: FeatureReference, current, eps=1e-4):
    counts, _ = np.histogram(current, bins=ref.edges)
    q = np.clip(counts / max(counts.sum(), 1), eps, None)
    p = np.clip(ref.probs, eps, None)
    return float(np.sum((q - p) * np.log(q / p)))

def evaluate_window(model, refs, window, alpha=0.01, psi_min=0.1, min_samples=200):
    """Flag a feature only if it is statistically significant (Bonferroni-corrected)
    AND the effect size (PSI) exceeds a minimum."""
    m = len(refs)
    report = {}
    for name, ref in refs.items():
        cur = np.asarray(window[name], dtype=float)
        cur = cur[np.isfinite(cur)]
        if len(cur) < min_samples:
            report[name] = {"status": "insufficient_data"}
            continue
        ks = stats.ks_2samp(ref.sample, cur)
        psi = psi_score(ref, cur)
        PSI_GAUGE.labels(model, name).set(psi)
        KS_P_GAUGE.labels(model, name).set(ks.pvalue)
        report[name] = {
            "psi": round(psi, 4), "ks_stat": round(float(ks.statistic), 4),
            "ks_p": float(ks.pvalue),
            "drift": bool(ks.pvalue < alpha / m and psi >= psi_min),
        }
    return report

# Demonstration: 'rms' shifts by +0.5 sigma, 'kurtosis' is unchanged
rng = np.random.default_rng(7)
train = {"rms": rng.normal(0, 1, 20000), "kurtosis": rng.normal(0, 1, 20000)}
refs = {k: build_reference(k, v) for k, v in train.items()}
window = {"rms": rng.normal(0.5, 1, 2000), "kurtosis": rng.normal(0, 1, 2000)}

for feat, r in evaluate_window("bearing-clf", refs, window).items():
    print(feat, r)
```

**Output** (illustrative; values vary with seed)

```text
rms {'psi': 0.22, 'ks_stat': 0.2, 'ks_p': 1e-35, 'drift': True}
kurtosis {'psi': 0.006, 'ks_stat': 0.02, 'ks_p': 0.5, 'drift': False}
```

For a pure mean shift of $\delta\sigma$ in a Gaussian feature, the KS statistic is $2\Phi(\delta/2) - 1 \approx 0.197$ for $\delta = 0.5$, matching the output. PSI is roughly $\delta^2 \approx 0.25$ before binning loss.

#### Window Design and Thresholds

| Decision | Guidance |
| --- | --- |
| **Reference window** | Training data, or a validated stable period after commissioning. Refresh deliberately, not automatically. Otherwise slow drift is "normalized away" |
| **Detection window** | Long enough for statistical power (hundreds to thousands of feature windows), short enough for timely detection. Often hours to days in CPS |
| **Stratification** | Compare within operating modes, shifts, and product types |
| **Per-asset vs fleet** | Per-asset baselines catch asset-specific changes. Fleet-level baselines catch systematic changes. Use both |
| **Thresholds** | Calibrate on historical data containing known events. Report alert precision and detection delay |
| **Persistence** | Require the condition to hold for several consecutive windows to filter transients |

#### Response Playbook

```mermaid
flowchart TD
    A[Drift alarm raised] --> B{Data pipeline or sensor fault?}
    B -- Yes --> C[Fix pipeline / recalibrate / repair sensor, then re-baseline]
    B -- No --> D{Estimated or labeled performance impact?}
    D -- No impact --> E[Log, widen monitoring, update reference if shift is permanent]
    D -- Impact --> F{Type of change}
    F -- Calibration or threshold shift --> G[Recalibrate scores or thresholds]
    F -- New regime / covariate shift --> H[Retrain with recent and regime-balanced data]
    F -- Concept drift --> I[Retrain, revisit features, collect labels]
    G --> J[Shadow and canary validation]
    H --> J
    I --> J
    J --> K{Gates passed?}
    K -- Yes --> L[Promote and update reference baseline]
    K -- No --> M[Keep champion, escalate to engineers, use fallback if needed]
```

**Remediation options**

- **Recalibration**: refit probability calibration or per-asset normalization. This is cheap and low-risk, and often suffices for sensor offset or gain changes.
- **Retraining**: use a sliding window, recency weighting, or regime-balanced sampling. Avoid training only on the latest data if recurring regimes exist (catastrophic forgetting).
- **Online or incremental learning**: update continuously. Powerful but harder to validate, so it needs strict guardrails in safety-relevant settings.
- **Model libraries per regime**: keep multiple models keyed by operating mode and select at runtime, useful for recurring drift.
- **Fallback or rollback**: revert to the previous model or rule-based logic while investigating.
- **Feature or sensor changes**: add features robust to the shift (ratios, normalized spectra), or fix the upstream cause.

**Retraining triggers compared**

| Trigger | Pros | Cons |
| --- | --- | --- |
| Scheduled (e.g., monthly) | Predictable and simple | Wasteful or too slow |
| Performance-based (labels) | Direct evidence of need | Delayed by label latency |
| Drift-based | Fast, label-free | False alarms, drift is not always harmful |
| Event-based (maintenance, retrofit, firmware) | Targets known disruptions | Requires integration with plant systems |

In practice, combine event-based and drift-based triggers with periodic scheduled evaluation. For safety-relevant models, keep a human approval step before production promotion.

### Case Study: Vibration-Based Bearing Fault Classifier

**Setup**

- Accelerometers on 200 motors across 3 plants, sampled at 10 kHz and processed on an edge gateway.
- Window-level features: RMS, kurtosis, crest factor, spectral band energies, and envelope-spectrum fault-frequency amplitudes.
- A gradient-boosted classifier exported to ONNX runs on gateways. Telemetry carries feature histograms, prediction distributions, and rejection and fallback counts.
- Reference baseline: the first four weeks after commissioning, per asset class and operating mode.

**Observed events and responses**

| Event | Signals Observed | Diagnosis | Action |
| --- | --- | --- | --- |
| Accelerometer replaced on one motor | Step change in RMS and band energies on one asset, other assets unchanged, work order at the same timestamp | Sensor gain or mounting change | Re-baseline per-asset normalization. No fleet retrain |
| New product line increases load on Line 2 | Input shift across the line, prediction distribution stable, label-free performance estimate stable | Benign covariate shift | Add the regime to the reference set and keep monitoring |
| Gateway firmware changes the anti-aliasing filter | Fleet-wide shift in high-frequency band energy at the update timestamp, fallback rate rising | Processing change causing training-serving skew | Roll back firmware or retrain with new preprocessing. Add a pipeline-version check to CI |
| Supplier switches bearing grade | Gradual shift in "healthy" baseline, rising false alarm rate in confirmed-healthy inspections | Concept drift | Collect labels, retrain on mixed data, canary on one line |
| Summer heat wave | Temperature-correlated shift in some features that reverts in autumn | Recurring seasonality | Add temperature as a covariate or maintain seasonal baselines |

**Key Points from the case**

- Most drift alarms were *not* model failures. They were upstream changes (sensors, firmware, process) that the monitoring layers helped triage.
- Linking drift events to maintenance records and deployment timestamps was decisive for fast diagnosis.
- Per-asset baselines caught issues that fleet-level averages hid.

### Closed-Loop Monitoring Architecture

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 880 390" width="100%" role="img" aria-labelledby="ttl">
<title id="ttl">Closed-Loop Drift Monitoring and Redeployment (svg_diagram)</title>
<rect x="0" y="0" width="880" height="390" fill="#fafafa" />
<text x="440" y="22" text-anchor="middle" font-family="sans-serif" font-size="15" font-weight="bold" fill="#111111">Closed-Loop Drift Monitoring and Redeployment (svg_diagram)</text>
<rect x="20" y="60" width="150" height="60" rx="8" fill="#e3f2fd" stroke="#1565c0" />
<text x="95" y="86" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#111111">Sensors / PLCs</text>
<text x="95" y="104" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#333333">raw signals</text>
<rect x="220" y="60" width="170" height="60" rx="8" fill="#e3f2fd" stroke="#1565c0" />
<text x="305" y="86" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#111111">Edge Gateway</text>
<text x="305" y="104" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#333333">validation + features</text>
<rect x="440" y="60" width="170" height="60" rx="8" fill="#e8f5e9" stroke="#2e7d32" />
<text x="525" y="86" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#111111">Inference Service</text>
<text x="525" y="104" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#333333">model + guards</text>
<rect x="660" y="60" width="200" height="60" rx="8" fill="#e8f5e9" stroke="#2e7d32" />
<text x="760" y="86" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#111111">Actuation / HMI</text>
<text x="760" y="104" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#333333">alarms, maintenance</text>
<rect x="220" y="180" width="170" height="60" rx="8" fill="#fff8e1" stroke="#f9a825" />
<text x="305" y="206" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#111111">Telemetry Bus</text>
<text x="305" y="224" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#333333">MQTT / Kafka</text>
<rect x="440" y="180" width="170" height="60" rx="8" fill="#fff8e1" stroke="#f9a825" />
<text x="525" y="206" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#111111">Drift Monitor</text>
<text x="525" y="224" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#333333">PSI, KS, ADWIN</text>
<rect x="660" y="180" width="200" height="60" rx="8" fill="#fce4ec" stroke="#c2185b" />
<text x="760" y="206" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#111111">Alert and Triage</text>
<text x="760" y="224" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#333333">OT + ML engineers</text>
<rect x="660" y="290" width="200" height="60" rx="8" fill="#f3e5f5" stroke="#6a1b9a" />
<text x="760" y="316" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#111111">Retraining Pipeline</text>
<text x="760" y="334" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#333333">data, train, evaluate</text>
<rect x="440" y="290" width="170" height="60" rx="8" fill="#f3e5f5" stroke="#6a1b9a" />
<text x="525" y="316" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#111111">Model Registry</text>
<text x="525" y="334" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#333333">versioned, signed</text>
<rect x="220" y="290" width="170" height="60" rx="8" fill="#f3e5f5" stroke="#6a1b9a" />
<text x="305" y="316" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#111111">Shadow / Canary Gate</text>
<text x="305" y="334" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#333333">staged promotion</text>
<line x1="170" y1="90" x2="220" y2="90" stroke="#555555" stroke-width="2" marker-end="url(#arr)" />
<line x1="390" y1="90" x2="440" y2="90" stroke="#555555" stroke-width="2" marker-end="url(#arr)" />
<line x1="610" y1="90" x2="660" y2="90" stroke="#555555" stroke-width="2" marker-end="url(#arr)" />
<line x1="305" y1="120" x2="305" y2="180" stroke="#555555" stroke-width="2" marker-end="url(#arr)" />
<path d="M525 120 L525 150 L345 150 L345 180" fill="none" stroke="#555555" stroke-width="2" marker-end="url(#arr)" />
<line x1="390" y1="210" x2="440" y2="210" stroke="#555555" stroke-width="2" marker-end="url(#arr)" />
<line x1="610" y1="210" x2="660" y2="210" stroke="#555555" stroke-width="2" marker-end="url(#arr)" />
<line x1="760" y1="240" x2="760" y2="290" stroke="#555555" stroke-width="2" marker-end="url(#arr)" />
<line x1="660" y1="320" x2="610" y2="320" stroke="#555555" stroke-width="2" marker-end="url(#arr)" />
<line x1="440" y1="320" x2="390" y2="320" stroke="#555555" stroke-width="2" marker-end="url(#arr)" />
<path d="M220 320 L195 320 L195 42 L525 42 L525 60" fill="none" stroke="#555555" stroke-width="2" stroke-dasharray="6,4" marker-end="url(#arr)" />

<text x="440" y="376" text-anchor="middle" font-family="sans-serif" font-size="11" fill="`#333333`">Solid arrows: data and control flow. Dashed arrow: validated model redeployed to serving.</text>

</svg>

### Governance, Security, and Compliance

#### Lineage and Auditability

- Record for every deployed model: code commit, data snapshot, feature-set version, hyperparameters, evaluation reports, approver, and deployment timestamp.
- Keep immutable logs linking each decision to the model version that produced it.
- Maintain **model cards** and **data sheets** describing intended use, operating envelope, known limitations, and monitoring plan.

#### Security

- Sign model artifacts and verify them on-device. Control who can promote models to production.
- Segment networks following industrial security practice (IEC 62443 zones and conduits, ISA-95 and Purdue-style levels). Prefer outbound-only, pull-based telemetry and updates, and DMZ or data-diode patterns for egress.
- Treat sensor streams as an attack surface. Data poisoning or spoofing can masquerade as drift, and drift monitors can serve as an anomaly signal for security teams.
- Protect inference APIs with authentication, rate limits, and input validation.

#### Regulatory and Standards Context

Relevant frameworks include IEC 62443 (industrial cybersecurity), ISO/IEC 42001 (AI management systems), the NIST AI Risk Management Framework, and, in the EU, the AI Act and the Machinery Regulation (EU) 2023/1230 for AI in safety-related machinery components. [Unverified] Applicability dates and obligations for specific CPS use cases are still evolving, so consult current legal and standards guidance before relying on any summary.

### Common Pitfalls

1. **Monitoring only infrastructure**: a perfectly healthy service can emit confidently wrong predictions.
2. **Alerting on every statistically significant shift**: large windows make trivial shifts "significant". Require effect-size thresholds.
3. **Auto-updating the reference window**: this hides slow drift. Update baselines deliberately.
4. **Ignoring operating modes**: mixing start-up, idle, and production data generates false alarms.
5. **Assuming drift implies degradation**: validate impact before retraining. Unnecessary model churn adds risk.
6. **Retraining on contaminated data**: if a sensor fault caused the drift, retraining encodes the fault.
7. **Training-serving skew from preprocessing changes**: version and test the feature pipeline together with the model.
8. **Ignoring label feedback loops**: interventions censor failures and bias metrics.
9. **No rollback path**: edge fleets without a tested rollback turn a bad release into an incident.
10. **Calibration not rechecked**: confidence thresholds drift out of validity silently.
11. **Drift monitor itself unmonitored**: detectors need their own health checks, such as data freshness, baseline age, and alarm rates.
12. **Treating ML like standard software releases**: model quality depends on data, so passing unit tests is not sufficient evidence of correct behavior.

### Tooling Landscape

| Function | Examples |
| --- | --- |
| Experiment tracking and registry | MLflow, Weights & Biases, Neptune |
| Orchestration | Kubeflow Pipelines, Argo Workflows, Airflow, Dagster, Prefect |
| Data validation and versioning | Great Expectations, Pandera, TFDV, DVC, lakeFS |
| Feature stores | Feast |
| Serving | NVIDIA Triton, KServe, BentoML, Seldon Core, ONNX Runtime, TensorFlow Serving |
| Edge orchestration and OTA | K3s, KubeEdge, AWS IoT Greengrass, Azure IoT Edge, Mender, RAUC, Eclipse hawkBit |
| Observability | Prometheus, Grafana, OpenTelemetry |
| Drift and model monitoring | Evidently, NannyML, Alibi Detect, Deepchecks, whylogs, river |

Project maintenance status, licensing, and APIs change frequently (Evidently's API, for instance, has changed across major versions). Verify current documentation before adopting a tool.

### Key Points

- CPS models operate in closed loops with physical processes. Monitoring must extend from service health through data quality and model behavior to **physical outcomes**.
- Package models in portable formats (e.g., ONNX), validate numerical parity and latency on target hardware, and sign artifacts.
- Release progressively (shadow, canary, staged fleet rollout) with predefined rollback criteria. Wrap learned components in runtime guards and verified fallback logic.
- Distinguish **covariate shift**, **prior shift**, and **concept drift**. Input drift does not always imply performance loss, while concept drift always does.
- Use effect-size-aware univariate tests (PSI, KS, Wasserstein), multivariate methods (domain classifiers, MMD), and streaming detectors (CUSUM, Page–Hinkley, ADWIN) in combination. Correct for multiple testing and autocorrelation.
- Triage drift alarms before retraining. Many are sensor, firmware, or pipeline changes rather than process changes.
- Treat labels as delayed and biased. Complement them with label-free estimates and event-linked context such as maintenance logs and deployment timestamps.
- Retraining should be gated, validated, and traceable, with human approval for safety-relevant systems.

### Conclusion

In Industry 4.0 and CPS, MLOps is not just a deployment convenience. It is part of the safety and reliability argument for any learned component. A mature practice combines reproducible build pipelines, progressive and reversible releases, layered monitoring, statistically sound drift detection, and an operational playbook that links alarms to diagnosis and action. Because physical systems keep changing, the goal is not to prevent drift but to detect it early, understand its cause, and respond in a controlled, auditable way.

### Related Topics

- Feature stores and consistent online/offline feature computation for time-series data
- Label-free performance estimation (CBPE, DLE) and calibration monitoring
- Online and continual learning with safety guardrails
- Federated learning and fleet learning for multi-site CPS
- Digital twins for simulation-based validation and synthetic drift testing
- Runtime verification and safety monitors for learned controllers (Simplex architectures)
- TinyML deployment: quantization, memory planning, and MCU toolchains
- Hardware-in-the-loop testing for ML components
- Causal inference for feedback loops and selective labels in maintenance
- Uncertainty quantification and OOD detection (conformal prediction, deep ensembles)
- Industrial data pipelines: OPC UA, MQTT Sparkplug B, and time-series databases
- AI governance, model risk management, and regulatory compliance for industrial AI
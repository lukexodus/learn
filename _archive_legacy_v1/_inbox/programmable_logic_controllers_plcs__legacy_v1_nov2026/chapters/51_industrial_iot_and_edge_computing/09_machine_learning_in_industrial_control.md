## Machine Learning in Industrial Control


### Overview

**Machine learning (ML)** is a family of methods that learn a mapping from data to a prediction, classification, or decision, instead of relying only on hand-derived equations or fixed rules. In industrial control, ML is used to estimate unmeasured quantities, detect abnormal behavior, predict failures, inspect product quality, and tune or optimize setpoints.

A **Programmable Logic Controller (PLC)** is a deterministic industrial controller that executes control logic in a fixed cyclic task and has authority over outputs. An **edge node** is a nearby industrial PC, gateway, or container host that runs heavier software than a PLC can. **Industrial IoT (IIoT)** connects these layers to enterprise and cloud systems.

The central design question is not "which algorithm?" but "where does the model run, what is it allowed to do, and what happens when it is wrong?" Classical control is built on analyzable behavior (stability margins, bounded response). Most ML models are statistical and can fail silently on inputs unlike their training data. ML in control therefore needs **architectural containment**: validated inputs, bounded outputs, fallbacks, and monitoring.

**Key Points**

- ML belongs first in **observation and advice** (soft sensors, anomaly scores, recommendations) and only later, with strong guarding, in **supervisory setpoint adjustment**. Direct replacement of a PLC's base regulatory control by a black-box model is rare and carries the highest risk.
- ML must never be the sole implementation of a safety function. Safety logic stays in certified, deterministic, verifiable logic.
- Data quality (time alignment, operating-state context, honest labels) decides project success more than model choice.
- Models must be validated with **time-ordered splits**, not random shuffles, because industrial data is autocorrelated and shuffling leaks the future into training.
- Small, fixed-cost models (linear models, small neural networks, decision trees) can run inside a PLC. Heavier models (CNNs, large ensembles, sequence models) belong on an edge node with a guarded advisory interface.
- A deployed model is a living asset: it needs versioning, drift monitoring, shadow testing, rollback, and a retraining process.

### Foundations Refresher

| Term | Meaning |
| --- | --- |
| Supervised learning | Learning from labeled examples $(x_i, y_i)$ to predict $y$ from $x$ (regression for continuous $y$, classification for categories) |
| Unsupervised learning | Finding structure without labels (clustering, dimensionality reduction, density estimation) |
| Semi-supervised or one-class learning | Training on mostly healthy or "normal" data only, then flagging deviations |
| Reinforcement learning (RL) | An agent learns a policy by interacting with an environment and maximizing cumulative reward |
| Feature | A numeric input derived from raw signals (mean, RMS, slope, spectral band energy, state flag) |
| Inference | Running a trained model on new data to produce an output |
| Training | Fitting model parameters to data, typically offline and not on the PLC |
| Drift | A change over time in input distribution or in the input-output relationship, which degrades accuracy |
| Soft sensor (virtual sensor) | A model that estimates a hard-to-measure variable from easy-to-measure ones |
| Operational Design Domain (ODD) | The range of conditions over which the model was validated |

### Where ML Fits in the Automation Hierarchy

Automation systems are often described in layers (the ISA-95 / Purdue reference model): field devices at the bottom, controllers above them, supervisory and manufacturing operations systems above that, and enterprise systems at the top. ML functions map onto these layers according to their latency, determinism, and compute needs.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 420" width="900" height="420" role="img" aria-labelledby="mlarch-title">
<title id="mlarch-title">Placement of ML Functions Across Automation Layers (svg_diagram)</title>
<rect x="0" y="0" width="900" height="420" fill="#ffffff" stroke="#999999" />
<text x="450" y="26" text-anchor="middle" font-family="sans-serif" font-size="16" font-weight="bold" fill="#111111">Placement of ML Functions Across Automation Layers (svg_diagram)</text>
<rect x="40" y="50" width="700" height="75" rx="6" fill="#f3e8fa" stroke="#7b3fa0" />
<text x="55" y="72" font-family="sans-serif" font-size="13" font-weight="bold" fill="#111111">Enterprise / Cloud</text>
<text x="55" y="92" font-family="sans-serif" font-size="12" fill="#111111">Large-scale training, fleet-wide models, model registry, batch scoring</text>
<text x="55" y="110" font-family="sans-serif" font-size="12" fill="#111111">Latency tolerance: minutes to days</text>
<rect x="40" y="140" width="700" height="85" rx="6" fill="#fff4e0" stroke="#e08a00" />
<text x="55" y="162" font-family="sans-serif" font-size="13" font-weight="bold" fill="#111111">Edge Node (IPC / Gateway / Container Host)</text>
<text x="55" y="182" font-family="sans-serif" font-size="12" fill="#111111">Inference for CNNs, ensembles, sequence models; feature pipelines; drift monitors; local retraining</text>
<text x="55" y="200" font-family="sans-serif" font-size="12" fill="#111111">Advisory outputs via OPC UA / MQTT. Latency tolerance: 100 ms to seconds</text>
<rect x="40" y="240" width="700" height="85" rx="6" fill="#e9f6e9" stroke="#2e7d32" />
<text x="55" y="262" font-family="sans-serif" font-size="13" font-weight="bold" fill="#111111">PLC (Deterministic Control Layer)</text>
<text x="55" y="282" font-family="sans-serif" font-size="12" fill="#111111">Base control (PID, sequencing, interlocks), input validation, small-model inference,</text>
<text x="55" y="300" font-family="sans-serif" font-size="12" fill="#111111">advisory guard (clamp, rate limit, watchdog, fallback). Latency: cycle time (ms)</text>
<rect x="40" y="340" width="700" height="60" rx="6" fill="#e6f0fa" stroke="#1f5fa8" />
<text x="55" y="362" font-family="sans-serif" font-size="13" font-weight="bold" fill="#111111">Field Level (Sensors, Drives, Actuators, Cameras)</text>
<text x="55" y="382" font-family="sans-serif" font-size="12" fill="#111111">Smart sensors with embedded TinyML, vision sensors, drive-resident analytics</text>
<line x1="780" y1="395" x2="780" y2="60" stroke="#333333" stroke-width="2" marker-end="url(#mlarr)" />
<text x="800" y="230" font-family="sans-serif" font-size="12" fill="#111111" transform="rotate(90 800 230)">Data, features, events</text>
<line x1="840" y1="60" x2="840" y2="395" stroke="#333333" stroke-width="2" marker-end="url(#mlarr)" />
<text x="860" y="230" font-family="sans-serif" font-size="12" fill="#111111" transform="rotate(90 860 230)">Models, advisories, setpoints</text>
</svg>

### Use Case Taxonomy

| Use case | Typical ML approach | Typical placement | Control authority |
| --- | --- | --- | --- |
| Soft sensor (quality, moisture, viscosity, emissions) | Regression: linear, PLS, tree ensembles, small neural networks | PLC (small) or edge | Read-only or advisory |
| Predictive maintenance and anomaly detection | One-class models, autoencoders, isolation forest, PCA | Edge, with features from the PLC | Alert only |
| Remaining useful life (RUL) estimation | Degradation regression, survival models, sequence models | Edge or cloud | Planning only |
| Visual quality inspection | CNN classification or detection | Edge with accelerator, PLC handshake | Accept/reject signal (non-safety) |
| Process optimization (setpoint recommendation) | Surrogate model with optimization, Bayesian optimization | Edge | Guarded supervisory setpoint |
| Model predictive control with learned models | Neural or hybrid models inside an optimizer | Edge or specialized controller | Guarded supervisory or cascade |
| PID auto-tuning and gain scheduling | Regression, optimization, RL | Edge or PLC | Bounded parameter changes |
| Energy optimization and load forecasting | Time-series forecasting | Edge or cloud | Advisory or scheduling |
| Robot and motion adaptation (grasp, path, vibration suppression) | RL, learned compensation | Robot controller or edge | Bounded compensation |
| Production scheduling and dispatch | Optimization plus predictive models | Cloud or MES layer | Planning |
| Fault classification and alarm rationalization | Supervised classifiers, clustering | Edge | Operator decision support |

### Integration Patterns and Control Authority

The more authority a model has over the process, the stricter the validation and containment it needs.

| Level | Description | Failure consequence | Typical safeguards |
| --- | --- | --- | --- |
| 0. Observe | Model output is displayed or logged only | Low (wrong information) | Quality metrics, operator feedback |
| 1. Advise | Operator sees a recommendation and acts manually | Low to moderate | Explanations, confidence, operator training |
| 2. Guarded supervisory | Model proposes a setpoint or parameter, the PLC clamps and applies it after validation | Moderate, bounded | Range clamps, rate limits, heartbeat watchdog, fallback to baseline, operator enable |
| 3. In-loop actuation | Model output directly drives actuators or replaces the regulator | High | Formal validation, restricted ODD, redundant independent monitors, extensive simulation [Inference: rarely justified for non-research applications] |
| 4. Safety function | Model contributes to a protective or safety function | Potentially severe | Not recommended. Use certified deterministic safety logic |

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 320" width="900" height="320" role="img" aria-labelledby="loop-title">
<title id="loop-title">Guarded Supervisory ML Loop (svg_diagram)</title>
<rect x="0" y="0" width="900" height="320" fill="#ffffff" stroke="#999999" />
<text x="450" y="26" text-anchor="middle" font-family="sans-serif" font-size="16" font-weight="bold" fill="#111111">Guarded Supervisory ML Loop (svg_diagram)</text>
<rect x="30" y="60" width="200" height="100" rx="6" fill="#fff4e0" stroke="#e08a00" />
<text x="130" y="85" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#111111">Edge ML Service</text>
<text x="130" y="108" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">Feature calc, inference</text>
<text x="130" y="126" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">Advisory SP + heartbeat</text>
<text x="130" y="144" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">Confidence / validity flag</text>
<rect x="290" y="60" width="200" height="100" rx="6" fill="#e9f6e9" stroke="#2e7d32" />
<text x="390" y="85" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#111111">PLC Advisory Guard</text>
<text x="390" y="108" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">Clamp, rate limit</text>
<text x="390" y="126" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">Watchdog, fallback</text>
<text x="390" y="144" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">Operator enable</text>
<rect x="550" y="60" width="150" height="100" rx="6" fill="#e9f6e9" stroke="#2e7d32" />
<text x="625" y="85" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#111111">Base Controller</text>
<text x="625" y="108" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">PID / sequence</text>
<text x="625" y="126" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">Interlocks stay</text>
<text x="625" y="144" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">independent of ML</text>
<rect x="740" y="60" width="130" height="100" rx="6" fill="#e6f0fa" stroke="#1f5fa8" />
<text x="805" y="115" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#111111">Process</text>
<rect x="320" y="195" width="140" height="35" rx="6" fill="#f4f4f4" stroke="#777777" />
<text x="390" y="217" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">Baseline SP (recipe)</text>
<line x1="230" y1="110" x2="290" y2="110" stroke="#333333" stroke-width="2" marker-end="url(#looparr)" />
<line x1="490" y1="110" x2="550" y2="110" stroke="#333333" stroke-width="2" marker-end="url(#looparr)" />
<line x1="700" y1="110" x2="740" y2="110" stroke="#333333" stroke-width="2" marker-end="url(#looparr)" />
<line x1="390" y1="195" x2="390" y2="160" stroke="#333333" stroke-width="2" marker-end="url(#looparr)" />
<polyline points="805,160 805,270 130,270 130,160" fill="none" stroke="#333333" stroke-width="2" marker-end="url(#looparr)" />
<line x1="625" y1="270" x2="625" y2="160" stroke="#333333" stroke-width="2" marker-end="url(#looparr)" />
<text x="260" y="102" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">advisory</text>
<text x="520" y="102" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">valid SP</text>
<text x="720" y="102" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">MV</text>
<text x="470" y="290" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">Process variables and operating state (feedback)</text>
</svg>

### Data Pipeline

#### Acquisition and Time Alignment

- **Timestamp at the source.** Use the acquisition time of the I/O module or sensor (for example, a distributed clock), not the time the PLC task read the value. Scan jitter otherwise corrupts lag relationships, which matter for process models.
- **Synchronize clocks** across the PLC, edge node, and historian using NTP or PTP.
- **Handle different sample rates** by resampling to a common grid, with explicit rules for upsampling (hold or interpolate) and downsampling (mean, min, max, last).
- **Capture context tags** alongside signals: operating mode, recipe or product ID, speed setpoint, and equipment configuration. Most "model failures" are really unlabeled operating-state changes.
- **Record data quality** (good, uncertain, bad) and keep sensor-fault flags so that broken sensors are not learned as process behavior.

#### Cleaning and Preparation

| Issue | Typical remedy |
| --- | --- |
| Missing samples or communication gaps | Mark as missing, interpolate only across short gaps, exclude long gaps from training |
| Frozen (stuck) sensor values | Detect zero variance over a window and exclude |
| Outliers from spikes | Median or Hampel filters, physically motivated limits |
| Non-steady-state periods (startup, shutdown, changeover) | Gate by state flag, or train separate models per state |
| Calibration shifts | Track calibration events as context, retrain or recalibrate |
| Different units or scaling between sites | Normalize to engineering units with explicit metadata |

#### Windowing and Feature Engineering

For a signal $x_t$, a sliding window of length $W$ ending at time $t$ yields features such as:

$$\bar{x}_t = \frac{1}{W}\sum_{k=0}^{W-1} x_{t-k}, \qquad s_t = \sqrt{\frac{1}{W-1}\sum_{k=0}^{W-1}(x_{t-k}-\bar{x}_t)^2}$$

Other common features are slope (rate of change), min and max, RMS, percentile values, crest factor, spectral band energies, counts of threshold crossings, and time since the last state change. Lagged inputs $x_{t-\ell}$ capture process dead time, which is essential when a quality variable responds to an input several minutes earlier.

Domain-derived features often outperform raw inputs. Examples are energy per unit output, temperature difference across a heat exchanger, pressure drop over a filter, and motor torque estimate divided by speed.

#### Labeling

Labels in industry are scarce, delayed, or noisy:

- **Lab samples** arrive hours after the process measurement, so align each sample to the process conditions at the time the sample was taken, not the time the result was entered.
- **Failure labels** need maintenance records with reliable dates and failure modes. Define a prediction horizon (for example, "failure within 14 days") and label windows accordingly.
- **Weak labels** (rules, operator annotations) are cheaper but biased. Validate a subset manually.
- **Censoring:** units still running when data collection ends have unknown failure times. Survival-analysis methods handle this explicitly.

#### Splitting Data Correctly

Use **forward-chaining (time-ordered) splits**: train on earlier data, validate on later data. Random shuffling puts adjacent, nearly identical samples into both training and test sets, which produces over-optimistic accuracy. When several machines or batches exist, also hold out entire machines or batches to test generalization.

### Model Families

| Family | Strengths | Limitations | Typical industrial use |
| --- | --- | --- | --- |
| Linear and regularized regression (Ridge, Lasso) | Interpretable, tiny, easy to run in a PLC | Limited nonlinearity | Soft sensors, baselines |
| Partial least squares (PLS) | Handles correlated inputs | Linear | Chemometrics, soft sensors |
| Decision trees, random forests, gradient boosting | Strong on tabular data, tolerant of scaling | Larger models, harder to port to a PLC | Soft sensors, fault classification [Inference: often competitive with or better than deep networks on tabular process data] |
| Support vector machines | Good with small data | Scales poorly, kernel tuning | Classification of small datasets |
| k-nearest neighbors | Simple | Memory and latency grow with data | Pattern matching on small datasets |
| Feed-forward neural networks (MLP) | Flexible, small versions fit in a PLC | Needs scaling, can extrapolate poorly | Soft sensors, surrogates |
| Convolutional neural networks (CNN) | Image and spectrogram processing | Needs accelerator for larger images | Visual inspection, vibration spectrograms |
| Recurrent and sequence models (LSTM, GRU, temporal CNN, transformers) | Temporal dependencies | Heavier, more data hungry | Forecasting, RUL |
| Autoencoders | Learn healthy behavior, flag deviation | Threshold selection, retraining on drift | Anomaly detection |
| Isolation forest, one-class SVM | Healthy-only training | Detects "different", not "what" | Anomaly detection |
| Reinforcement learning | Learns policies for sequential decisions | Sample inefficient, needs a simulator, safety challenges | Research and constrained optimization |

#### Core Mathematics

**Regression loss (mean squared error)** for $N$ samples and predictions $\hat{y}_i = f_\theta(x_i)$:

$$\mathcal{L}(\theta) = \frac{1}{N}\sum_{i=1}^{N}\left(y_i - f_\theta(x_i)\right)^2 + \lambda\lVert\theta\rVert_2^2$$

The second term is L2 regularization, which discourages large weights and reduces overfitting.

**Multilayer perceptron (one hidden layer):**

$$h = \phi(W_1 z + b_1), \qquad \hat{y} = W_2 h + b_2$$

where $z$ is the standardized input vector and $\phi$ is an activation such as ReLU, $\phi(a)=\max(0,a)$. Standardization is $z_i = (x_i-\mu_i)/\sigma_i$ using the **training-set** mean and standard deviation.

**Inference cost.** For a fully connected network with layer widths $n_0, n_1, \dots, n_L$, the multiply-accumulate count is:

$$\text{MAC} = \sum_{l=1}^{L} n_{l-1}\, n_l$$

A 4-8-1 network needs $4\cdot 8 + 8\cdot 1 = 40$ multiply-accumulates, which is trivially small for a PLC. Memory and execution time scale with this count, so it is a first-order feasibility estimate.

**Mahalanobis distance** (multivariate distance from the healthy centroid with mean $\mu$ and covariance $\Sigma$):

$$D_M(x) = \sqrt{(x-\mu)^\top \Sigma^{-1}(x-\mu)}$$

**Autoencoder anomaly score** (reconstruction error), with a threshold chosen from healthy validation data:

$$e(x) = \lVert x - \hat{x}\rVert_2^2, \qquad \text{alarm if } e(x) > \tau$$

**Isolation forest score** with $n$ training samples, where $E[h(x)]$ is the average path length to isolate $x$:

$$s(x,n) = 2^{-E[h(x)]/c(n)}, \qquad c(n) = 2H(n-1) - \frac{2(n-1)}{n}$$

with $H(i)$ the harmonic number. Scores near 1 indicate anomalies, and scores well below 0.5 indicate normal points.

**Quantization** (used to shrink models and speed up integer hardware), with scale $s$ and zero point $z$:

$$q = \operatorname{clip}\left(\operatorname{round}\left(\frac{x}{s}\right) + z,\; q_{min},\; q_{max}\right), \qquad \hat{x} = s\,(q - z)$$

INT8 quantization reduces size by roughly four times relative to 32-bit floats, at some accuracy cost that must be re-validated [Inference: the accuracy impact varies by model and calibration data].

### Evaluating Models

#### Regression Metrics

$$\text{MAE} = \frac{1}{N}\sum_i |y_i-\hat{y}_i|, \quad \text{RMSE} = \sqrt{\frac{1}{N}\sum_i (y_i-\hat{y}_i)^2}, \quad R^2 = 1-\frac{\sum_i (y_i-\hat{y}_i)^2}{\sum_i (y_i-\bar{y})^2}$$

Judge a soft sensor against the **measurement uncertainty of the reference method** (lab or analyzer). An error smaller than the reference uncertainty cannot be demonstrated.

#### Classification and Anomaly Metrics

From true positives (TP), false positives (FP), false negatives (FN):

$$\text{Precision} = \frac{TP}{TP+FP}, \quad \text{Recall} = \frac{TP}{TP+FN}, \quad F_1 = \frac{2\,\text{Precision}\cdot\text{Recall}}{\text{Precision}+\text{Recall}}$$

Failures are rare, so accuracy is misleading. A model that always predicts "healthy" can be 99% accurate and useless. Use precision, recall, precision-recall curves, and **lead time** (how many hours or days before failure the alert fired).

#### Cost-Sensitive Thresholds

Select the decision threshold by minimizing expected cost rather than maximizing a generic score:

$$\mathbb{E}[\text{cost}] = C_{FN}\cdot N_{FN} + C_{FP}\cdot N_{FP}$$

where $C_{FN}$ (a missed failure, with unplanned downtime) is usually much larger than $C_{FP}$ (an unnecessary inspection). The best threshold depends on these plant-specific costs.

#### Calibration and Uncertainty

A prediction needs a measure of trust. Useful tools include prediction intervals (quantile regression, conformal prediction), ensemble disagreement, and calibrated probabilities. The PLC can use an "invalid" or "low confidence" flag to fall back to baseline control.

### Worked Example: Moisture Soft Sensor

A dryer's product moisture is measured only by an off-line lab test every few hours. Four process variables are available continuously: air temperature, belt speed, ambient humidity, and airflow. The goal is a soft sensor that estimates moisture every few seconds, deployed through two paths: an **ONNX model** for an edge node and **exported weights** for in-PLC inference.

**Example**

The script assumes `numpy`, `scikit-learn`, `skl2onnx`, and `onnxruntime` are installed. The data is synthetic, for illustration only.

```python
import json
import numpy as np
from sklearn.neural_network import MLPRegressor
from sklearn.preprocessing import StandardScaler
from sklearn.pipeline import Pipeline
from sklearn.metrics import mean_absolute_error
from skl2onnx import to_onnx
import onnxruntime as ort

rng = np.random.default_rng(42)
n = 6000
t = np.arange(n)

# Synthetic process data (engineering units)
temp  = 180 + 5 * np.sin(2 * np.pi * t / 600)  + rng.normal(0, 0.8, n)
belt  = 1.2 + 0.1 * np.sin(2 * np.pi * t / 900) + rng.normal(0, 0.01, n)
humid = 45 + 8 * np.sin(2 * np.pi * t / 1500)  + rng.normal(0, 1.0, n)
flow  = 300 + rng.normal(0, 5, n)
moisture = (12.0 - 0.035 * (temp - 180) - 2.5 * (belt - 1.2)
            + 0.04 * (humid - 45) + 0.002 * (flow - 300)
            + rng.normal(0, 0.05, n))

X = np.column_stack([temp, belt, humid, flow]).astype(np.float32)
y = moisture.astype(np.float32)

# Time-ordered split: train on the past, test on the future
split = int(0.8 * n)
X_tr, X_te = X[:split], X[split:]
y_tr, y_te = y[:split], y[split:]

# Target scaling (kept outside the pipeline, saved as metadata)
ym, ys = float(y_tr.mean()), float(y_tr.std())

pipe = Pipeline([
    ("scaler", StandardScaler()),
    ("mlp", MLPRegressor(hidden_layer_sizes=(8,), activation="relu",
                         alpha=1e-3, max_iter=2000, random_state=0)),
])
pipe.fit(X_tr, (y_tr - ym) / ys)

pred = pipe.predict(X_te) * ys + ym
print("Test MAE:", round(float(mean_absolute_error(y_te, pred)), 4))

# --- Path 1: ONNX for the edge node ---
onx = to_onnx(pipe, X_tr[:1], target_opset=15)
with open("moisture_mlp.onnx", "wb") as f:
    f.write(onx.SerializeToString())
with open("moisture_meta.json", "w") as f:
    json.dump({"version": 1, "y_mean": ym, "y_std": ys,
               "in_min": X_tr.min(axis=0).tolist(),
               "in_max": X_tr.max(axis=0).tolist()}, f)

sess = ort.InferenceSession("moisture_mlp.onnx",
                            providers=["CPUExecutionProvider"])
in_name = sess.get_inputs()[0].name
onnx_pred = sess.run(None, {in_name: X_te[:5]})[0].ravel() * ys + ym
print("ONNX vs sklearn max diff:",
      float(np.max(np.abs(onnx_pred - pred[:5]))))

# --- Path 2: constants for in-PLC inference (flat arrays, row-major) ---
def fmt(a):
    return "[" + ", ".join(f"{float(v):.6f}" for v in np.ravel(a)) + "]"

sc, mlp = pipe.named_steps["scaler"], pipe.named_steps["mlp"]
W1 = mlp.coefs_[0].T            # shape (8, 4): row j is hidden unit j
print("nVersion := 1,")
print("aMean  :=", fmt(sc.mean_) + ",")
print("aStd   :=", fmt(sc.scale_) + ",")
print("aInMin :=", fmt(X_tr.min(axis=0)) + ",")
print("aInMax :=", fmt(X_tr.max(axis=0)) + ",")
print("aW1    :=", fmt(W1) + ",")          # index = j*4 + i
print("aB1    :=", fmt(mlp.intercepts_[0]) + ",")
print("aW2    :=", fmt(mlp.coefs_[1]) + ",")
print("rB2    :=", f"{float(mlp.intercepts_[1][0]):.6f},")
print("rYMean :=", f"{ym:.6f},")
print("rYStd  :=", f"{ys:.6f}")
```

**Output**

Illustrative output (exact values depend on library versions and random seeds):

```text
Test MAE: 0.0512
ONNX vs sklearn max diff: 2.4e-06
nVersion := 1,
aMean  := [180.012345, 1.199876, 45.103210, 300.021100],
aStd   := [3.543210, 0.071200, 5.712300, 5.001200],
aInMin := [171.2, 1.01, 31.9, 283.0],
aInMax := [188.7, 1.39, 58.2, 317.4],
aW1    := [ ...32 values... ],
aB1    := [ ...8 values... ],
aW2    := [ ...8 values... ],
rB2    := 0.003210,
rYMean := 11.998700,
rYStd  := 0.241500
```

The synthetic noise standard deviation is 0.05, so an MAE near 0.04 to 0.05 is close to the noise floor. On real data, compare the MAE with the lab method's repeatability.

### Deployment Options

#### Placement Comparison

| Option | Latency | Determinism | Model size and complexity | Typical use |
| --- | --- | --- | --- | --- |
| In-PLC (Structured Text, function blocks) | Within the task cycle | High | Very small (linear, small MLP, small trees) | Soft sensors, simple scoring |
| In-PLC with vendor ML runtime (ONNX-based or proprietary) | Within or near the task cycle | Medium to high, depends on the runtime | Small to medium, depends on supported operators | Tabular models, small networks |
| PLC-adjacent edge (IPC, gateway, container) | 10 ms to seconds | Low to medium | Medium to large, with optional GPU/NPU | Vision, anomaly detection, optimization |
| Cloud | Seconds or more | Low | Unlimited | Training, fleet analytics, batch scoring |

Several vendors offer ML runtimes or modules that execute exported models inside or next to the controller, plus edge inference platforms and NPU-equipped modules. [Unverified: product names, supported model formats, operator coverage, and timing behavior differ across vendors and firmware releases, so confirm against current vendor documentation and measure on the target hardware.]

```mermaid
flowchart TD
    A["New ML function"] --> B{"Safety or protective function?"}
    B -- Yes --> C["Keep in certified safety logic. ML advisory only, never in the safety path"]
    B -- No --> D{"Hard real-time needed? Loop period of a few ms"}
    D -- Yes --> E{"Model small with fixed cost?"}
    E -- Yes --> F["In-PLC inference with validation and guard"]
    E -- No --> G["Distill or quantize the model, or redesign as a non-real-time advisory"]
    D -- No --> H{"Needs GPU, NPU, or heavy libraries?"}
    H -- Yes --> I["Edge inference, guarded advisory via OPC UA"]
    H -- No --> J{"Latency tolerant and data sharing allowed?"}
    J -- Yes --> K["Cloud or batch scoring"]
    J -- No --> I
```

#### Latency Budget

For a model in a feedback path, the end-to-end loop delay must be small relative to the process time constant $\tau$:

$$T_{loop} = T_{acq} + T_{tx} + T_{feat} + T_{inf} + T_{valid} + T_{act} \ll \tau$$

A common rule of thumb is to keep $T_{loop}$ below one tenth of $\tau$ [Inference: a heuristic, not a stability guarantee]. A drying or heating process with $\tau$ in minutes tolerates an edge round-trip of a second. A fast motion loop does not.

#### Model Optimization for Constrained Targets

- **Quantization** (INT8 or INT16) to reduce memory and speed up inference.
- **Pruning and distillation:** train a small "student" model to mimic a larger "teacher".
- **Feature reduction:** fewer inputs lower cost and reduce sensitivity to sensor faults.
- **Fixed-size, allocation-free inference code** so execution time is constant, which is a requirement for PLC tasks.
- **TinyML** on microcontrollers for sensor-resident analytics, where the sensor outputs only a score or class.

### PLC-Side Implementation

The IEC 61131-3 Structured Text examples below show three patterns: a model container with out-of-range detection, a fixed-cost neural network inference block, and an advisory guard for supervisory setpoints. Array initialization syntax, supported functions, and task timing differ between PLC platforms, so test on the target controller and firmware. The arrays are flat (one-dimensional) to keep the code portable.

#### Model Parameter Container

```iecst
TYPE ST_MLPModel :
STRUCT
    nVersion : UINT;
    aMean    : ARRAY[0..3]  OF REAL;   // input means (training set)
    aStd     : ARRAY[0..3]  OF REAL;   // input standard deviations
    aInMin   : ARRAY[0..3]  OF REAL;   // validated input range (ODD)
    aInMax   : ARRAY[0..3]  OF REAL;
    aW1      : ARRAY[0..31] OF REAL;   // hidden weights, index = j*4 + i
    aB1      : ARRAY[0..7]  OF REAL;
    aW2      : ARRAY[0..7]  OF REAL;   // output weights
    rB2      : REAL;
    rYMean   : REAL;                   // target de-normalization
    rYStd    : REAL;
END_STRUCT
END_TYPE
```

#### Neural Network Inference Block (4-8-1, ReLU)

```iecst
FUNCTION_BLOCK FB_MLP_4_8_1
VAR_INPUT
    bExecute : BOOL;                     // rising edge triggers one inference
    aX       : ARRAY[0..3] OF REAL;      // raw inputs in engineering units
    rMargin  : REAL := 0.1;              // allowed excursion beyond training range (fraction of span)
END_VAR
VAR_IN_OUT
    stModel  : ST_MLPModel;
END_VAR
VAR_OUTPUT
    rY       : REAL;                     // prediction in engineering units
    bValid   : BOOL;                     // FALSE if any input is outside the validated range
    bDone    : BOOL;                     // one-scan pulse
END_VAR
VAR
    fbTrig   : R_TRIG;
    i        : INT;
    j        : INT;
    aZ       : ARRAY[0..3] OF REAL;
    aH       : ARRAY[0..7] OF REAL;
    rAcc     : REAL;
    rSpan    : REAL;
END_VAR

bDone := FALSE;
fbTrig(CLK := bExecute);

IF fbTrig.Q THEN
    bValid := TRUE;

    // 1) Range check (out-of-distribution guard) and standardization
    FOR i := 0 TO 3 DO
        rSpan := stModel.aInMax[i] - stModel.aInMin[i];
        IF (aX[i] < stModel.aInMin[i] - rMargin * rSpan) OR
           (aX[i] > stModel.aInMax[i] + rMargin * rSpan) THEN
            bValid := FALSE;
        END_IF
        IF stModel.aStd[i] > 0.000001 THEN
            aZ[i] := (aX[i] - stModel.aMean[i]) / stModel.aStd[i];
        ELSE
            aZ[i] := 0.0;
            bValid := FALSE;             // invalid model parameters
        END_IF
    END_FOR

    // 2) Hidden layer with ReLU
    FOR j := 0 TO 7 DO
        rAcc := stModel.aB1[j];
        FOR i := 0 TO 3 DO
            rAcc := rAcc + stModel.aW1[j * 4 + i] * aZ[i];
        END_FOR
        IF rAcc < 0.0 THEN
            rAcc := 0.0;
        END_IF
        aH[j] := rAcc;
    END_FOR

    // 3) Linear output layer and de-normalization
    rAcc := stModel.rB2;
    FOR j := 0 TO 7 DO
        rAcc := rAcc + stModel.aW2[j] * aH[j];
    END_FOR
    rY := rAcc * stModel.rYStd + stModel.rYMean;

    bDone := TRUE;
END_IF
```

The block has a fixed number of loop iterations and no dynamic memory, so its execution time is constant. Run it in a lower-priority task than the fast control task, and verify the measured execution time on the target CPU.

#### Advisory Guard

The guard sits between an external optimizer (an edge service or a model block) and the base controller. It ensures that a missing, late, or unreasonable advisory can never push the process outside safe limits.

```iecst
FUNCTION_BLOCK FB_AdvisoryGuard
VAR_INPUT
    bEnableML          : BOOL;           // operator or supervisory enable
    rBaselineSP        : REAL;           // recipe or manual setpoint (fallback)
    rAdvisorySP        : REAL;           // model-proposed setpoint
    bAdvisoryOK        : BOOL;           // model validity flag
    nHeartbeat         : UDINT;          // counter incremented by the sender
    rAbsMin            : REAL;           // absolute process limits
    rAbsMax            : REAL;
    rMaxDeltaFromBase  : REAL;           // maximum authority around the baseline
    rRate_perS         : REAL;           // maximum change per second
    rDt_s              : REAL := 0.1;    // call period in seconds
    tWatchdog          : TIME := T#5S;
END_VAR
VAR_OUTPUT
    rSP                : REAL;           // setpoint passed to the base controller
    bMLActive          : BOOL;
    bHeartbeatLost     : BOOL;
END_VAR
VAR
    nLastHB            : UDINT;
    bHBChanged         : BOOL;
    tonHB              : TON;
    rTarget            : REAL;
    rStep              : REAL;
    bInit              : BOOL := TRUE;
END_VAR

// Heartbeat watchdog: any change of the counter re-arms the timer
bHBChanged := (nHeartbeat <> nLastHB);
nLastHB := nHeartbeat;
tonHB(IN := NOT bHBChanged, PT := tWatchdog);
bHeartbeatLost := tonHB.Q;

bMLActive := bEnableML AND bAdvisoryOK AND (NOT bHeartbeatLost);

IF bMLActive THEN
    // Limit authority around the baseline, then clamp to absolute limits
    rTarget := LIMIT(rBaselineSP - rMaxDeltaFromBase, rAdvisorySP,
                     rBaselineSP + rMaxDeltaFromBase);
ELSE
    rTarget := rBaselineSP;               // fallback to baseline control
END_IF
rTarget := LIMIT(rAbsMin, rTarget, rAbsMax);

IF bInit THEN
    rSP := rTarget;                       // bumpless start
    bInit := FALSE;
END_IF

// Rate limiting so the setpoint can only move gradually
rStep := rRate_perS * rDt_s;
rSP := rSP + LIMIT(-rStep, rTarget - rSP, rStep);
```

**Example**

Wiring the soft sensor and guard for the dryer (tag names are illustrative):

```iecst
// Gate model use by machine state
bSteady := bRunning AND tonRampDone.Q;

fbSoft(bExecute := bSoftTrigger,       // pulsed once per second by a task timer
       aX[0] := rAirTemp_C, aX[1] := rBeltSpeed_mps,
       aX[2] := rAmbHumid_pct, aX[3] := rAirFlow_m3h,
       stModel := stMoistureModel);

// Soft-sensor output is valid only in a validated, steady state
rMoistureEst := fbSoft.rY;
bMoistureEstOK := fbSoft.bValid AND bSteady;

// Edge service writes rAdvTemp_C, bAdvOK, and nEdgeHB through OPC UA
fbGuard(bEnableML := bOperatorEnableML,
        rBaselineSP := rRecipeTempSP, rAdvisorySP := rAdvTemp_C,
        bAdvisoryOK := bAdvOK, nHeartbeat := nEdgeHB,
        rAbsMin := 160.0, rAbsMax := 195.0,
        rMaxDeltaFromBase := 5.0, rRate_perS := 0.2, rDt_s := 0.1);

rTempSP_ToPID := fbGuard.rSP;
```

The PID, interlocks, and over-temperature protection remain unchanged and independent of the ML path. If the edge node fails, the heartbeat stops, `bHeartbeatLost` turns TRUE, and the guard ramps the setpoint back to the recipe value.

### Edge Inference Service

The following Python sketch reads process values from the PLC over OPC UA, runs the ONNX soft sensor, computes a bounded advisory setpoint with a simple proportional correction, and writes the advisory plus a heartbeat back. The `asyncua` library is used here. The node IDs and namespace indices are placeholders, and client API details can vary between library versions. Production deployments should use OPC UA security (signed and encrypted sessions with certificates), which is omitted here for brevity.

```python
import asyncio
import json
import numpy as np
import onnxruntime as ort
from asyncua import Client, ua

URL = "opc.tcp://plc.local:4840"
IN_IDS = ["ns=4;s=GVL.AirTemp", "ns=4;s=GVL.BeltSpeed",
          "ns=4;s=GVL.AmbHumid", "ns=4;s=GVL.AirFlow"]
SP_ID, BASE_ID = "ns=4;s=GVL.AdvTemp", "ns=4;s=GVL.RecipeTemp"
OK_ID, HB_ID = "ns=4;s=GVL.AdvOK", "ns=4;s=GVL.EdgeHB"

TARGET_MOISTURE = 12.0     # percent
KP = 8.0                   # degC per percent moisture error (illustrative)
MAX_DELTA = 5.0            # edge-side bound, the PLC guard also enforces its own

meta = json.load(open("moisture_meta.json"))
sess = ort.InferenceSession("moisture_mlp.onnx",
                            providers=["CPUExecutionProvider"])
in_name = sess.get_inputs()[0].name
in_min, in_max = np.array(meta["in_min"]), np.array(meta["in_max"])


def predict(x):
    out = sess.run(None, {in_name: x.reshape(1, -1).astype(np.float32)})[0]
    return float(out.ravel()[0]) * meta["y_std"] + meta["y_mean"]


def in_range(x, margin=0.1):
    span = in_max - in_min
    return bool(np.all(x >= in_min - margin * span) and
                np.all(x <= in_max + margin * span))


async def main():
    hb = 0
    async with Client(url=URL) as client:
        in_nodes = [client.get_node(n) for n in IN_IDS]
        sp_node, base_node = client.get_node(SP_ID), client.get_node(BASE_ID)
        ok_node, hb_node = client.get_node(OK_ID), client.get_node(HB_ID)
        while True:
            vals = np.array(await client.read_values(in_nodes), dtype=float)
            base = float(await base_node.read_value())

            valid = in_range(vals)
            adv = base
            if valid:
                moisture_hat = predict(vals)
                # Wetter than target -> raise temperature, bounded around baseline
                adv = base + float(np.clip(KP * (moisture_hat - TARGET_MOISTURE),
                                           -MAX_DELTA, MAX_DELTA))

            hb = (hb + 1) % 2**32
            await sp_node.write_value(
                ua.DataValue(ua.Variant(float(adv), ua.VariantType.Float)))
            await ok_node.write_value(
                ua.DataValue(ua.Variant(bool(valid), ua.VariantType.Boolean)))
            await hb_node.write_value(
                ua.DataValue(ua.Variant(hb, ua.VariantType.UInt32)))
            await asyncio.sleep(1.0)


if __name__ == "__main__":
    asyncio.run(main())
```

The edge service computes the advisory, but the PLC guard has the final word, so a bug or crash in the service is contained.

### Learned Models in Optimization and Control

#### Model Predictive Control (MPC)

MPC repeatedly solves an optimization over a prediction horizon, applies the first control move, and re-solves at the next step. With a learned or hybrid process model $\hat{y}_{k+1} = f_\theta(y_k, u_k)$, the problem at each step is:

$$\min_{u_0,\dots,u_{N_c-1}} \; \sum_{k=1}^{N_p} \lVert \hat{y}_k - r_k\rVert_Q^2 + \sum_{k=0}^{N_c-1}\lVert \Delta u_k\rVert_R^2$$

subject to $u_{min}\le u_k \le u_{max}$, $|\Delta u_k| \le \Delta u_{max}$, and $y_{min}\le \hat{y}_k \le y_{max}$. Here $N_p$ is the prediction horizon, $N_c$ the control horizon, $r_k$ the reference, and $Q$ and $R$ weighting matrices.

Constraints are enforced in the optimizer, which is a main reason MPC is attractive in industry. A learned model can be inaccurate outside its training range, so practical implementations bound the optimizer's authority, retain the base regulatory layer underneath, and monitor model residuals online.

#### Reinforcement Learning

RL seeks a policy $\pi(a\mid s)$ that maximizes expected discounted return. The optimal action-value function satisfies the Bellman optimality equation:

$$Q^*(s,a) = \mathbb{E}\left[r + \gamma \max_{a'} Q^*(s',a') \,\middle|\, s,a\right]$$

with discount factor $\gamma\in[0,1)$. Practical constraints in industrial settings:

- Exploration on a real plant is usually unacceptable. Training is therefore done in **simulation or a digital twin**, then transferred (sim-to-real transfer), with domain randomization to cover model mismatch.
- **Safe RL** techniques add constraints, action shielding (a rule-based filter that blocks unsafe actions), or learn residual corrections on top of a baseline controller.
- Reward design must reflect true objectives (quality, energy, wear), or the agent may exploit loopholes.
- Deploy the learned policy as a guarded supervisory layer first, and validate extensively against the baseline controller.

#### Adaptive Tuning and Gain Scheduling

A regression model can map operating conditions to PID parameters:

$$K_p, T_i, T_d = g_\theta(\text{load}, \text{speed}, \text{product})$$

The resulting parameters should be bounded, rate-limited, and applied only at safe transitions. Because PID stability depends on the parameter combination, check candidate gains against a stability or robustness criterion (for example, gain and phase margins computed from an identified model) before applying them.

#### Residual (Hybrid) Models

A **hybrid model** keeps a first-principles or controller-based baseline and learns only the residual:

$$y = f_{physics}(x) + g_\theta(x)$$

Hybrid models generalize better with limited data, are easier to validate (the physical part provides a sane default), and let the learned correction be clamped to a small authority.

### Visual Inspection with a PLC Handshake

Vision-based quality inspection is one of the most common ML deployments near PLCs. The PLC owns timing and rejection logic, and the vision system owns the model.

1. A product-in-position sensor triggers the PLC.
2. The PLC fires the camera or strobe and sets `TriggerRequest` (with a product ID).
3. The edge vision application captures the image, runs a CNN, and returns a result code (OK, NOK, uncertain, error) and a confidence value.
4. The PLC reads the result with a handshake (request/acknowledge bits and a sequence number) to avoid stale or duplicated results.
5. If no result arrives within a timeout, or the result is "uncertain", the PLC routes the part to manual inspection. This is a fail-safe default that does not depend on the model being right.

Check the camera, lighting, and lens as part of the system: many "model" errors are caused by lighting change, lens contamination, or product variants not present in training data.

### Monitoring, Drift, and the Model Lifecycle

#### Types of Drift

| Type | Description | Example |
| --- | --- | --- |
| Covariate (input) drift | The input distribution changes, the input-output relationship stays | A new raw material shifts input ranges |
| Concept drift | The input-output relationship changes | Heater fouling changes how temperature affects moisture |
| Label drift | The target distribution changes | A new product grade has a different moisture target |
| Sensor drift or failure | Measurements are biased or broken | Calibration shift, a stuck humidity sensor |

#### Population Stability Index (PSI)

PSI compares a feature's current distribution against its training distribution, using bins with training proportions $q_i$ and current proportions $p_i$:

$$\text{PSI} = \sum_{i=1}^{B} (p_i - q_i)\,\ln\frac{p_i}{q_i}$$

A common heuristic reads values below 0.1 as stable, 0.1 to 0.25 as moderate shift, and above 0.25 as significant shift [Inference: these thresholds are conventions, not universal rules, and should be tuned per application].

```python
import numpy as np

def psi(train, current, bins=10, eps=1e-6):
    """Population Stability Index of one feature."""
    edges = np.quantile(train, np.linspace(0, 1, bins + 1))
    edges[0], edges[-1] = -np.inf, np.inf
    q = np.histogram(train, bins=edges)[0] / len(train)
    p = np.histogram(current, bins=edges)[0] / len(current)
    q, p = np.clip(q, eps, None), np.clip(p, eps, None)
    return float(np.sum((p - q) * np.log(p / q)))
```

Other useful monitors are the Kolmogorov-Smirnov test for distribution comparison, residual tracking against delayed lab values (a CUSUM or EWMA chart on the residual), the fraction of inputs flagged out of range, and the share of time the model is in fallback.

#### Lifecycle

```mermaid
flowchart LR
    A[Collect and label data] --> B[Train and validate offline]
    B --> C[Package ONNX or constants, scaler, metadata, version]
    C --> D[Shadow mode: predict but do not act]
    D --> E{Acceptance criteria met?}
    E -- No --> B
    E -- Yes --> F[Guarded advisory mode]
    F --> G[Monitor drift, residuals, fallback rate]
    G --> H{Degradation or drift?}
    H -- Yes --> B
    H -- No --> G
    F --> I[Rollback to baseline control]
```

Recommended practices:

- **Shadow mode first:** run the model in parallel for weeks, log its outputs against actual outcomes, and set acceptance criteria before any actuation.
- **Version everything:** model file, scaler, feature code, training data snapshot, hyperparameters, and software dependencies. Store a hash with each deployed model.
- **Atomic, reversible updates:** deploy a new model with a version tag and keep the previous one available for immediate rollback.
- **Change control:** treat a model update like a PLC program change, with review, test evidence, and an approval record.
- **Log inputs, outputs, and flags** with timestamps so that incidents can be reconstructed.

### Safety, Security, and Governance

#### Functional Safety

- Safety functions (emergency stop, safe torque off, guard interlocks, protective trips) must be implemented with certified components and verified logic under functional safety standards such as IEC 61508 and ISO 13849. A statistical model cannot generally supply the deterministic behavior and verification evidence that these standards require.
- A common architecture is a **safety monitor** that checks the ML output against independent limits and overrides it. The monitor itself is simple, deterministic, and verified.
- ISO/IEC TR 5469 gives guidance on functional safety and AI systems. [Unverified: how regulations such as the EU Machinery Regulation (EU) 2023/1230 or the EU AI Act apply to a specific ML-enabled machine depends on its function and jurisdiction, so confirm with compliance specialists.]

#### Cybersecurity

- Segment OT and IT networks and apply IEC 62443 zones and conduits. Restrict which hosts can write advisories to the PLC.
- Use authenticated, encrypted channels (OPC UA security modes, TLS for MQTT) and certificate management.
- Treat the **model file as executable-equivalent**: sign it, verify its hash before loading, and restrict who can deploy it.
- Protect training data and pipelines against **data poisoning**, and note that ML models can be sensitive to adversarial input manipulation, especially in vision systems [Inference: the practical risk depends on the attacker's access, so physical and network access control remain primary defenses].
- Keep the edge node patched, containerized, and monitored, and design the PLC logic so that edge compromise or failure leads to baseline control, not unsafe operation.

#### Human Factors

- Show operators the model's validity, confidence, and the reason for recommendations where possible (feature contributions, nearest similar past events).
- Provide a clear **enable/disable** control and visible status (ML active, fallback, heartbeat lost).
- Avoid alarm floods from noisy anomaly scores. Apply alarm rationalization principles (priority, debounce, hysteresis, state gating).
- Document the model's purpose, ODD, known limitations, and owner.

### Implementation Workflow

1. **Define the value and the decision:** identify the business metric (scrap, downtime, energy, quality giveaway) and the specific decision the model will inform.
2. **Select the control authority level** (observe, advise, guarded supervisory) and document why.
3. **Audit data availability and quality:** tags, sample rates, historian retention, labels, context signals, and time sync.
4. **Build a baseline first:** a simple model or rule (linear regression, threshold) sets the performance floor that ML must beat.
5. **Engineer features and train** with time-ordered validation and holdout machines or batches.
6. **Define the ODD and validity checks:** input ranges, operating states, and sensor-health conditions.
7. **Package and deploy** to the chosen layer with versioned artifacts.
8. **Design the PLC guard and fallback:** clamps, rate limits, watchdog, operator enable, alarm and status tags.
9. **Run in shadow mode,** compare with reality, and verify the acceptance criteria.
10. **Move to guarded advisory operation,** with staged authority increases.
11. **Monitor and maintain:** drift metrics, residuals, retraining triggers, and a review cadence.
12. **Document and train** operators, maintenance staff, and automation engineers.

### Common Pitfalls

- **Random train/test splits** on time-series data, which leak information and overstate accuracy.
- **Ignoring operating state,** so the model mixes startup, steady, and shutdown behavior.
- **Training on data that contains sensor faults** and then learning artifacts.
- **Label misalignment,** such as assigning a delayed lab result to the wrong process time.
- **Extrapolation:** neural networks and trees behave unpredictably outside their training range, so always check the ODD.
- **Control-loop interaction:** a model trained on closed-loop data can learn the controller's behavior instead of the process's, producing misleading relationships. Use designed excitation (step tests) where permitted.
- **Placing heavy inference in the fast task,** causing jitter or watchdog trips.
- **No fallback path,** so an edge, network, or model failure stops production or degrades control.
- **Over-trusting accuracy numbers from other plants or papers:** performance rarely transfers without local validation [Unverified: reported benchmark results typically depend on dataset specifics].
- **Neglecting maintenance of the model,** which silently degrades as the process, materials, and equipment change.
- **Black-box surprise:** operators who cannot see why a recommendation was made often disable the system, so plan for explainability and training.
- **Scope creep toward safety:** gradually giving an ML component protective responsibilities without safety validation.

### Standards and Frameworks Reference

| Standard or framework | Relevance |
| --- | --- |
| IEC 61131-3 | PLC programming languages used to implement validation, inference, and guard logic |
| IEC 61508, ISO 13849-1 | Functional safety of electrical and electronic systems, and safety-related control systems |
| ISO/IEC TR 5469 | Functional safety and AI systems |
| IEC 62443 | Industrial automation and control systems security |
| ISA-95 / IEC 62264 | Enterprise-control system integration and hierarchy model |
| OPC UA (IEC 62541) | Interoperable data exchange between PLC, edge, and enterprise |
| ISO 13374, ISO 17359 | Condition monitoring and diagnostics data processing and guidelines |
| ISO/IEC 23894, ISO/IEC 42001 | AI risk management guidance and AI management systems |
| NIST AI Risk Management Framework | Voluntary framework for managing AI risks |
| ONNX | Open model interchange format used to move trained models to runtimes (an open format rather than a formal standard) |

**Conclusion**

Machine learning adds real value in industrial control when it is treated as one component in a layered, containment-first architecture. The PLC keeps deterministic authority, validates inputs, bounds outputs, and falls back to baseline control. The edge node hosts heavier models and publishes guarded advisories. Training, fleet analytics, and governance live in the enterprise layer. Success depends less on algorithm sophistication than on data quality, correct time-ordered validation, operating-state awareness, drift monitoring, and disciplined lifecycle management. The most reliable path is incremental: start with soft sensors and anomaly detection in observe or advise mode, prove value in shadow operation, and extend authority only as far as validation evidence and safety analysis justify.

**Related Topics**

- Soft sensor design and chemometrics (PLS, PCA)
- Anomaly detection and condition monitoring pipelines
- Model predictive control and system identification
- Reinforcement learning, digital twins, and sim-to-real transfer
- ONNX model export, quantization, and inference runtimes
- Edge computing architectures: containers, orchestration, and remote updates
- OPC UA information modeling and MQTT/Sparkplug B data transport
- MLOps for industrial systems: model registry, monitoring, and rollback
- Machine vision inspection and PLC handshakes
- Functional safety and AI assurance
- Industrial cybersecurity for edge and IIoT (IEC 62443)
- Time-series databases, historians, and feature stores
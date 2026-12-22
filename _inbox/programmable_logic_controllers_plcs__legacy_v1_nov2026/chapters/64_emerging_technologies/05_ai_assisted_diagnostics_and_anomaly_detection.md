## AI Assisted Diagnostics and Anomaly Detection


### Introduction

AI-assisted diagnostics adds statistical and machine-learning analysis to a PLC-based automation system. It detects abnormal behavior early, identifies the likely cause, and estimates how much useful life remains in an asset. The result is advisory information for operators and maintenance staff. It is not a replacement for the deterministic control logic, interlocks, or safety functions.

A PLC already holds the richest data source in a plant. It sees commands, feedback, states, cycle times, drive currents, pressures, and alarms at known, consistent timestamps. The engineering challenge is to turn that data into trustworthy diagnostic information without disturbing real-time control, creating nuisance alarms, or hiding failures behind a black-box score.

This topic covers:

- The vocabulary of fault detection, isolation, and prognosis.
- Where each type of analysis should run (PLC, edge, or cloud).
- Statistical methods that run natively in IEC 61131-3 Structured Text.
- Machine-learning methods trained offline and deployed to an edge runtime.
- Alarm integration, validation, governance, and security.

**Key Points**

- **Deterministic first, statistical second, learned third.** Sensor plausibility checks, feedback timeouts, and cycle-time limits catch most faults at near-zero cost. Statistical charts (EWMA, CUSUM) catch slow drift. Multivariate and learned models catch combinations of signals that no single limit can describe.
- **Anomaly is not fault.** A model flags *unusual*, not *wrong*. A recipe change, new raw-material lot, or seasonal temperature swing can all look anomalous. Gating by operating state and recipe is the main defense against false alarms.
- **Advisory only.** Anomaly outputs must never trip equipment, bypass an interlock, or sit in a safety function. If the AI service fails, the plant keeps running exactly as before and the HMI shows "diagnostics unavailable".
- **False-alarm arithmetic dominates design.** A "3 sigma" limit evaluated every second produces hundreds of false alarms per day on healthy Gaussian data. Aggregation, persistence, and ARL-based tuning are mandatory.
- **Explainability is a requirement, not a feature.** Operators act on "bearing temperature and current are both above their normal relationship", not on "score = 0.83".

---

### Terminology

| Term | Meaning |
| --- | --- |
| Fault detection | Deciding that something is no longer normal |
| Fault isolation | Locating which component or signal is responsible |
| Fault identification | Estimating the type and size of the fault |
| Diagnosis | Isolation plus identification, usually with a cause hypothesis |
| Prognosis | Predicting how the condition will evolve, often as remaining useful life (RUL) |
| Point anomaly | A single value that is abnormal on its own |
| Contextual anomaly | A value that is normal in general but abnormal in its context (for example, high current while idle) |
| Collective anomaly | A sequence or pattern that is abnormal even though each value is individually normal |
| Concept drift | The definition of "normal" changes over time (wear, recipe, seasons, maintenance) |
| Condition monitoring | Continuous tracking of parameters that indicate machine health |
| Health index | A single normalized number summarizing asset condition |

Learning modes used in diagnostics:

| Mode | Training Data | Typical Use |
| --- | --- | --- |
| Unsupervised | Unlabeled data, assumed mostly normal | Anomaly detection when failures are rare |
| Semi-supervised (one-class) | Verified normal data only | Most practical for industrial anomaly detection |
| Supervised | Labeled normal and fault examples | Fault classification when labeled failures exist |
| Reinforcement / generative | Interaction or synthetic data | Research-oriented; uncommon in production diagnostics |

---

### Architecture

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 960 360" width="960" height="360" font-family="Arial, sans-serif" font-size="12">

<text x="480" y="24" text-anchor="middle" font-size="15" font-weight="bold">AI Assisted Diagnostics Architecture (svg_diagram)</text>

<rect x="10" y="50" width="150" height="190" rx="6" fill="`#e8f0fe`" stroke="`#333333`" />

<text x="85" y="72" text-anchor="middle" font-weight="bold">Field Layer</text>

<text x="85" y="100" text-anchor="middle">Sensors</text>

<text x="85" y="120" text-anchor="middle">Drives and VFDs</text>

<text x="85" y="140" text-anchor="middle">Valves, cylinders</text>

<text x="85" y="160" text-anchor="middle">Vibration / IEPE</text>

<text x="85" y="180" text-anchor="middle">Power meters</text>

<rect x="190" y="50" width="220" height="190" rx="6" fill="`#fff4e0`" stroke="`#333333`" />

<text x="300" y="72" text-anchor="middle" font-weight="bold">PLC</text>

<rect x="202" y="84" width="196" height="50" rx="4" fill="`#ffffff`" stroke="`#555555`" />

<text x="300" y="104" text-anchor="middle">Control task (1 to 10 ms)</text>

<text x="300" y="122" text-anchor="middle" font-size="11">Deterministic, no AI</text>

<rect x="202" y="146" width="196" height="84" rx="4" fill="`#ffffff`" stroke="`#555555`" />

<text x="300" y="164" text-anchor="middle">Diagnostics task (0.1 to 1 s)</text>

<text x="300" y="182" text-anchor="middle" font-size="11">Gating, features</text>

<text x="300" y="198" text-anchor="middle" font-size="11">EWMA, CUSUM, PCA scores</text>

<text x="300" y="214" text-anchor="middle" font-size="11">Health supervisor</text>

<rect x="440" y="50" width="160" height="190" rx="6" fill="`#e6f4ea`" stroke="`#333333`" />

<text x="520" y="72" text-anchor="middle" font-weight="bold">Edge Node</text>

<text x="520" y="100" text-anchor="middle" font-size="11">Buffering, store-forward</text>

<text x="520" y="120" text-anchor="middle" font-size="11">Heavy feature extraction</text>

<text x="520" y="140" text-anchor="middle" font-size="11">ONNX model inference</text>

<text x="520" y="160" text-anchor="middle" font-size="11">Drift monitoring</text>

<text x="520" y="180" text-anchor="middle" font-size="11">Heartbeat to PLC</text>

<rect x="630" y="50" width="160" height="190" rx="6" fill="`#f3e8fd`" stroke="`#333333`" />

<text x="710" y="72" text-anchor="middle" font-weight="bold">Platform</text>

<text x="710" y="100" text-anchor="middle" font-size="11">Time-series historian</text>

<text x="710" y="120" text-anchor="middle" font-size="11">Model training, MLOps</text>

<text x="710" y="140" text-anchor="middle" font-size="11">Model registry, signing</text>

<text x="710" y="160" text-anchor="middle" font-size="11">CMMS work orders</text>

<text x="710" y="180" text-anchor="middle" font-size="11">Retrieval over manuals</text>

<rect x="820" y="50" width="130" height="190" rx="6" fill="`#f5f5f5`" stroke="`#333333`" />

<text x="885" y="72" text-anchor="middle" font-weight="bold">People</text>

<text x="885" y="100" text-anchor="middle" font-size="11">Operator HMI</text>

<text x="885" y="120" text-anchor="middle" font-size="11">Health and causes</text>

<text x="885" y="140" text-anchor="middle" font-size="11">Maintenance</text>

<text x="885" y="160" text-anchor="middle" font-size="11">Feedback labels</text>

<line x1="160" y1="145" x2="188" y2="145" stroke="`#333333`" stroke-width="2" marker-end="url(#aiArrow)" />

<line x1="410" y1="145" x2="438" y2="145" stroke="`#333333`" stroke-width="2" marker-end="url(#aiArrow)" />

<line x1="600" y1="145" x2="628" y2="145" stroke="`#333333`" stroke-width="2" marker-end="url(#aiArrow)" />

<line x1="790" y1="145" x2="818" y2="145" stroke="`#333333`" stroke-width="2" marker-end="url(#aiArrow)" />

<line x1="300" y1="242" x2="300" y2="272" stroke="`#333333`" stroke-width="2" marker-end="url(#aiArrow)" />

<rect x="190" y="274" width="220" height="30" rx="4" fill="`#fff4e0`" stroke="`#333333`" />

<text x="300" y="294" text-anchor="middle">Outputs, interlocks, drives</text>

<rect x="10" y="318" width="940" height="32" rx="6" fill="`#fdecea`" stroke="`#aa3333`" stroke-dasharray="6,4" />

<text x="480" y="339" text-anchor="middle">Safety system: independent, hardwired or safety-rated logic, contains no AI and does not depend on this stack</text>

</svg>

#### Placement Decision

| Tier | Typical Cycle | Suitable Workloads | Notes |
| --- | --- | --- | --- |
| PLC control task | 1 to 10 ms | Plausibility checks, limit checks, feedback timeouts | Fully deterministic; keep free of statistics and models |
| PLC diagnostics task (low priority) | 100 ms to 1 s | Running statistics, EWMA, CUSUM, windowed features, small PCA | Pure arithmetic, bounded loops, no dynamic memory |
| PLC-adjacent accelerator or runtime | Vendor-dependent | Neural network or tree inference through vendor runtimes | Product names and licensing change, verify with the vendor [Unverified] |
| Edge node (industrial PC, gateway) | 10 ms to seconds | FFT, ONNX inference, autoencoders, local buffering | Isolated from control network by a defined gateway |
| Cloud or data center | Minutes to days | Training, fleet analytics, hyperparameter search, retrieval over documentation | Latency and availability are not guaranteed |

Common vendor routes include Beckhoff TwinCAT machine-learning inference engines, Siemens Industrial Edge and AI inference packages, and Rockwell FactoryTalk analytics offerings. Open routes include scikit-learn or PyTorch for training, ONNX Runtime for edge inference, and OPC UA or MQTT for transport. Exact product names, supported model formats, and licensing differ by vendor and version, so verify them against current documentation before designing around them [Unverified].

#### Lifecycle

```mermaid
flowchart LR
    A["Define asset and failure modes"] --> B["Instrument and log data"]
    B --> C["Gate and label data"]
    C --> D["Feature engineering"]
    D --> E["Train and validate offline"]
    E --> F["Shadow mode, no alarms"]
    F --> G["Deploy with version and hash"]
    G --> H["Monitor drift and alarm quality"]
    H --> I["Maintenance feedback becomes labels"]
    I --> C
    H --> J["Retrain or retire model"]
    J --> E
```

---

### Use Cases and Signal Selection

| Asset | Failure Mode | Useful Signals | Features | Method |
| --- | --- | --- | --- | --- |
| Pneumatic cylinder | Seal wear, leak, sticking | Command, end-position sensors, supply pressure | Stroke time, pressure decay rate | EWMA and CUSUM on stroke time |
| Centrifugal pump | Cavitation, impeller wear, blockage | Speed, motor power, flow, suction and discharge pressure | Power-versus-flow relationship, head deviation | PCA, residual from reference curve |
| Motor and gearbox | Bearing wear, misalignment, overload | Phase current, temperature, vibration | RMS, crest factor, kurtosis, band energy | Thresholds on features, autoencoder |
| Conveyor | Belt slip, tracking, tension loss | Drive torque, speed feedback, product arrival times | Torque per speed, slip ratio | Control charts, Mahalanobis distance |
| Control valve | Stiction, backlash, leakage | Controller output, valve position, process variable | Position error, limit-cycle amplitude | Loop performance metrics, pattern rules |
| Heat exchanger | Fouling | Inlet and outlet temperatures, flow | Effective heat-transfer coefficient trend | Trend and RUL extrapolation |
| PID loop | Oscillation, saturation, poor tuning | Setpoint, PV, output | Output saturation time, oscillation index, error integral | Rule-based loop performance monitoring |

**Sampling and where analysis must run:**

| Phenomenon | Required Bandwidth | Consequence |
| --- | --- | --- |
| Thermal drift, level, fouling | Below 1 Hz | Ordinary PLC tags are sufficient |
| Cycle time, stroke time, torque per cycle | One value per cycle | Capture in PLC, analyze in PLC or edge |
| Current harmonics, mechanical resonance | Hundreds of Hz to kHz | Needs dedicated high-speed input hardware or a condition-monitoring module |
| Bearing defect frequencies, gear mesh | Several kHz or more | Do not attempt through a PLC cyclic task; aliasing makes the result misleading |

A task sampled every 10 ms has a Nyquist limit of 50 Hz, so higher-frequency content folds back into the measured band as false low-frequency components.

---

### Data Foundation

Most diagnostic projects fail on data quality, not on algorithm choice.

#### Data Requirements

- **Timestamps at the source.** Stamp samples in the PLC, not on arrival at the historian, and keep clocks synchronized (NTP or PTP). Network jitter otherwise corrupts cycle-based features.
- **Quality codes.** Carry a good/bad/uncertain flag with every analog value. A held last-good value after a wire break must not be fed into a model as if it were live.
- **Context tags.** Log machine state, mode, recipe or product ID, speed setpoint, and batch ID alongside process values. The PackML state model (ISA-TR88.00.02, which defines states such as Execute, Held, and Suspended) gives a standard vocabulary for this context. Held versus Suspended also separates internal causes from external ones, which improves labeling.
- **Event capture.** Keep a pre-trigger and post-trigger buffer of high-resolution data around alarms and stops rather than recording everything at full rate.
- **Labels.** Link maintenance work orders (CMMS), downtime reason codes, and operator notes to time ranges. Without them there is no ground truth for evaluation.

#### Operating-Condition Gating

A diagnostic sample is valid only when the machine is in a comparable condition. A typical gate:

$$G = (\text{State}=\text{Execute}) \wedge (|n - n_{sp}| < 2\%) \wedge (t_{stable} > 30\ \text{s}) \wedge (\text{recipe unchanged}) \wedge (\text{all inputs good})$$

Samples that fail the gate are excluded from both training and scoring. The health state shows "diagnostics unavailable" instead of "normal".

For machines that run multiple recipes or speeds, keep **one baseline per operating regime**, selected by recipe ID or a speed band, rather than one global baseline.

#### Transport

| Method | Strengths | Cautions |
| --- | --- | --- |
| OPC UA subscriptions | Structured, secure, vendor-neutral, supports data types | Subscription rate and queue sizes must be configured; do not poll aggressively |
| MQTT (often with Sparkplug B payload conventions) | Lightweight, store-and-forward friendly | Define birth/death behavior and payload schema; broker security is essential |
| Vendor data-logging or trace features | High-resolution, time-aligned capture | Export formats and limits vary |
| File-based batch export | Simple for offline analysis | Not suitable for real-time scoring |

---

### Statistical Methods Native to the PLC

These methods use bounded arithmetic and small state, so they fit comfortably in a low-priority PLC task.

#### Z-Score

For a baseline mean $\mu$ and standard deviation $\sigma$:

$$z = \frac{x - \mu}{\sigma}$$

#### EWMA Control Chart

The exponentially weighted moving average responds to small sustained shifts:

$$e_t = \lambda z_t + (1-\lambda)e_{t-1}, \quad e_0 = 0$$

Steady-state control limit in standardized units:

$$\pm L \sqrt{\frac{\lambda}{2-\lambda}}$$

Typical choices are $\lambda$ between 0.05 and 0.25 and $L$ between 2.7 and 3.5.

#### CUSUM

The cumulative-sum chart accumulates deviations beyond an allowance $k$, in standardized units:

$$S^{+}_t = \max\left(0,\ S^{+}_{t-1} + z_t - k\right), \quad S^{-}_t = \max\left(0,\ S^{-}_{t-1} - z_t - k\right)$$

Alarm when either statistic exceeds the decision interval $h$. A common starting point is $k = 0.5$, which targets shifts of about one standard deviation.

#### Multivariate Statistics

Mahalanobis distance accounts for correlation between variables:

$$D^2 = (\mathbf{x}-\boldsymbol{\mu})^{T}\boldsymbol{\Sigma}^{-1}(\mathbf{x}-\boldsymbol{\mu})$$

With principal component analysis (PCA) on standardized data, retain $a$ components with loadings $\mathbf{P}$ and score variances $\lambda_i$:

$$\mathbf{t} = \mathbf{P}^{T}\mathbf{z}, \quad T^2 = \sum_{i=1}^{a}\frac{t_i^2}{\lambda_i}, \quad Q = \left\|\mathbf{z} - \mathbf{P}\mathbf{t}\right\|^2$$

- $T^2$ measures how far the sample is from the center *within* the learned subspace (abnormal magnitude).
- $Q$ (squared prediction error) measures how much of the sample falls *outside* the learned subspace (abnormal correlation structure).
- The per-variable terms of $Q$ give an immediate hint of which signal broke the learned relationship.

Control limits can be derived from the F-distribution for $T^2$ under normality assumptions:

$$T^2_{lim} = \frac{a(n^2-1)}{n(n-a)}F_{\alpha}(a,\ n-a)$$

Industrial data is rarely Gaussian, so empirical percentiles of held-out normal data are often more reliable than theoretical limits.

#### False-Alarm Arithmetic

For Gaussian healthy data, the two-sided probability of a single sample exceeding 3 sigma is about $p = 0.0027$. The average run length to a false alarm is:

$$ARL_0 = \frac{1}{p} \approx 370\ \text{samples}$$

At one sample per second this is roughly $0.0027 \times 86400 \approx 233$ false alarms per day per signal. The same logic applies to every score, signal, and asset, so false alarms scale with the number of monitored items.

For CUSUM with $k = 0.5$ and $h = 5$, the two-sided in-control ARL is about 465 samples; with $h = 8$ it grows to the order of $10^4$ [Inference: approximate values for independent Gaussian data; verify with tables or Monte Carlo simulation for the actual signal]. Autocorrelated and heavy-tailed data make false alarms more frequent than these figures suggest.

**Design rule:** choose $h$, $L$, and persistence times from a target false-alarm rate per asset per month, then check that rate with historical replay.

---

### Worked Example: Detecting Drift in Cylinder Stroke Time

A pneumatic cylinder in an assembly machine has a qualified baseline stroke time of $\mu = 4.20$ s with $\sigma = 0.05$ s (illustrative values). A seal is beginning to wear and the stroke time creeps upward.

Parameters used for demonstration: $\lambda = 0.2$, $L = 3$, $k = 0.5\sigma = 0.025$ s, $h = 5\sigma = 0.25$ s.

**Example**

The EWMA limit in time units:

$$L\sigma\sqrt{\frac{\lambda}{2-\lambda}} = 3 \times 0.05 \times \sqrt{\frac{0.2}{1.8}} = 0.05\ \text{s}$$

so the EWMA upper limit is $4.25$ s. The CUSUM statistic in seconds is $S_t = \max(0, S_{t-1} + (x_t - 4.20) - 0.025)$.

Each point is within 2 sigma of baseline, so no single-sample 3-sigma rule would fire:

| Sample | Stroke time (s) | z | EWMA (s) | CUSUM S+ (s) |
| --- | --- | --- | --- | --- |
| 1 | 4.24 | 0.8 | 4.2080 | 0.015 |
| 2 | 4.25 | 1.0 | 4.2164 | 0.040 |
| 3 | 4.23 | 0.6 | 4.2191 | 0.045 |
| 4 | 4.26 | 1.2 | 4.2273 | 0.080 |
| 5 | 4.27 | 1.4 | 4.2358 | 0.125 |
| 6 | 4.26 | 1.2 | 4.2407 | 0.160 |
| 7 | 4.28 | 1.6 | 4.2485 | 0.215 |
| 8 | 4.27 | 1.4 | 4.2528 | 0.260 |

**Output**

```plaintext
Single-sample 3-sigma rule : no alarm (maximum z = 1.6)
EWMA upper limit 4.2500 s  : alarm at sample 8 (4.2528 s)
CUSUM limit h = 0.25 s     : alarm at sample 8 (0.260 s)
With h = 8 sigma (0.40 s)  : alarm at sample 12 if samples 9 to 12 are 4.27 s
```

Cost of the sensitive setting: at one cycle every 4.2 s there are about $86400/4.2 \approx 20571$ cycles per day. With $ARL_0 \approx 465$ cycles, the $h = 5$ chart would raise roughly $20571/465 \approx 44$ false alarms per day on healthy Gaussian data. Production settings therefore use a larger $h$ (or sample on a filtered value, or require persistence), accepting a few additional cycles of detection delay.

---

### Machine-Learning Methods

| Method | Type | Strengths | Limitations | Deployment Fit |
| --- | --- | --- | --- | --- |
| PCA with $T^2$ and $Q$ | Unsupervised, linear | Transparent, tiny, contribution analysis, exports as matrices | Linear structure only | PLC-native |
| Gaussian mixture / k-means distance | Unsupervised | Handles multiple operating clusters | Needs cluster count tuning | Edge, or PLC if small |
| Isolation Forest | Unsupervised, tree-based | Few assumptions, robust to scale | Score is hard to attribute to signals | Edge |
| One-class SVM | One-class | Flexible boundary | Sensitive to kernel and scaling, slow to train on large sets | Edge |
| Autoencoder (dense, convolutional, or recurrent) | Unsupervised, neural | Models nonlinear structure and waveforms | Needs more data, less transparent, needs drift management | Edge |
| Random forest / gradient boosting | Supervised | Strong fault classification with labels | Needs labeled failure examples | Edge |
| LSTM / temporal convolution forecasting | Unsupervised via prediction residual | Captures dynamics | Data-hungry, tuning effort | Edge or cloud |
| Survival or degradation regression | Prognosis | Gives RUL with uncertainty | Needs run-to-failure data | Edge or cloud |

**Isolation Forest score** for a sample $x$ in a set of $n$ samples:

$$s(x,n) = 2^{-E[h(x)]/c(n)}, \quad c(n) = 2H(n-1) - \frac{2(n-1)}{n}$$

where $h(x)$ is the path length to isolate $x$ in a random tree, and $H(i)$ is the harmonic number, approximated by $\ln(i) + 0.5772$. Scores close to 1 indicate anomalies.

**Autoencoder anomaly score** is the reconstruction error:

$$e(\mathbf{x}) = \left\|\mathbf{x} - g(f(\mathbf{x}))\right\|^2$$

with the alarm threshold $\tau$ set from a high quantile of $e$ on held-out normal data.

**Selecting a method:** begin with the simplest method that answers the question. A single-variable drift problem needs EWMA or CUSUM. A multi-signal relationship problem usually needs PCA first. Move to neural methods only when linear methods fail on held-out data, because their cost includes explanation difficulty and model maintenance.

---

### Training Pipeline (Offline)

#### Dataset Discipline

- Use **time-ordered splits** (train, then validation, then test). Random shuffling leaks near-duplicate samples across splits and overstates performance.
- Train on **verified-normal** data only for one-class models. Exclude data around known degradation, maintenance, commissioning, and warm-up.
- Keep a **fault test set** from real incidents, seeded faults, or simulation, and never use it for threshold tuning.
- Record the data range, feature code version, gating rules, and random seeds with every model.

#### Example: PCA Model Exported as PLC Constants

```python
import numpy as np
import pandas as pd
from sklearn.decomposition import PCA

FEATURES = ["stroke_time_s", "motor_current_rms_a", "supply_pressure_bar", "temp_c"]
N_COMPONENTS = 2

df = pd.read_parquet("baseline_execute_state.parquet")     # gated, verified-normal data only
X = df[FEATURES].to_numpy(dtype=np.float64)

# Time-ordered split: no shuffling
split = int(0.7 * len(X))
X_train, X_val = X[:split], X[split:]

mean = X_train.mean(axis=0)
scale = X_train.std(axis=0, ddof=1)
Z_train = (X_train - mean) / scale
Z_val = (X_val - mean) / scale

pca = PCA(n_components=N_COMPONENTS).fit(Z_train)
P = pca.components_.T                 # shape (p, a), columns are principal components
lam = pca.explained_variance_         # variance of each score

def scores(Z):
    T = Z @ P
    t2 = np.sum(T ** 2 / lam, axis=1)
    q = np.sum((Z - T @ P.T) ** 2, axis=1)
    return t2, q

t2_val, q_val = scores(Z_val)
T2_LIM = float(np.quantile(t2_val, 0.999))   # needs thousands of validation samples to be stable
Q_LIM = float(np.quantile(q_val, 0.999))

def arr1(a):
    return "[" + ", ".join(f"{v:.9g}" for v in a) + "]"

def arr2(m):                                  # row-major; check the target platform's initializer order
    return "[" + ", ".join(f"{v:.9g}" for v in m.flatten()) + "]"

print("GVL_Model : ST_PcaModel := (")
print(f"    aMean := {arr1(mean)},")
print(f"    aScale := {arr1(scale)},")
print(f"    aLoad := {arr2(P)},")
print(f"    aEigen := {arr1(lam)},")
print(f"    lrT2Lim := {T2_LIM:.9g},")
print(f"    lrQLim := {Q_LIM:.9g},")
print("    udiVersion := 1);")
```

Initializer syntax for two-dimensional array constants varies between PLC platforms. Generate the file for the target and verify one scored sample against the Python result before deployment.

#### Example: Isolation Forest for an Edge Node

```python
import numpy as np
import joblib
from sklearn.ensemble import IsolationForest
from sklearn.pipeline import Pipeline
from sklearn.preprocessing import StandardScaler

pipe = Pipeline([
    ("scaler", StandardScaler()),
    ("iforest", IsolationForest(n_estimators=200, random_state=42)),
])
pipe.fit(X_train)

# score_samples returns higher values for normal samples, so negate it
val_scores = -pipe.score_samples(X_val)
threshold = float(np.quantile(val_scores, 0.999))

joblib.dump({"model": pipe, "threshold": threshold, "features": FEATURES}, "iforest_v1.joblib")
```

Conversion to ONNX (for example with skl2onnx) lets the edge node run inference through ONNX Runtime without a Python scikit-learn environment. Support for a particular estimator depends on converter and runtime versions, so test conversion fidelity by comparing scores from both paths on the same samples [Unverified].

#### Threshold Selection

| Approach | Description | Caution |
| --- | --- | --- |
| Quantile of normal scores | Alarm above the 99.9th percentile of held-out normal data | Needs enough normal data; quantile estimates at 99.9% need thousands of samples |
| Mean plus k standard deviations of score | Simple | Scores are often skewed, so false-alarm rate differs from Gaussian expectations |
| Cost-based | Choose to minimize expected cost of misses versus false alarms | Requires realistic cost estimates |
| Per-regime thresholds | Separate threshold per recipe or speed band | More parameters to maintain |

---

### Implementation: Common Types and Interface

```iecst
TYPE E_HealthState :
(
    Normal              := 0,
    Suspect             := 1,   // early deviation, informational only
    MaintenanceRequired := 2,   // persistent deviation, plan maintenance
    OutOfSpecification  := 3,   // large deviation, review soon
    DiagUnavailable     := 9    // learning, gated, bad data, or AI service lost
) INT;
END_TYPE

TYPE ST_DiagAsset :
STRUCT
    sAssetId        : STRING[32];
    eHealth         : E_HealthState;
    lrScoreT2       : LREAL;
    lrScoreQ        : LREAL;
    nTopContributor : INT;       // index of the variable contributing most to Q
    lrHealthIndex   : LREAL;     // 0 (new) to 1 (failure threshold)
    lrRulDays       : LREAL;     // negative when not estimated
    udiModelVersion : UDINT;
    bModelValid     : BOOL;
    bAdvisory       : BOOL;
    bUnacked        : BOOL;
    dtLastUpdate    : DT;
END_STRUCT
END_TYPE
```

The four health states follow the intent of the NAMUR NE 107 diagnostic categories (failure, function check, out of specification, maintenance required). Mapping to those categories is an option when the plant uses them. Verify the current edition of the recommendation before adopting it.

Platform notes: comparison of enumerations with `<` and `>=` works on many runtimes because they are integer-based, but strongly typed platforms may need an explicit conversion. `LREAL` handling, array-in-input rules, and enum qualification (`E_HealthState.Normal` versus `Normal`) also vary.

---

### Implementation: Running Statistics for Baseline Learning

Baselines are learned during a qualified window and then **frozen**. Allowing the baseline to adapt continuously would let a slowly degrading asset become the new "normal".

```iecst
FUNCTION_BLOCK FB_RunningStats
VAR_INPUT
    bLearn   : BOOL;      // TRUE only during a qualified baseline window
    bSample  : BOOL;      // one-scan pulse for each new valid sample
    lrX      : LREAL;
    bReset   : BOOL;
END_VAR
VAR_OUTPUT
    udiCount : UDINT;
    lrMean   : LREAL;
    lrStdDev : LREAL;
END_VAR
VAR
    lrM2     : LREAL;
    lrDelta  : LREAL;
END_VAR

IF bReset THEN
    udiCount := 0;
    lrMean   := 0.0;
    lrM2     := 0.0;
    lrStdDev := 0.0;
ELSIF bLearn AND bSample THEN
    // Welford online algorithm: numerically stable single-pass mean and variance
    udiCount := udiCount + 1;
    lrDelta  := lrX - lrMean;
    lrMean   := lrMean + lrDelta / UDINT_TO_LREAL(udiCount);
    lrM2     := lrM2 + lrDelta * (lrX - lrMean);
    IF udiCount > 1 THEN
        lrStdDev := SQRT(lrM2 / UDINT_TO_LREAL(udiCount - 1));
    END_IF
END_IF
END_FUNCTION_BLOCK
```

Persist the frozen mean, standard deviation, count, and learning date in retentive memory or a recipe record, and require an authorized change to re-learn them.

---

### Implementation: EWMA and CUSUM Detector

```iecst
FUNCTION_BLOCK FB_EwmaCusum
VAR_INPUT
    bEnable     : BOOL;              // operating-condition gate
    bSample     : BOOL;              // one-scan pulse per new valid sample
    lrX         : LREAL;
    lrMean      : LREAL;             // frozen baseline mean
    lrSigma     : LREAL;             // frozen baseline standard deviation
    lrLambda    : LREAL := 0.2;
    lrL         : LREAL := 3.5;      // EWMA limit width, in sigma of the EWMA statistic
    lrKSigma    : LREAL := 0.5;      // CUSUM allowance, in baseline sigma
    lrHSigma    : LREAL := 8.0;      // CUSUM decision interval, in baseline sigma
    lrSigmaMin  : LREAL := 1.0E-6;   // guards against division by zero
    bReset      : BOOL;              // after corrective action or baseline change
END_VAR
VAR_OUTPUT
    lrZ         : LREAL;
    lrEwma      : LREAL;             // standardized units
    lrCusumHi   : LREAL;             // standardized units
    lrCusumLo   : LREAL;
    bEwmaAlarm  : BOOL;              // evaluated each sample, self-clearing
    bCusumAlarm : BOOL;              // latched until bReset
END_VAR
VAR
    lrSig       : LREAL;
    lrLimit     : LREAL;
END_VAR

lrSig   := MAX(lrSigma, lrSigmaMin);
lrLimit := lrL * SQRT(lrLambda / (2.0 - lrLambda));

IF bReset THEN
    lrEwma      := 0.0;
    lrCusumHi   := 0.0;
    lrCusumLo   := 0.0;
    bEwmaAlarm  := FALSE;
    bCusumAlarm := FALSE;
ELSIF bEnable AND bSample THEN
    lrZ       := (lrX - lrMean) / lrSig;
    lrEwma    := lrLambda * lrZ + (1.0 - lrLambda) * lrEwma;
    lrCusumHi := MAX(0.0, lrCusumHi + lrZ - lrKSigma);
    lrCusumLo := MAX(0.0, lrCusumLo - lrZ - lrKSigma);
    bEwmaAlarm := ABS(lrEwma) > lrLimit;
    IF (lrCusumHi > lrHSigma) OR (lrCusumLo > lrHSigma) THEN
        bCusumAlarm := TRUE;
    END_IF
END_IF
// When bEnable is FALSE the state is held, so a gated-out period neither raises nor clears alarms.
END_FUNCTION_BLOCK
```

---

### Implementation: Windowed Feature Extraction

Features such as RMS and crest factor are computed over tumbling windows of samples and delivered as one record per window.

```iecst
FUNCTION_BLOCK FB_WindowFeatures
VAR_INPUT
    bSample      : BOOL;             // one-scan pulse per new sample
    lrX          : LREAL;
    uiWindow     : UINT := 100;      // samples per window
    bReset       : BOOL;
END_VAR
VAR_OUTPUT
    bNewFeatures : BOOL;             // one-scan pulse when a window completes
    lrMean       : LREAL;
    lrStd        : LREAL;
    lrRms        : LREAL;
    lrPeak       : LREAL;
    lrCrest      : LREAL;
END_VAR
VAR
    uiN          : UINT;
    lrSum        : LREAL;
    lrSumSq      : LREAL;
    lrMaxAbs     : LREAL;
END_VAR

bNewFeatures := FALSE;

IF bReset THEN
    uiN := 0; lrSum := 0.0; lrSumSq := 0.0; lrMaxAbs := 0.0;
ELSIF bSample THEN
    uiN      := uiN + 1;
    lrSum    := lrSum + lrX;
    lrSumSq  := lrSumSq + lrX * lrX;
    lrMaxAbs := MAX(lrMaxAbs, ABS(lrX));

    IF uiN >= uiWindow THEN
        lrMean := lrSum / UINT_TO_LREAL(uiN);
        lrRms  := SQRT(lrSumSq / UINT_TO_LREAL(uiN));
        lrStd  := SQRT(MAX(0.0, lrSumSq / UINT_TO_LREAL(uiN) - lrMean * lrMean));
        lrPeak := lrMaxAbs;
        IF lrRms > 1.0E-9 THEN
            lrCrest := lrPeak / lrRms;
        ELSE
            lrCrest := 0.0;
        END_IF
        bNewFeatures := TRUE;
        uiN := 0; lrSum := 0.0; lrSumSq := 0.0; lrMaxAbs := 0.0;
    END_IF
END_IF
END_FUNCTION_BLOCK
```

The crest factor is peak divided by RMS. It rises when impulsive events appear in a signal before the RMS changes much, which is why it is a classic early indicator for rolling-element faults when measured on suitable high-rate vibration data.

---

### Implementation: PCA Scoring with Contribution Analysis

```iecst
TYPE ST_PcaModel :
STRUCT
    aMean      : ARRAY[1..4] OF LREAL;
    aScale     : ARRAY[1..4] OF LREAL;        // training standard deviations, never zero
    aLoad      : ARRAY[1..4, 1..2] OF LREAL;  // loadings, columns are principal components
    aEigen     : ARRAY[1..2] OF LREAL;        // variance of each score
    lrT2Lim    : LREAL;
    lrQLim     : LREAL;
    udiVersion : UDINT;
END_STRUCT
END_TYPE

FUNCTION_BLOCK FB_PcaScore
VAR_INPUT
    aX            : ARRAY[1..4] OF LREAL;
    bValid        : BOOL;                     // inputs good and operating condition valid
END_VAR
VAR_IN_OUT
    stModel       : ST_PcaModel;
END_VAR
VAR_OUTPUT
    lrT2          : LREAL;
    lrQ           : LREAL;
    nTopVar       : INT;                      // variable with the largest residual
    lrTopShare    : LREAL;                    // its share of Q, 0 to 1
    bT2Alarm      : BOOL;
    bQAlarm       : BOOL;
    bResultValid  : BOOL;
END_VAR
VAR
    aZ            : ARRAY[1..4] OF LREAL;
    aXhat         : ARRAY[1..4] OF LREAL;
    aT            : ARRAY[1..2] OF LREAL;
    i, j          : INT;
    lrRes2        : LREAL;
    lrMax         : LREAL;
END_VAR

bResultValid := bValid;
IF NOT bValid THEN
    bT2Alarm := FALSE;
    bQAlarm  := FALSE;
    RETURN;
END_IF

FOR i := 1 TO 4 DO
    aZ[i]    := (aX[i] - stModel.aMean[i]) / stModel.aScale[i];
    aXhat[i] := 0.0;
END_FOR

lrT2 := 0.0;
FOR j := 1 TO 2 DO
    aT[j] := 0.0;
    FOR i := 1 TO 4 DO
        aT[j] := aT[j] + stModel.aLoad[i, j] * aZ[i];
    END_FOR
    lrT2 := lrT2 + (aT[j] * aT[j]) / stModel.aEigen[j];
END_FOR

lrQ := 0.0;
lrMax := -1.0;
nTopVar := 0;
FOR i := 1 TO 4 DO
    FOR j := 1 TO 2 DO
        aXhat[i] := aXhat[i] + stModel.aLoad[i, j] * aT[j];
    END_FOR
    lrRes2 := (aZ[i] - aXhat[i]) * (aZ[i] - aXhat[i]);
    lrQ    := lrQ + lrRes2;
    IF lrRes2 > lrMax THEN
        lrMax   := lrRes2;
        nTopVar := i;
    END_IF
END_FOR

IF lrQ > 1.0E-12 THEN
    lrTopShare := lrMax / lrQ;
ELSE
    lrTopShare := 0.0;
END_IF

bT2Alarm := lrT2 > stModel.lrT2Lim;
bQAlarm  := lrQ  > stModel.lrQLim;
END_FUNCTION_BLOCK
```

**Example**

Four standardized process variables and a two-component model (illustrative numbers). The scores are $\mathbf{t} = (1.2,\ -0.8)$ with score variances $\lambda = (1.5,\ 0.6)$, and the residuals of the four variables are $(0.1,\ 0.1,\ -0.1,\ 2.1)$.

$$T^2 = \frac{1.2^2}{1.5} + \frac{0.8^2}{0.6} = 0.96 + 1.067 = 2.03$$



$$Q = 0.1^2 + 0.1^2 + 0.1^2 + 2.1^2 = 4.44, \quad \text{share of variable 4} = \frac{4.41}{4.44} \approx 0.993$$

**Output**

```plaintext
T2 = 2.03   (within limit: magnitude is normal)
Q  = 4.44   (above a typical limit: relationship between variables has broken)
Top contributor: variable 4 (temperature), 99.3 % of Q
Operator hint: temperature deviates from its normal relationship to the other signals
```

The model is cheap enough for a low-priority task, but measure the real execution time on the target CPU. Array parameters as inputs and `LREAL` support differ between platforms.

---

### Implementation: Health Supervisor

The supervisor converts raw detector outputs into a stable, persistent, acknowledgeable status. It owns the *timing and latching* policy so that the detectors can stay simple.

```iecst
FUNCTION_BLOCK FB_HealthSupervisor
VAR_INPUT
    bValid        : BOOL;               // gate, baseline, and data-quality all OK
    bSuspectCond  : BOOL;               // for example EWMA alarm or T2 above limit
    bPersistCond  : BOOL;               // for example CUSUM alarm or Q above limit
    bSevereCond   : BOOL;               // for example Q above three times its limit
    tSuspect      : TIME := T#30S;
    tPersist      : TIME := T#5M;
    tSevere       : TIME := T#1M;
    tClear        : TIME := T#10M;
    bAck          : BOOL;
    bReset        : BOOL;               // after corrective action
END_VAR
VAR_OUTPUT
    eHealth       : E_HealthState := E_HealthState.DiagUnavailable;
    bAdvisory     : BOOL;               // advisory alarm, never an interlock
    bUnacked      : BOOL;
END_VAR
VAR
    tonS, tonP, tonV, tonClr : TON;
    eLatched      : E_HealthState := E_HealthState.Normal;
    rtAdvisory    : R_TRIG;
END_VAR

tonS(IN := bValid AND bSuspectCond, PT := tSuspect);
tonP(IN := bValid AND bPersistCond, PT := tPersist);
tonV(IN := bValid AND bSevereCond,  PT := tSevere);
tonClr(IN := bValid AND NOT bSuspectCond AND NOT bPersistCond AND NOT bSevereCond, PT := tClear);

// De-escalation: Suspect clears itself after a clean period; higher states need an explicit reset
IF bReset THEN
    eLatched := E_HealthState.Normal;
ELSIF tonClr.Q AND (eLatched = E_HealthState.Suspect) THEN
    eLatched := E_HealthState.Normal;
END_IF

// Escalation
IF tonV.Q AND (eLatched < E_HealthState.OutOfSpecification) THEN
    eLatched := E_HealthState.OutOfSpecification;
ELSIF tonP.Q AND (eLatched < E_HealthState.MaintenanceRequired) THEN
    eLatched := E_HealthState.MaintenanceRequired;
ELSIF tonS.Q AND (eLatched < E_HealthState.Suspect) THEN
    eLatched := E_HealthState.Suspect;
END_IF

IF bValid THEN
    eHealth := eLatched;
ELSE
    eHealth := E_HealthState.DiagUnavailable;
END_IF

bAdvisory := bValid AND (eLatched >= E_HealthState.MaintenanceRequired);
rtAdvisory(CLK := bAdvisory);
IF rtAdvisory.Q THEN
    bUnacked := TRUE;
END_IF
IF bAck THEN
    bUnacked := FALSE;
END_IF
END_FUNCTION_BLOCK
```

```mermaid
stateDiagram-v2
    [*] --> DiagUnavailable
    DiagUnavailable --> Normal : Valid data and baseline loaded
    Normal --> Suspect : Suspect condition persists
    Suspect --> Normal : Clean period elapsed
    Normal --> MaintenanceRequired : Persistent condition
    Suspect --> MaintenanceRequired : Persistent condition
    MaintenanceRequired --> OutOfSpecification : Severe condition persists
    MaintenanceRequired --> Normal : Reset after corrective action
    OutOfSpecification --> Normal : Reset after corrective action
    Normal --> DiagUnavailable : Invalid data or AI service lost
```

The diagram shows the principal transitions. From any state, loss of valid data moves the output to DiagUnavailable while the latched severity is retained internally.

---

### Implementation: Integration with the Machine Program

```iecst
PROGRAM PRG_Diagnostics_Cylinder
VAR
    fbStats      : FB_RunningStats;
    fbDetect     : FB_EwmaCusum;
    fbHealth     : FB_HealthSupervisor;
    tonStroke    : TON;
    rtSensor     : R_TRIG;
    bNewSample   : BOOL;
    lrStroke_s   : LREAL;
    bGate        : BOOL;
    bLearnWindow : BOOL;
END_VAR

// ---- 1. Measure stroke time: command active until the end-position sensor is reached ----
tonStroke(IN := GVL_Machine.bCylExtCmd, PT := T#30S);
rtSensor(CLK := GVL_Machine.bCylExtSensor);
bNewSample := rtSensor.Q AND GVL_Machine.bCylExtCmd;
IF bNewSample THEN
    // TIME is millisecond-based on most platforms; verify the conversion on the target
    lrStroke_s := TIME_TO_LREAL(tonStroke.ET) / 1000.0;
END_IF

// ---- 2. Operating-condition gate ----
bGate := GVL_PackML.eState = E_PackMLState.Execute
         AND GVL_Machine.bSupplyPressureOK
         AND GVL_Machine.bRecipeStable
         AND NOT GVL_Machine.bSensorFault;

// ---- 3. Baseline learning (only when explicitly enabled by an authorized user) ----
fbStats(bLearn := bLearnWindow AND bGate, bSample := bNewSample AND bGate,
        lrX := lrStroke_s, bReset := GVL_Diag.bBaselineReset);

// ---- 4. Detection with frozen baseline ----
fbDetect(bEnable := bGate AND NOT bLearnWindow AND (GVL_Diag.udiBaselineCount >= 500),
         bSample := bNewSample, lrX := lrStroke_s,
         lrMean := GVL_Diag.lrBaseMean, lrSigma := GVL_Diag.lrBaseSigma,
         bReset := GVL_Diag.bDetectorReset);

// ---- 5. Supervision: advisory status only ----
fbHealth(bValid := bGate AND NOT bLearnWindow AND (GVL_Diag.udiBaselineCount >= 500),
         bSuspectCond := fbDetect.bEwmaAlarm,
         bPersistCond := fbDetect.bCusumAlarm,
         bSevereCond  := fbDetect.bCusumAlarm AND (fbDetect.lrCusumHi > 2.0 * 8.0),
         bAck := GVL_HMI.bDiagAck, bReset := GVL_HMI.bDiagReset);

GVL_Diag.stCyl1.eHealth  := fbHealth.eHealth;
GVL_Diag.stCyl1.bAdvisory := fbHealth.bAdvisory;
GVL_Diag.stCyl1.bUnacked := fbHealth.bUnacked;
// No write to any output, interlock, or sequence permissive occurs anywhere in this program.
```

The measured stroke time is quantized to the task period. A 10 ms task cannot resolve changes much smaller than 10 ms, so check that the quantization step is small compared with the baseline sigma.

#### External Service Supervision

```iecst
FUNCTION_BLOCK FB_AiHeartbeatMonitor
VAR_INPUT
    bHeartbeat : BOOL;                 // toggled periodically by the edge service
    tTimeout   : TIME := T#10S;
END_VAR
VAR_OUTPUT
    bAlive     : BOOL;
END_VAR
VAR
    bPrev      : BOOL;
    bChanged   : BOOL;
    tonDog     : TON;
END_VAR

bChanged := bHeartbeat XOR bPrev;
bPrev    := bHeartbeat;
tonDog(IN := NOT bChanged, PT := tTimeout);   // the timer restarts on every heartbeat change
bAlive   := NOT tonDog.Q;
END_FUNCTION_BLOCK
```

When `bAlive` is FALSE, results from the edge service are marked **DiagUnavailable**. They are never shown as Normal, and the control program is unaffected.

---

### Diagnosis: From Detection to Cause

An anomaly flag becomes useful when it points toward a cause.

#### Layered Approach

1. **Contribution analysis.** Show which variables drive $Q$ or $T^2$.
2. **Symptom-cause rules.** Maintain a table that maps symptom patterns to probable causes and recommended checks.
3. **Supervised classifiers.** Where enough labeled fault history exists, train a classifier and report class probabilities, not just a class.
4. **Simulation-assisted fault data.** A process or machine simulation can generate labeled fault examples (stuck valve, drifting sensor, degraded seal) that rarely occur in real data. Models trained on such data must be validated against real faults, because simulated behavior differs from real behavior.

#### Example Symptom-Cause Matrix (Centrifugal Pump)

| Power vs flow | Discharge pressure | Vibration | Suction pressure | Probable Cause | Suggested Check |
| --- | --- | --- | --- | --- | --- |
| High power, low flow | Low | Normal | Normal | Impeller wear or internal recirculation | Compare to reference pump curve, inspect clearances |
| Low power, low flow | Normal | Rising, broadband | Low | Cavitation or restricted suction | Check suction strainer, NPSH margin |
| High power, low flow | High | Normal | Normal | Downstream blockage or closed valve | Verify valve positions, check line |
| Normal | Normal | Rising at running-speed multiples | Normal | Imbalance or misalignment | Vibration analysis, alignment check |

The matrix is a teaching example. A real asset needs its own failure-mode analysis (FMEA) as the source of the symptom list.

#### Control-Loop Performance Monitoring

Simple rules often outperform ML for control loops:

| Indicator | Computation | Interpretation |
| --- | --- | --- |
| Output saturation time | Fraction of time the output is at limits | Loop cannot do its job, wrong sizing or setpoint |
| Oscillation index | Count of sign changes of error with amplitude above a band | Aggressive tuning, stiction, or limit cycle |
| Valve travel | Cumulative movement per hour | Excess wear from noise-driven movement |
| Time in manual | Fraction of time not in Auto | Operators have lost confidence in the loop |

---

### Prognosis and Remaining Useful Life

Define a **health index** $H$ that increases with degradation, for example a normalized, smoothed combination of key features, with $H = 1$ at the failure or maintenance threshold. With a recent trend slope $\dot{H}$:

$$RUL \approx \frac{H_{fail} - H_{now}}{\dot{H}}$$

**Example**

A bearing health index is 0.62 and rising at 0.012 per day. With $H_{fail} = 1.0$:

$$RUL \approx \frac{1.0 - 0.62}{0.012} \approx 31.7\ \text{days}$$

**Output**

```plaintext
Health index        : 0.62
Trend               : +0.012 per day
Estimated RUL       : about 32 days (point estimate)
Plan maintenance in : the next planned stop within about 3 weeks, pending confirmation
```

Cautions:

- Degradation is often nonlinear and accelerates near failure, so a linear extrapolation is optimistic [Inference].
- Report RUL as a range or with an uncertainty band. A single number invites false precision.
- Operating conditions change the degradation rate, so recalculate after load or speed changes.

---

### Evaluation

#### Event-Based Metrics

Sample-level accuracy is misleading because anomalies are rare. Evaluate at the **event** level:

$$Precision = \frac{TP}{TP+FP}, \quad Recall = \frac{TP}{TP+FN}, \quad F_1 = \frac{2TP}{2TP+FP+FN}$$

Report the following for each asset class:

- False alarms per asset per month.
- Detection lead time (time from first alarm to failure or maintenance event).
- Fraction of events with a correct top-contributor attribution.
- Availability of diagnostics (fraction of time the status is not DiagUnavailable).

**Example**

Over six months on one line, 12 genuine degradation events occurred. The system alerted on 10 of them and raised 4 additional alerts that maintenance judged to be false.

$$Precision = \frac{10}{14} = 0.714, \quad Recall = \frac{10}{12} = 0.833, \quad F_1 = \frac{20}{26} = 0.769$$

**Output**

```plaintext
Precision : 71.4 %
Recall    : 83.3 %
F1        : 0.769
False alarms : 4 in 6 months (about 0.7 per month for the line)
```

#### Drift Monitoring

The population stability index compares the live distribution of a feature with its training distribution across bins:

$$PSI = \sum_{i}\left(a_i - e_i\right)\ln\frac{a_i}{e_i}$$

where $a_i$ and $e_i$ are the actual and expected fractions in bin $i$. Common rules of thumb treat values above about 0.1 as a shift worth examining and above about 0.25 as a major shift [Inference: conventions vary by industry and use case]. Drift can be legitimate (new product) or a symptom (wear). The response differs: retrain for the former, investigate for the latter.

---

### Alarm Integration and Human Factors

- Anomaly outputs are **advisory alarms** with the lowest priority class unless a consequence analysis justifies more.
- Apply ISA-18.2 style rationalization: each alarm needs a defined operator action, a response time, and a consequence. A "model says unusual" alarm without an action is noise.
- Use hysteresis, persistence, and shelving. Allow operators to shelve or out-of-service a model with an audit trail, rather than learning to ignore it.
- Track total alarm rate. A commonly cited long-term benchmark is about one alarm per ten minutes per operator, with materially higher rates considered difficult to manage [Unverified: check current EEMUA 191 and ISA-18.2 guidance].
- Display *why*: the top contributing signals, their recent trend, their normal range, and the suggested first check.
- Show **confidence and state**: Normal, Suspect, DiagUnavailable. Never collapse "no data" into "healthy".

---

### Generative AI and Retrieval for Maintenance Support

Large language models can help staff interpret alarms, find procedures, and draft work orders, but they behave differently from the deterministic components above.

| Use | Pattern | Guardrails |
| --- | --- | --- |
| Alarm troubleshooting assistant | Retrieval over manuals, past work orders, and alarm rationalization records, then answer with citations | Show source passages; label output as suggestion; never auto-execute |
| Work-order drafting | Summarize the anomaly context and top contributors into a draft | Human review before submission |
| Natural-language query of historian | Translate questions to queries | Read-only credentials; show the generated query |
| Code and documentation assistance | Draft ST blocks, comments, test cases | Code review, simulation testing, and version control; never deploy generated code unreviewed |

Key risks: fabricated procedures or part numbers, non-deterministic output, leakage of proprietary data to external services, and prompt injection through documents or tags. Run retrieval systems with **read-only** access to plant data and keep them outside the control path entirely.

---

### Governance, Safety, and Security

#### Safety Separation

- Safety functions are designed to functional-safety standards (for example IEC 61508, ISO 13849-1, IEC 62061) using deterministic, verifiable logic. Reliance on a learned model for a safety function is not appropriate under the usual verification and validation expectations. Guidance on AI in functional-safety contexts exists in ISO/IEC TR 5469, which should be reviewed for the current edition and scope [Unverified].
- Diagnostic outputs may *inform* a human decision to stop, inspect, or maintain. They must not be wired into permissives, interlocks, or e-stop circuits.
- Failure modes of the AI stack (service down, network lost, model corrupted, clock skew) must all resolve to "diagnostics unavailable", with the plant running as it would without AI.

#### Model Change Control

| Control | Practice |
| --- | --- |
| Versioning | Model version, feature code version, and training data range stored with each deployed model and reported in tags |
| Integrity | Signed model artifacts with hash verification before loading |
| Approval | Management-of-change record for baseline updates, threshold changes, and model replacement |
| Rollback | Previous model retained and restorable |
| Audit | Log who changed thresholds, shelved alerts, or reset latched states, and when |

In regulated industries, validation and record-keeping requirements (for example computerized-system validation expectations) apply to diagnostics that influence quality decisions. Check applicable regulations for the product and site.

#### Cybersecurity

- Follow IEC 62443 concepts: zones and conduits, least privilege, and minimal inbound paths to controllers.
- Prefer outbound-initiated or one-way data flows from the control network to the analytics network. Use a read-only OPC UA user for analytics.
- Authenticate and encrypt OPC UA and MQTT connections, and keep certificates and credentials in managed stores.
- Treat the model file as executable content. A tampered model can suppress alarms or create false ones.

---

### Validation and Commissioning Plan

| Phase | Activity | Exit Criterion |
| --- | --- | --- |
| 1. Data audit | Verify timestamps, quality flags, gating tags, and sample rate | Gap rate and clock error within agreed limits |
| 2. Baseline | Learn baseline during qualified production; freeze | Baseline sample count and stability criterion met |
| 3. Replay | Replay historical data, including known incidents | Detected events and false-alarm rate meet target |
| 4. Seeded-fault test | Create safe, reversible faults (reduced supply pressure, added load, a partially restricted line) with maintenance approval | Detection within defined lead time, correct top contributor |
| 5. Shadow mode | Run for several weeks with outputs visible only to engineers | False alarms per month within target |
| 6. Release | Enable advisory alarms with rationalization records | Sign-off and training complete |
| 7. Operation | Track alarm quality, drift, and maintenance feedback | Quarterly review with documented decisions |

| ID | Test | Expected Result |
| --- | --- | --- |
| T1 | Run with the AI service stopped | Control behavior unchanged; status DiagUnavailable within the heartbeat timeout |
| T2 | Force a bad quality flag on a monitored input | Gate closes; status DiagUnavailable; detector state held |
| T3 | Change recipe without switching baseline | No sustained false advisory; regime logic selects the correct baseline |
| T4 | Inject a step shift of 1 sigma | Detection within the designed number of samples |
| T5 | Inject a single outlier of 5 sigma | No persistent advisory (persistence logic suppresses it) |
| T6 | Perform maintenance and reset | Latched state clears only after the authorized reset |
| T7 | Power cycle the PLC | Frozen baseline reloads from retentive storage; detector restarts cleanly |
| T8 | Load a model with a bad hash | Model rejected; previous model retained; alarm raised |
| T9 | Compare PLC-computed scores to offline Python scores for 100 samples | Differences below the numeric tolerance |
| T10 | Measure diagnostics task execution time at worst-case load | Within the task budget; no control-task jitter increase |

---

### Common Pitfalls

- **Training on contaminated "normal" data.** Degraded, warm-up, or maintenance-period data teaches the model to accept the very faults it should detect.
- **No operating-regime gating.** Recipe, speed, and load changes are the leading source of false alarms.
- **Adaptive baselines.** A baseline that keeps adapting follows slow degradation and never alarms. Freeze baselines and re-learn under change control.
- **Per-sample thresholds at high sample rates.** Without aggregation or persistence, false alarms scale with sample rate.
- **Evaluating on shuffled data.** Leakage between train and test makes the model look better than it will be in production.
- **Aliasing.** Analyzing vibration or current harmonics from a slow PLC task produces misleading results.
- **Showing a bare score.** Operators ignore alarms they cannot interpret, so provide contributing signals and a suggested check.
- **Treating absence of data as health.** Unavailable diagnostics must display as unavailable.
- **Running heavy computation in the control task.** Inference and feature extraction belong in a low-priority task or on an edge node.
- **Ignoring maintenance feedback.** Without maintenance outcomes the system cannot learn which alerts were real.
- **No retirement criteria.** A model that no longer performs should be shelved or removed under change control.
- **Over-trusting generative assistants.** Treat their output as an unreviewed suggestion that needs source citations and human confirmation.

---

### Implementation Roadmap

| Step | Deliverable |
| --- | --- |
| 1 | Asset criticality ranking and failure-mode list |
| 2 | Signal and context tag list, sampling plan, and time synchronization |
| 3 | Deterministic diagnostics (plausibility, timeouts, cycle-time limits) |
| 4 | Gated feature logging to a historian with labels from maintenance records |
| 5 | Statistical detectors in the PLC (EWMA, CUSUM) on the highest-value signals |
| 6 | Multivariate model (PCA) with contribution display |
| 7 | Edge inference for waveform or nonlinear problems that justify it |
| 8 | Health supervisor, alarm rationalization, and HMI faceplates |
| 9 | Shadow mode, validation, and change-control procedures |
| 10 | Feedback loop from work orders to labels, drift monitoring, and periodic review |

---

**Conclusion**

AI-assisted diagnostics works best as a layered, conservative system. Deterministic checks, statistical charts, and multivariate models in the PLC provide transparent early warning at low cost. Edge-based machine learning adds capability for waveform and nonlinear problems when simpler methods fall short. Success depends less on algorithm choice than on data quality, operating-regime gating, false-alarm engineering, explainable output, and disciplined change control. Diagnostics outputs stay advisory and separate from the control and safety layers, so a failure of the AI stack leaves plant operation unchanged and clearly labeled as "diagnostics unavailable".

**Related Topics**

- Condition monitoring standards (ISO 13374 data-processing architecture and ISO 17359 guidelines) and vibration severity standards
- NAMUR NE 107 diagnostic status signaling and mapping to PLC and HMI conventions
- ISA-18.2 alarm management and alarm rationalization for advisory alarms
- Control loop performance monitoring and valve stiction diagnosis
- Digital twins and simulation-generated fault datasets
- Edge computing for industrial automation (ONNX Runtime, containerized inference, OPC UA and MQTT gateways)
- MLOps for industrial systems (model registries, signing, shadow deployment, rollback)
- Predictive maintenance integration with CMMS and spare-parts planning
- Time-series databases, data modeling, and Sparkplug B or OPC UA information models
- Functional safety and AI (IEC 61508, ISO 13849, ISO/IEC TR 5469)
- IEC 62443 cybersecurity for analytics and AI components
- Large language model assistants for troubleshooting, retrieval over technical documentation, and code review
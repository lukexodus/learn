## Machine Learning Workflow and Problem Framing


### Overview

**Key Points**

- A **machine learning (ML) workflow** is the end-to-end, iterative process that turns a business or engineering need into a deployed, monitored model: problem framing, data collection and contextualization, exploration, feature engineering, modeling, evaluation, deployment, monitoring, and retraining.
- **Problem framing** is the translation of a vague operational goal ("reduce unplanned downtime") into a precise, testable ML task with a defined target, prediction horizon, data available at decision time, evaluation metric, and an action that follows from the prediction.
- In Cyber-Physical Systems (CPS) and Industry 4.0, ML models are coupled to physical processes. Errors have physical, safety, quality, and cost consequences, data is time-dependent and non-stationary, failures are rare, and labels are often delayed, noisy, or missing.
- Most failures of industrial ML projects originate in framing, data, and deployment (leakage, wrong target, unusable output, drift), not in algorithm choice [Inference].
- ML advises, ranks, or predicts. Hard real-time control and safety functions remain in deterministic control systems (PLC, safety PLC, certified safety functions), and ML outputs reach them only through validated, bounded interfaces.

| Term | Definition |
| --- | --- |
| Model | A parameterized function $f_\theta$ mapping inputs to predictions, fitted to data |
| Feature | An input variable (raw or derived) used by the model |
| Label / target | The quantity the model is trained to predict |
| Training / validation / test set | Data used to fit, tune, and finally assess the model, respectively |
| Generalization | Performance on unseen data drawn from the deployment distribution |
| Data leakage | Use of information at training time that would not be available at prediction time |
| Prediction horizon | How far ahead a prediction refers (for example, failure within 24 hours) |
| Decision time | The moment at which a prediction is made and an action can be taken |
| Concept drift / data drift | Change in the relationship between inputs and target / in the input distribution |
| MLOps | Practices for versioning, deploying, monitoring, and retraining ML systems |

### Learning Paradigms and Task Types

| Paradigm | Learns From | Typical CPS Task | Example |
| --- | --- | --- | --- |
| Supervised | Labeled examples $(x, y)$ | Classification, regression | Predict remaining useful life; classify defect type |
| Unsupervised | Unlabeled data | Clustering, dimensionality reduction, anomaly detection | Group operating regimes; detect abnormal vibration |
| Semi-supervised | Few labels plus many unlabeled | Fault detection with scarce failures | One-class models trained on normal data |
| Self-supervised | Labels derived from data structure | Representation learning on sensor streams | Forecast-masking pretraining |
| Reinforcement learning | Reward from interaction | Control policy optimization, scheduling | Energy-optimal HVAC set-point policy, usually trained in simulation |
| Physics-informed / hybrid | Data plus physical equations | Soft sensors, digital twin calibration | Residual learning on top of a first-principles model |

**Common industrial problem types**

| Problem Type | Output | Metric Family | Industrial Example |
| --- | --- | --- | --- |
| Binary classification | Class probability | Precision, recall, PR-AUC | Will the bearing fail within 7 days? |
| Multiclass classification | Class label | Macro-F1, confusion matrix | Fault type identification |
| Regression | Continuous value | MAE, RMSE, quantile loss | Predict product viscosity (soft sensor) |
| Time-series forecasting | Future values | MAE, MAPE/sMAPE, MASE, interval coverage | Energy demand, throughput |
| Anomaly detection | Anomaly score | Precision at alert budget, event-level recall | Unusual vibration signature |
| Survival / RUL | Time to event distribution | C-index, MAE of RUL, calibration | Remaining useful life of a tool |
| Segmentation / detection (vision) | Mask or boxes | IoU, mAP | Surface defect localization |
| Ranking / recommendation | Ordered list | NDCG, top-k precision | Prioritize maintenance work orders |
| Optimization / control | Action or set-point | Reward, cost, constraint violations | Process parameter recommendation |

### The End-to-End ML Workflow

```mermaid
flowchart TD
    A["1. Business and engineering goal"] --> B["2. Problem framing: target, horizon, action, metric"]
    B --> C["3. Data audit and collection"]
    C --> D["4. Contextualization and labeling"]
    D --> E["5. Exploratory data analysis"]
    E --> F["6. Preprocessing and feature engineering"]
    F --> G["7. Data splitting strategy"]
    G --> H["8. Baseline and model development"]
    H --> I["9. Evaluation and error analysis"]
    I --> J{"Meets acceptance criteria?"}
    J -- No --> K["Revisit framing, data, features, or model"]
    K --> B
    J -- Yes --> L["10. Validation in shadow mode"]
    L --> M["11. Deployment: edge, plant server, or cloud"]
    M --> N["12. Monitoring: data, model, business KPIs"]
    N --> O{"Drift or degradation?"}
    O -- Yes --> P["Retrain, recalibrate, or retire"]
    P --> H
    O -- No --> N
```

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 800 330" width="800" height="330" font-family="sans-serif" font-size="12">
<title>ML Workflow Lifecycle Phases (svg_diagram)</title>
<text x="400" y="20" text-anchor="middle" font-size="15" font-weight="bold" fill="currentColor">ML Workflow Lifecycle Phases (svg_diagram)</text>
<rect x="20" y="40" width="170" height="90" rx="6" fill="#3b82c4" fill-opacity="0.18" stroke="#3b82c4" />
<text x="105" y="64" text-anchor="middle" font-weight="bold" fill="currentColor">Frame</text>
<text x="105" y="86" text-anchor="middle" fill="currentColor">Goal · target · horizon</text>
<text x="105" y="104" text-anchor="middle" fill="currentColor">action · metric · risk</text>
<rect x="215" y="40" width="170" height="90" rx="6" fill="#8a5cc4" fill-opacity="0.18" stroke="#8a5cc4" />
<text x="300" y="64" text-anchor="middle" font-weight="bold" fill="currentColor">Data</text>
<text x="300" y="86" text-anchor="middle" fill="currentColor">Collect · contextualize</text>
<text x="300" y="104" text-anchor="middle" fill="currentColor">label · explore · features</text>
<rect x="410" y="40" width="170" height="90" rx="6" fill="#e08a1e" fill-opacity="0.18" stroke="#e08a1e" />
<text x="495" y="64" text-anchor="middle" font-weight="bold" fill="currentColor">Model</text>
<text x="495" y="86" text-anchor="middle" fill="currentColor">Baseline · train · tune</text>
<text x="495" y="104" text-anchor="middle" fill="currentColor">evaluate · explain</text>
<rect x="605" y="40" width="175" height="90" rx="6" fill="#2e9e6b" fill-opacity="0.18" stroke="#2e9e6b" />
<text x="692" y="64" text-anchor="middle" font-weight="bold" fill="currentColor">Operate</text>
<text x="692" y="86" text-anchor="middle" fill="currentColor">Deploy · monitor</text>
<text x="692" y="104" text-anchor="middle" fill="currentColor">retrain · govern</text>
<g stroke="currentColor" stroke-width="1.5" fill="none" marker-end="url(#arrMl)">
<line x1="190" y1="85" x2="215" y2="85" />
<line x1="385" y1="85" x2="410" y2="85" />
<line x1="580" y1="85" x2="605" y2="85" />
<path d="M 692 130 L 692 190 L 105 190 L 105 134" />
</g>
<text x="400" y="182" text-anchor="middle" font-size="11" fill="currentColor">Feedback loop: monitoring results trigger reframing, new data, or retraining</text>
<rect x="20" y="215" width="760" height="90" rx="6" fill="#808080" fill-opacity="0.12" stroke="#808080" />
<text x="32" y="238" font-weight="bold" fill="currentColor">Cross-cutting concerns</text>
<text x="32" y="262" fill="currentColor">Versioning of data, code, and models · Reproducibility · Domain expert review</text>
<text x="32" y="284" fill="currentColor">Safety and risk assessment · Security · Documentation · Regulatory traceability</text>
</svg>

Common process frameworks are **CRISP-DM** (Business Understanding, Data Understanding, Data Preparation, Modeling, Evaluation, Deployment), its extension **CRISP-ML(Q)** (adds monitoring and maintenance with quality assurance), and Google-style **MLOps** maturity levels (manual, automated training pipeline, automated CI/CD of pipelines). The loop is **iterative**: each stage routinely sends findings back to earlier ones.

### Problem Framing

#### Step 1: Start from the Decision, Not the Algorithm

A useful ML system changes a decision. Write down:

1. **Who** acts on the output (operator, maintenance planner, process engineer, an automated system)?
2. **What action** follows each possible output (inspect, reschedule, adjust a set-point, stop the line)?
3. **When** must the output be available (decision time), and how long does the action take (lead time)?
4. **What is the cost** of a missed event (false negative) versus a false alarm (false positive)?
5. **What is the baseline** (current rule, expert judgment, fixed schedule) the model must beat?

If no action follows from the prediction, or the lead time is shorter than the action duration, the model has no value regardless of accuracy.

#### Step 2: Define the Target Precisely

A target definition must state the **entity**, **event**, **time window**, and **label source**.

| Vague Goal | Precise Target |
| --- | --- |
| "Predict failures" | For each pump-day at 06:00, label 1 if a corrective work order with failure code in set F is opened for that pump within the next 72 hours, else 0 |
| "Detect bad parts" | For each part leaving station 4, label 1 if it fails any final-inspection check in the next 24 hours |
| "Forecast energy" | Mean active power of line 2 in each 15-minute interval, 4 hours ahead |
| "Find anomalies" | Flag intervals in which the vibration spectrum deviates from the normal-regime baseline; evaluated against maintenance-confirmed incidents |

**Prediction setup for event forecasting.** At decision time $t$, with observation window $[t - W_{obs}, t]$, a gap (lead time) $G$, and a prediction window $[t + G, t + G + W_{pred}]$:

$$y_t = \mathbb{1}\left[\exists\, \text{event in } (t + G,\; t + G + W_{pred}]\right]$$

Features may use only data with timestamps $\le t$. Choosing $G$ small makes the task easy but gives no time to act. Choosing $W_{pred}$ large raises the positive rate but weakens the signal.

```mermaid
flowchart LR
    A["Observation window W_obs: features computed here"] --> B["Decision time t"]
    B --> C["Gap G: time needed to act"]
    C --> D["Prediction window W_pred: label event searched here"]
```

#### Step 3: Choose the Task Type

| Question to Ask | If Yes | Task |
| --- | --- | --- |
| Is the output a category? |  | Classification |
| Is the output a number at the current time? |  | Regression (soft sensor) |
| Is the output a future value of a series? |  | Forecasting |
| Is it "time until an event"? |  | Survival analysis or RUL regression |
| Are labeled failures very rare or absent? |  | Anomaly detection, one-class, or physics-based thresholds |
| Is the output an action selected sequentially? |  | Optimization or RL (usually with a simulator) |
| Can a rule or physical equation solve it? |  | Do not use ML, or use a hybrid |

Failure prediction can be framed three ways with different data needs: **classification** ("fail within $W$?"), **RUL regression** (time remaining), or **anomaly detection** (deviation from normal). Classification needs labeled failure examples. RUL needs run-to-failure histories, which are rare because operators prevent failures. Anomaly detection needs only normal data but cannot name the fault by itself.

#### Step 4: Check Feasibility Before Building

| Check | Questions |
| --- | --- |
| Signal | Is there physical reason that the available sensors carry information about the target? |
| Data volume | How many positive examples exist? How many independent assets and failure events (not rows)? |
| Label quality | Are labels recorded consistently, with accurate timestamps? Are failure codes reliable? |
| Latency | Is the data available at decision time (not backfilled later)? |
| Stationarity | Do process, product, tooling, or season changes alter the data? |
| Actionability | Is there time and authority to act? |
| Risk | What is the worst-case effect of a wrong output? Is there a safe fallback? |
| Baseline | What is the performance of a simple rule, threshold, or last-value forecast? |

**Effective sample size.** For rare events, the number of independent positive events, not rows, limits what can be learned. A year of 1 Hz data from five machines with three failures contains about 157 million rows but only three failure examples. Rows within the same degradation episode are strongly correlated, so they do not provide independent evidence [Inference].

#### Step 5: Define Success Metrics at Three Levels

| Level | Metric | Example |
| --- | --- | --- |
| Model | Statistical performance | PR-AUC, recall at a fixed precision, MAE |
| System | Operational behavior | Alerts per week, lead time of detection, latency, uptime |
| Business | Value delivered | Reduction in unplanned downtime hours, scrap rate, maintenance cost |

Model metrics must connect to business value through an explicit **cost model**. For a binary alarm system with costs $C_{FN}$ (missed event), $C_{FP}$ (false alarm), and benefit $B_{TP}$ (prevented loss net of action cost), the expected value per decision at threshold $\tau$ is

$$V(\tau) = B_{TP}\cdot TP(\tau) - C_{FP}\cdot FP(\tau) - C_{FN}\cdot FN(\tau)$$

The optimal threshold maximizes $V(\tau)$ on validation data. For a calibrated probability $p$, acting is worthwhile when the expected benefit exceeds the expected cost of acting:

$$p\,B_{TP} > (1-p)\,C_{FP} \;\Rightarrow\; p > \frac{C_{FP}}{B_{TP} + C_{FP}}$$

This shows that the decision threshold depends on costs, not on a default of 0.5.

#### Step 6: Write a Problem Framing Canvas

An automation-friendly framing record keeps the project reviewable and reproducible.

```yaml
problem_framing:
  id: pf-bearing-failure-001
  goal: Reduce unplanned downtime of line-2 conveyor motors
  decision:
    actor: maintenance planner
    action: schedule inspection within next shift
    action_lead_time_hours: 12
  task:
    type: binary_classification
    entity: motor_day
    decision_time: "06:00 local"
    prediction_window_hours: 72
    gap_hours: 12
  target:
    definition: corrective work order with failure_code in [BRG, MOT] within window
    label_source: cmms.work_orders
    known_label_issues: [late_entry_of_work_orders, inconsistent_failure_codes]
  features_allowed_until: decision_time
  baseline:
    - rule: vibration_rms > 7.1 mm/s
    - rule: fixed 6-month service interval
  metrics:
    model: [pr_auc, recall_at_precision_0.3]
    system: [alerts_per_week_max_10, median_warning_lead_time_h]
    business: [unplanned_downtime_hours, maintenance_cost]
  costs:
    false_negative: "unplanned stop (high)"
    false_positive: "unnecessary inspection (low)"
  constraints:
    inference_latency_ms: 1000
    deployment: edge_gateway
    explainability: required_for_maintenance_review
  risks:
    - drift_after_motor_replacement
    - sensor_replacement_changes_scaling
  acceptance_criteria:
    - beats both baselines on held-out last 3 months
    - shadow mode for 4 weeks before alerting
```

### Data Collection and Contextualization for ML

ML consumes **contextualized** data: values bound to asset identity, units, quality flags, time base, and production context (batch, recipe, machine state). Without them, models learn artifacts such as unit mismatches and clock offsets.

| Source | Content | Typical Issues |
| --- | --- | --- |
| PLC/SCADA/historian | Process signals, states, alarms | Compression deadbands, tag renames, irregular sampling |
| Sensors and condition monitoring | Vibration, current, temperature, acoustics | Sensor drift, replacement, noise, clock skew |
| MES/ERP | Orders, batches, recipes, quality results | Late or manual entry, coarse timestamps |
| CMMS | Maintenance and failure records | Free-text causes, inconsistent codes, backdated entries |
| Vision and metrology | Images, point clouds, measurements | Lighting and camera variation, labeling cost |
| Simulation / digital twin | Synthetic data, physics model outputs | Sim-to-real gap |

**Labeling strategies**

| Strategy | Description | Caveat |
| --- | --- | --- |
| Event-derived | Labels from work orders or inspection records | Timestamps often reflect when the record was entered, not when the failure occurred |
| Expert annotation | Engineers label segments or images | Costly, inter-annotator disagreement; measure agreement |
| Rule-derived (weak) | Labels from threshold rules or heuristics | Model may only learn to copy the rule |
| Active learning | Model proposes the most informative samples for labeling | Needs a labeling workflow |
| Simulation-derived | Fault injection in a twin or test rig | Domain shift to real machines |

Inter-annotator agreement can be summarized with **Cohen's kappa**, where $p_o$ is observed agreement and $p_e$ is agreement expected by chance:

$$\kappa = \frac{p_o - p_e}{1 - p_e}$$

**Censoring.** In RUL and survival problems, assets still running at the end of the data are right-censored: their failure time is unknown but is at least their observed run time. Treating them as "no failure" biases estimates, so use survival methods or proper censoring-aware labels.

### Exploratory Data Analysis (EDA)

EDA checks whether the data supports the framing before modeling begins.

| Check | Purpose |
| --- | --- |
| Missingness map and gap analysis | Distinguish sensor outage, deadband compression, and genuine absence |
| Sampling regularity | Decide whether resampling or event-based features are required |
| Distribution and range checks | Detect unit errors, stuck values, saturation, out-of-range values |
| Per-asset and per-regime comparison | Reveal that "one model for all machines" assumes homogeneity |
| Correlation and lag analysis | Find leading indicators and redundant sensors |
| Class balance over time | Quantify rarity and clustering of events |
| Label timing audit | Compare label timestamps with signal behavior |
| Stationarity inspection | Detect trends, seasonality, and regime shifts |
| Operating-mode segmentation | Condition on machine state (running, idle, startup) |

**Example** (Python: quick audit of a telemetry table)

```python
import pandas as pd

df = pd.read_parquet("telemetry.parquet")          # columns: ts, asset_id, property, value, quality
df["ts"] = pd.to_datetime(df["ts"], utc=True)

# Fraction of non-good quality values per asset
bad_rate = (df["quality"] != "good").groupby(df["asset_id"]).mean()

# Sampling interval statistics per asset and property
dt = (df.sort_values("ts")
        .groupby(["asset_id", "property"])["ts"]
        .diff().dt.total_seconds())
interval_stats = dt.groupby([df["asset_id"], df["property"]]).describe()

# Stuck-sensor detection: long runs of identical values
def longest_constant_run(s: pd.Series) -> int:
    runs = (s != s.shift()).cumsum()
    return int(s.groupby(runs).size().max())

stuck = (df[df["quality"] == "good"]
         .groupby(["asset_id", "property"])["value"].apply(longest_constant_run))

print(bad_rate.describe())
print(interval_stats.head())
print(stuck.sort_values(ascending=False).head())
```

### Preprocessing and Feature Engineering

#### Cleaning and Alignment

- **Time alignment**: resample to a common UTC grid. Use linear interpolation for continuous signals and forward-fill (zero-order hold) for setpoints and states. Keep a flag for imputed values.
- **Missing data**: distinguish missing completely at random, missing at random, and missing not at random (for example, a sensor that drops out when a machine overheats). Imputation can hide the signal that matters, so consider a missingness indicator.
- **Outliers**: separate sensor glitches (remove or flag) from process anomalies (keep, they may be the target).
- **Units and scaling**: convert to canonical units before modeling.
- **Operating-regime normalization**: normalize features within regime (for example, per recipe or load level), because raw values vary with operating point more than with health.

#### Feature Families for Time Series and Signals

| Family | Examples | Typical Use |
| --- | --- | --- |
| Statistical windows | Mean, std, min, max, median, slope, quantiles over rolling windows | General |
| Time-domain signal | RMS, peak, crest factor, kurtosis, skewness, zero-crossing rate | Vibration, current |
| Frequency-domain | Band power, spectral centroid, dominant frequency, harmonic amplitudes | Rotating machinery |
| Time-frequency | Short-time Fourier transform, wavelet coefficients | Transient faults |
| Order tracking | Spectrum versus shaft order | Variable-speed machines |
| Process engineering | Efficiency, energy per unit, residual from physics model | Soft sensors, degradation |
| Lag and difference | Value at $t-k$, first difference, rate of change | Dynamics |
| Count and duration | Alarms in last 24 h, time since last maintenance, cycles since service | Event data |
| Context | Machine state, recipe, shift, product, ambient temperature | Conditioning |
| Embeddings | Learned representations from autoencoders or pretrained models | High-dimensional signals |

Standard formulas for a window of $N$ samples $x_i$ with mean $\bar{x}$ and standard deviation $\sigma$:

$$\text{RMS} = \sqrt{\frac{1}{N}\sum_{i=1}^{N} x_i^2}, \qquad \text{Crest} = \frac{\max_i |x_i|}{\text{RMS}}, \qquad \text{Kurtosis} = \frac{\frac{1}{N}\sum_{i=1}^{N}(x_i - \bar{x})^4}{\sigma^4}$$

The discrete Fourier transform, used for spectral features, is

$$X_k = \sum_{n=0}^{N-1} x_n\, e^{-j 2\pi k n / N}, \qquad f_k = \frac{k\, f_s}{N}$$

where $f_s$ is the sampling frequency. By the Nyquist criterion, content above $f_s/2$ aliases, so sampling must satisfy $f_s > 2 f_{max}$ of the phenomenon of interest.

**Example** (leakage-safe rolling features and a forward-looking label, computed per asset)

```python
import numpy as np
import pandas as pd

def build_dataset(feat: pd.DataFrame, events: pd.DataFrame,
                  horizon_h: int = 72, gap_h: int = 12) -> pd.DataFrame:
    """
    feat:   index = ts (hourly, UTC), columns include asset_id, vib_rms, temp_mean
    events: columns asset_id, failure_ts
    """
    out = []
    for asset, g in feat.sort_index().groupby("asset_id"):
        g = g.copy()
        # Backward-looking windows only: rolling() uses current and past rows
        g["vib_rms_mean_24h"] = g["vib_rms"].rolling("24h").mean()
        g["vib_rms_std_24h"]  = g["vib_rms"].rolling("24h").std()
        g["vib_rms_slope_7d"] = (g["vib_rms"].rolling("7D")
                                   .apply(lambda s: np.polyfit(np.arange(len(s)), s.values, 1)[0]
                                          if len(s) > 2 else np.nan, raw=False))
        g["temp_max_24h"] = g["temp_mean"].rolling("24h").max()

        # Forward-looking label: failure in (t + gap, t + gap + horizon]
        fails = events.loc[events["asset_id"] == asset, "failure_ts"].sort_values().values
        t = g.index.values
        start = t + np.timedelta64(gap_h, "h")
        end   = t + np.timedelta64(gap_h + horizon_h, "h")
        idx = np.searchsorted(fails, start, side="right")           # first failure after start
        has = (idx < len(fails)) & (fails[np.minimum(idx, len(fails) - 1)] <= end)
        g["y"] = has.astype(int)
        out.append(g)
    return pd.concat(out).dropna()
```

The label is derived from the future, but every feature uses only past data. This asymmetry is intentional and must be audited.

#### Feature Scaling and Encoding

| Technique | Formula or Use | Caution |
| --- | --- | --- |
| Standardization | $z = \dfrac{x - \mu}{\sigma}$ | Fit $\mu,\sigma$ on training data only |
| Min-max scaling | $x' = \dfrac{x - x_{min}}{x_{max} - x_{min}}$ | Sensitive to outliers |
| Robust scaling | $x' = \dfrac{x - \text{median}}{\text{IQR}}$ | Outlier-tolerant |
| One-hot / target encoding | Categorical variables (machine type, recipe) | Target encoding needs out-of-fold computation to avoid leakage |
| Log or Box-Cox | Skewed positive variables | Not valid for zero or negative values without shift |

Tree-based models are mostly insensitive to monotonic scaling. Linear models, support vector machines, k-nearest neighbors, and neural networks are sensitive.

#### Dimensionality Reduction and Selection

Principal component analysis projects onto directions of maximal variance via the eigendecomposition of the covariance matrix $\Sigma = \frac{1}{n-1}X^\top X$ of centered data. Selection methods include correlation filtering, mutual information, model-based importance, and recursive elimination. All selection must be done inside cross-validation folds, because selecting features on the full dataset leaks test information.

### Data Splitting and Validation

#### The Central Rule

The evaluation split must mimic deployment. If the model predicts the future for assets it has seen, split by **time**. If it will be deployed to new machines, split by **asset**. If both, hold out later time periods and some assets.

| Data Structure | Wrong Split | Correct Split |
| --- | --- | --- |
| Time series | Random row shuffling | Chronological (train earlier, test later), or rolling-origin |
| Repeated measurements per asset | Random rows across assets | Group split by asset (`GroupKFold`) when generalizing to new assets |
| Batches/lots | Random parts | Group by batch |
| Overlapping windows | Neighbouring windows in train and test | Purge and embargo around the boundary |

Random shuffling lets near-duplicate neighbors (adjacent windows with high autocorrelation) appear in both train and test, producing inflated scores that collapse in production.

**Rolling-origin (walk-forward) evaluation.** For origins $\tau_1 < \tau_2 < \dots$, train on data up to $\tau_k$ and test on $(\tau_k, \tau_k + H]$. Averaging across origins estimates performance over time and reveals drift.

```mermaid
flowchart LR
    A["Fold 1: train [0..T1] | embargo | test (T1..T2]"] --> B["Fold 2: train [0..T2] | embargo | test (T2..T3]"]
    B --> C["Fold 3: train [0..T3] | embargo | test (T3..T4]"]
    C --> D["Final: untouched holdout (latest period)"]
```

**Embargo and purging.** If labels use a forward window of length $G + W_{pred}$, training samples whose label window overlaps the test period must be removed. Otherwise the training labels contain information about the test period.

**Example** (scikit-learn: chronological splits with an embargo gap, plus group-aware splitting)

```python
from sklearn.model_selection import TimeSeriesSplit, GroupKFold

# df sorted by time; one row per (asset, hour)
X, y, groups = df[feature_cols], df["y"], df["asset_id"]

# Chronological folds; gap removes samples whose label window overlaps the test fold
tscv = TimeSeriesSplit(n_splits=5, gap=84)       # 84 hours = gap_h + horizon_h
for tr, te in tscv.split(X):
    ...

# Generalization to unseen assets
gkf = GroupKFold(n_splits=5)
for tr, te in gkf.split(X, y, groups):
    ...
```

`TimeSeriesSplit` assumes the rows are sorted by time and treats rows as a single sequence. With several assets stacked in one frame, build folds from a **time cutoff** instead (select rows by timestamp), or the gap parameter does not correspond to hours.

**Three-way separation.** Use a **training** set to fit parameters, a **validation** set (or cross-validation) to choose hyperparameters and thresholds, and a **test** set used once for the final estimate. Reusing the test set for tuning makes its score an optimistic estimate.

### Data Leakage

Leakage is the most common cause of models that look excellent offline and fail in deployment.

| Leakage Type | Mechanism | Industrial Example | Prevention |
| --- | --- | --- | --- |
| Target leakage | A feature is a consequence of the target | "Maintenance work order open" used to predict failure | Define feature availability per timestamp; audit by asking "would this exist at decision time?" |
| Temporal leakage | Future information in features or in the training set | Rolling window centered rather than backward; scaler fit on the whole series | Backward-only windows; fit transforms on training data |
| Label leakage via timing | Labels recorded late and backdated | Failure code entered a week after the event | Use event-time and record-time (as-of) tables |
| Group leakage | Same asset or batch in both train and test | Random split across rows of one machine | Group splits |
| Preprocessing leakage | Scaling, imputation, selection fit before splitting | Global standardization | Use pipelines fit inside folds |
| Duplicate/near-duplicate leakage | Identical or highly overlapping windows in both sets | Overlapping windows with 90 percent overlap | Purge and embargo |
| Proxy leakage | Feature that identifies the label by itself | Alarm code that is raised by the failure itself | Domain review of every feature |
| Post-maintenance leakage | Maintenance resets the signal and reveals the label | Sudden drop after repair | Exclude or mask intervals around interventions |

**As-of joins.** For features from slowly updated sources (recipes, calibration, master data), join the value that was valid at decision time, not the latest value in the current table.

```python
import pandas as pd

# calibration table has valid_from; join the most recent calibration known at each decision time
dataset = pd.merge_asof(
    dataset.sort_values("ts"),
    calib.sort_values("valid_from"),
    left_on="ts", right_on="valid_from",
    by="asset_id", direction="backward"
)
```

**Leakage smoke tests.** Suspiciously high performance (near-perfect AUC) is a warning sign. Check the top features by importance for implausible dominance, run the model on shuffled labels (it should score at chance), and re-evaluate with a stricter chronological and group split.

### Baselines and Model Development

#### Always Start with Baselines

| Baseline | Description |
| --- | --- |
| Naive forecast | Last value (persistence), or same value one period ago (seasonal naive) |
| Majority/prior | Predict the base rate |
| Threshold rule | Existing alarm limit or engineering rule |
| Physics-based model | First-principles or digital-twin estimate |
| Simple model | Logistic or linear regression with a few features |

A complex model must clearly beat these, with a gain large enough to matter for the decision. Baselines also detect leakage and data problems early.

#### Model Families

| Family | Strengths | Weaknesses | Typical Fit |
| --- | --- | --- | --- |
| Linear / logistic regression, regularized | Interpretable, fast, stable | Limited nonlinearity | Strong baseline, soft sensors |
| Decision trees, random forests | Nonlinear, little scaling, robust | Can be large; extrapolation poor | Tabular features |
| Gradient-boosted trees (XGBoost, LightGBM, CatBoost) | Often top accuracy on tabular data, handle mixed features | Tuning, extrapolation limited | Predictive maintenance, quality |
| SVM, k-NN | Good on small data (SVM) | Scaling with data size | Small feature sets |
| Gaussian processes | Uncertainty estimates | Poor scaling to large data | Small data, calibration, Bayesian optimization |
| Statistical time-series (ARIMA, ETS, state space) | Principled, small data | Mostly univariate or linear | Forecasting baselines |
| Neural networks (MLP, CNN, RNN/LSTM/GRU, Transformers, TCN) | Learn from raw signals, images, sequences | Data hungry, harder to validate | Vision, vibration waveforms, long sequences |
| Autoencoders, isolation forest, one-class SVM | Learn normal behavior | Threshold selection hard | Anomaly detection |
| Hybrid physics-informed | Data efficiency, extrapolation, consistency | Requires modeling effort | Digital twins, soft sensors |

The **no free lunch** principle implies no universally best algorithm, so choose by data type, volume, interpretability, latency, and maintenance cost. For structured tabular industrial data, gradient-boosted trees are frequently a strong default, but this should be verified on the actual problem [Inference].

#### Loss Functions and Objectives

| Task | Common Loss | Formula |
| --- | --- | --- |
| Regression | Mean squared error | $\dfrac{1}{n}\sum_i (y_i - \hat{y}_i)^2$ |
| Robust regression | Huber loss | Quadratic for small errors, linear for large |
| Binary classification | Binary cross-entropy | $-\dfrac{1}{n}\sum_i \left[y_i \log \hat{p}_i + (1-y_i)\log(1-\hat{p}_i)\right]$ |
| Quantile forecasting | Pinball loss | $\rho_q(e) = \max(q\,e,\ (q-1)\,e)$, $e = y - \hat{y}$ |
| Imbalanced classification | Weighted cross-entropy, focal loss | Up-weights the rare class |
| Reconstruction (autoencoder) | MSE between input and reconstruction | Anomaly score = reconstruction error |

#### Bias, Variance, and Regularization

For squared error, expected test error decomposes as

$$\mathbb{E}\left[(y - \hat{f}(x))^2\right] = \underbrace{\text{Bias}^2[\hat{f}(x)]}_{\text{underfitting}} + \underbrace{\text{Var}[\hat{f}(x)]}_{\text{overfitting}} + \underbrace{\sigma^2_\epsilon}_{\text{irreducible noise}}$$

Regularized linear models minimize a penalized objective. Ridge (L2) and lasso (L1):

$$\min_{w}\ \frac{1}{n}\sum_{i}(y_i - w^\top x_i)^2 + \lambda \lVert w \rVert_2^2 \qquad\text{and}\qquad \min_{w}\ \frac{1}{n}\sum_{i}(y_i - w^\top x_i)^2 + \lambda \lVert w \rVert_1$$

Diagnostics: a large gap between training and validation error indicates high variance (overfitting). Both errors being high indicates high bias (underfitting). Remedies for overfitting are more data, simpler models, regularization, early stopping, and better features. Remedies for underfitting are richer features, more flexible models, and longer training.

#### Hyperparameter Tuning

Methods: grid search, random search (often more efficient than grid for the same budget [Inference]), Bayesian optimization (for example Optuna), and successive halving. Tune on validation folds that respect the time and group structure, and keep the final test set untouched.

**Example** (leakage-safe scikit-learn pipeline with chronological cross-validation, class weights, and PR-AUC scoring)

```python
import numpy as np
from sklearn.pipeline import Pipeline
from sklearn.preprocessing import StandardScaler
from sklearn.impute import SimpleImputer
from sklearn.ensemble import HistGradientBoostingClassifier
from sklearn.model_selection import RandomizedSearchCV, TimeSeriesSplit
from sklearn.metrics import average_precision_score

# df is sorted by ts; test period is strictly later than anything used for fitting
cutoff = "2026-08-01"
train = df[df["ts"] < cutoff]
test  = df[df["ts"] >= cutoff]

X_tr, y_tr = train[feature_cols], train["y"]
X_te, y_te = test[feature_cols],  test["y"]

pipe = Pipeline([
    ("impute", SimpleImputer(strategy="median", add_indicator=True)),
    ("scale",  StandardScaler()),                        # harmless for trees; useful if model swapped
    ("clf",    HistGradientBoostingClassifier(class_weight="balanced", random_state=0)),
])

search = RandomizedSearchCV(
    pipe,
    param_distributions={
        "clf__learning_rate": [0.03, 0.05, 0.1],
        "clf__max_depth": [3, 5, 8, None],
        "clf__max_leaf_nodes": [15, 31, 63],
        "clf__l2_regularization": [0.0, 0.1, 1.0],
    },
    n_iter=20,
    scoring="average_precision",
    cv=TimeSeriesSplit(n_splits=4, gap=84),
    random_state=0,
    n_jobs=-1,
)
search.fit(X_tr, y_tr)

proba = search.predict_proba(X_te)[:, 1]
print("Test PR-AUC:", average_precision_score(y_te, proba))
print("Base rate  :", y_te.mean())
```

`class_weight` on `HistGradientBoostingClassifier` requires a recent scikit-learn version. Check your installed version's API. Behavior and defaults differ across releases.

### Evaluation

#### Classification Metrics

For a confusion matrix with true positives $TP$, false positives $FP$, false negatives $FN$, and true negatives $TN$:

$$\text{Precision} = \frac{TP}{TP + FP},\quad \text{Recall} = \frac{TP}{TP + FN},\quad F_1 = \frac{2PR}{P + R},\quad \text{FPR} = \frac{FP}{FP + TN}$$



$$F_\beta = (1+\beta^2)\frac{P\,R}{\beta^2 P + R}$$

Use $\beta > 1$ when recall matters more than precision.

| Metric | When Informative | Caution |
| --- | --- | --- |
| Accuracy | Balanced classes | Misleading under rarity: 99.9% accuracy by never predicting failure |
| Precision / Recall / F1 | Imbalanced classes, fixed threshold | Depend on threshold |
| ROC-AUC | Ranking quality, moderate imbalance | Can look optimistic when negatives vastly outnumber positives |
| PR-AUC (average precision) | Rare positives | Baseline equals the positive rate, so compare against it |
| MCC | Single-number summary with imbalance | Less intuitive |
| Brier score, calibration curve | Quality of probabilities | Needed if probabilities drive decisions |
| Alerts per unit time at fixed recall | Operational viability | Directly tied to workload |

**Why precision at low prevalence is hard.** By Bayes' rule, with prevalence $\pi$, sensitivity (recall) $s$, and false-positive rate $f$:

$$\text{Precision} = \frac{s\,\pi}{s\,\pi + f\,(1-\pi)}$$

Example: $\pi = 0.001$, $s = 0.9$, $f = 0.01$ gives $\dfrac{0.0009}{0.0009 + 0.00999} \approx 0.083$. Even a seemingly good detector produces roughly 11 false alarms per true alarm at this prevalence. This is the **base-rate effect**, and it dominates alarm design.

**Event-level evaluation for anomaly and failure warning.** Point-wise metrics on contiguous anomaly intervals reward detecting long events many times and can mislead. Prefer event-level measures: fraction of events detected before a deadline, median **lead time** (warning time before failure), and false alarms per week. Point-adjusted F1 (counting a whole event as detected if any point is flagged) is widely criticized for inflating scores [Inference], so report it with care and alongside stricter measures.

#### Regression and Forecast Metrics

| Metric | Formula | Notes |
| --- | --- | --- |
| MAE | $\dfrac{1}{n}\sum \lvert y - \hat{y}\rvert$ | Robust, same units as target |
| RMSE | $\sqrt{\dfrac{1}{n}\sum (y-\hat{y})^2}$ | Penalizes large errors |
| MAPE | $\dfrac{100}{n}\sum \left\lvert \dfrac{y-\hat{y}}{y}\right\rvert$ | Undefined or unstable near zero values |
| sMAPE | $\dfrac{100}{n}\sum \dfrac{\lvert y-\hat{y}\rvert}{(\lvert y\rvert + \lvert\hat{y}\rvert)/2}$ | Symmetric variant, still has issues near zero |
| MASE | $\dfrac{\text{MAE}}{\text{MAE}_{\text{naive}}}$ | Scale-free, less than 1 beats the naive forecast |
| $R^2$ | $1 - \dfrac{\sum (y-\hat{y})^2}{\sum (y-\bar{y})^2}$ | Can be negative on test data; misleading for time series with trends |
| Interval coverage | Fraction of actuals within the predicted interval | Should match the nominal level |

Always compare against a naive baseline (persistence). A forecast that does not beat persistence adds no value.

#### Calibration and Thresholding

A probability model is **calibrated** if events predicted with probability $p$ occur with frequency $p$. Boosted trees and neural networks are often miscalibrated. Fix with Platt scaling (logistic) or isotonic regression fit on a held-out calibration set, and verify with a reliability diagram and the Brier score:

$$\text{Brier} = \frac{1}{n}\sum_{i}(\hat{p}_i - y_i)^2$$

Select the operating threshold from the cost model, or from an alert budget (for example the threshold that yields at most 10 alerts per week), not from a default.

**Example** (cost-based threshold selection)

```python
import numpy as np
from sklearn.metrics import confusion_matrix

def best_threshold(y_true, p, b_tp, c_fp, c_fn):
    thresholds = np.unique(np.quantile(p, np.linspace(0.5, 0.9999, 400)))
    best = (None, -np.inf)
    for tau in thresholds:
        pred = (p >= tau).astype(int)
        tn, fp, fn, tp = confusion_matrix(y_true, pred, labels=[0, 1]).ravel()
        value = b_tp * tp - c_fp * fp - c_fn * fn
        if value > best[1]:
            best = (tau, value)
    return best

tau, value = best_threshold(y_val, p_val, b_tp=10_000, c_fp=200, c_fn=15_000)
```

The costs are placeholders. Obtain real figures from maintenance and production, and revisit them when conditions change.

#### Uncertainty and Statistical Confidence

With few events, performance estimates are noisy. Report confidence intervals (bootstrap by asset or by event rather than by row, to respect dependence). For a proportion estimate $\hat{p}$ from $n$ independent trials, an approximate 95 percent interval is

$$\hat{p} \pm 1.96\sqrt{\frac{\hat{p}(1-\hat{p})}{n}}$$

This normal approximation is poor for small $n$ or extreme $\hat{p}$, where Wilson or exact intervals are better. With three failure events, any recall estimate has a very wide interval, so claims must be modest. Conformal prediction offers distribution-free prediction intervals with coverage guarantees under exchangeability assumptions, which time series often violate, so adaptations are needed [Inference].

#### Error Analysis

Slice performance by asset, operating regime, product, shift, season, sensor version, and failure mode. Inspect false negatives (missed events) and the most confident false positives with domain experts. Typical findings are mislabeled events, a regime the training set lacks, a sensor replaced mid-period, or a feature dominated by a proxy.

#### Explainability

| Method | Scope | Notes |
| --- | --- | --- |
| Coefficients / tree rules | Global | Direct for simple models |
| Permutation importance | Global | Misleading with strongly correlated features |
| SHAP (Shapley-based attributions) | Local and global | Computationally heavier; attributions describe the model, not causation |
| Partial dependence / ICE | Global / local | Assumes feature independence in basic form |
| Counterfactual explanations | Local | "What change would flip the prediction" |

Explanations describe model behavior, not physical causality. A feature that predicts failure is not necessarily a cause that an operator can adjust. Domain review should confirm that important features are physically plausible.

### Deployment

#### Deployment Targets

| Target | Latency | Connectivity | Typical Use | Considerations |
| --- | --- | --- | --- | --- |
| Edge device or gateway | Milliseconds to seconds | Works offline | Vibration scoring, vision inspection | Limited compute, model compression, remote update |
| Plant server / on-premises | Seconds | Plant network | Line-level analytics | Control of data, local ops team |
| Cloud | Seconds to minutes | WAN required | Fleet-wide models, training | Data sovereignty, bandwidth, security |
| Embedded in PLC/controller | Cycle time | N/A | Simple models translated to control code | Validation, determinism, vendor constraints |

**Serving modes**: batch (scheduled scoring), streaming (scoring each event or window), and request-response (REST/gRPC). For CPS, include the latency budget:

$$L_{total} = L_{acq} + L_{transport} + L_{features} + L_{inference} + L_{action}$$

Actual values depend on hardware, network, and stack and must be measured.

**Model packaging and optimization.** Export to portable formats (ONNX, PMML for classical models, TensorFlow Lite, TorchScript), then optimize with quantization, pruning, or distillation for edge targets. Verify that quantized models retain accuracy on validation data.

**Example** (export and serve with ONNX Runtime)

```python
import numpy as np
from skl2onnx import convert_sklearn
from skl2onnx.common.data_types import FloatTensorType
import onnxruntime as ort

# 'model' is a fitted sklearn estimator or pipeline supported by skl2onnx
initial_type = [("features", FloatTensorType([None, len(feature_cols)]))]
onnx_model = convert_sklearn(model, initial_types=initial_type)
with open("bearing_failure.onnx", "wb") as f:
    f.write(onnx_model.SerializeToString())

sess = ort.InferenceSession("bearing_failure.onnx", providers=["CPUExecutionProvider"])
x = np.asarray([[0.8, 0.1, 71.2, 74.0, 3.1, 920]], dtype=np.float32)
outputs = sess.run(None, {"features": x})
print(outputs)
```

Converter support varies by estimator and version. Compare ONNX outputs against the original model on a validation set before release.

#### Safe Rollout

| Stage | Description |
| --- | --- |
| Offline validation | Backtest on historical data under the deployment split |
| Shadow mode | Model runs on live data, outputs are logged and compared with outcomes, no action is taken |
| Advisory mode | Output shown to humans who decide |
| Gated automation | Automated action within narrow bounds and with a human override |
| Full operation | Only after demonstrated performance and a documented safety case |

Include **fallbacks** (revert to rule-based logic when inputs are invalid, the model is unavailable, or confidence is low), **input validation** (range, units, staleness, schema), and **rate and bounds limits** on any recommended set-point. Models must not write directly to safety-related functions. Where ML supports safety-relevant decisions, apply the applicable functional-safety and risk-management process (for example IEC 61508 and sector standards), because such models are not covered by assumptions made for conventional software [Inference: assurance of ML in safety functions remains an active standardization area].

#### Data and Model Versioning

Reproducibility requires versioning of data snapshots, code, feature definitions, configuration, and model artifacts, tied together by a run identifier. Tools include DVC and lakehouse time travel for data, MLflow or similar for experiments and a model registry, and Git for code. A **feature store** shares feature definitions between training and serving, reducing **training-serving skew** (the same feature computed differently offline and online).

**Example** (MLflow tracking of a run)

```python
import mlflow
import mlflow.sklearn

mlflow.set_experiment("bearing-failure")
with mlflow.start_run(run_name="hgb-baseline-v1"):
    mlflow.log_params(search.best_params_)
    mlflow.log_param("data_snapshot", "telemetry_2026-10-01")
    mlflow.log_param("cutoff", cutoff)
    mlflow.log_metric("test_pr_auc", float(average_precision_score(y_te, proba)))
    mlflow.log_metric("test_base_rate", float(y_te.mean()))
    mlflow.sklearn.log_model(search.best_estimator_, "model")
```

### Monitoring and Maintenance

Deployed models degrade because the world changes: wear, new products, recipe changes, sensor replacement, seasons, and maintenance practices.

| Drift Type | Definition | Detection |
| --- | --- | --- |
| Data (covariate) drift | $P(x)$ changes | Distribution tests on features |
| Label (prior) drift | $P(y)$ changes | Monitor base rate when labels arrive |
| Concept drift | $P(y \mid x)$ changes | Performance on delayed labels |
| Upstream/schema drift | Units, tags, or scaling change | Data validation checks |

**Population Stability Index** compares a reference distribution with the current one across bins $i$ with proportions $a_i$ (current) and $e_i$ (expected):

$$\text{PSI} = \sum_i (a_i - e_i)\ln\frac{a_i}{e_i}$$

Rule-of-thumb thresholds (below 0.1 stable, 0.1 to 0.25 moderate shift, above 0.25 major shift) are conventions from credit scoring, not universal [Inference]. The two-sample **Kolmogorov-Smirnov** test compares continuous distributions via $D = \sup_x \lvert F_1(x) - F_2(x)\rvert$. With large samples, tests flag trivial differences, so combine statistical significance with effect size and with performance impact.

**Example** (PSI computation)

```python
import numpy as np

def psi(expected: np.ndarray, actual: np.ndarray, bins: int = 10) -> float:
    cuts = np.quantile(expected, np.linspace(0, 1, bins + 1))
    cuts[0], cuts[-1] = -np.inf, np.inf
    cuts = np.unique(cuts)
    e = np.histogram(expected, cuts)[0] / len(expected)
    a = np.histogram(actual, cuts)[0] / len(actual)
    e = np.clip(e, 1e-6, None)
    a = np.clip(a, 1e-6, None)
    return float(np.sum((a - e) * np.log(a / e)))
```

**What to monitor**

| Layer | Signals |
| --- | --- |
| Data | Missing rate, staleness, ranges, units, schema, feature drift |
| Model | Prediction distribution, score drift, calibration, performance once labels arrive |
| System | Latency, throughput, errors, resource use, fallback rate |
| Business | Alerts handled, false-alarm rate, downtime avoided, user feedback |

**Retraining strategies**: scheduled retraining, trigger-based (drift or performance thresholds), and online or incremental learning (higher risk, needs safeguards). Retraining pipelines should be automated and tested, and new models should pass the same acceptance tests and run in shadow mode (champion/challenger) before promotion. Plan for **label delay**: failure labels may arrive weeks later, so monitor proxy metrics in the meantime.

**Feedback loops.** A model that triggers maintenance changes the very failures it is trained to predict. After deployment, failures that were prevented never appear as labels, so naive retraining on new data teaches the model that its own alarm conditions are safe. Record every alert and action, and treat intervened cases explicitly in labeling and evaluation.

### CPS-Specific Considerations

| Concern | Detail | Practice |
| --- | --- | --- |
| Physical consequences | Errors can damage equipment, product, or people | Risk assessment, bounded outputs, fallbacks, human-in-the-loop |
| Non-stationarity | Wear, drift, maintenance, and retooling change data | Monitoring, retraining, regime-aware modeling |
| Rare events and imbalance | Failures are scarce and costly | Event-level metrics, anomaly methods, simulation, transfer learning |
| Multi-rate, multi-modal data | Signals at different sampling rates plus images, logs, text | Careful alignment, per-modality features |
| Real-time constraints | Bounded latency | Edge inference, model compression, latency budgets |
| Closed-loop coupling | Model outputs affect future data | Offline policy evaluation, safe exploration, simulation first |
| Heterogeneous fleets | Many similar but not identical assets | Fleet models with asset embeddings, transfer and federated learning |
| Physics knowledge | Equations and constraints exist | Hybrid models, physics-based features, constraint checks |
| Digital twins | Simulation can generate scarce data | Domain randomization, sim-to-real validation |
| Security | Poisoned data or adversarial inputs | Access control, input validation, integrity of the pipeline (IEC 62443 zoning) |
| Data sovereignty and IP | Process data is commercially sensitive | On-premises or federated training, minimal data egress |

**Transfer and federated learning.** When one asset has few failures, pretrain on a fleet or on simulated data and fine-tune. When data cannot leave a site, federated learning averages model updates across sites (FedAvg, with global weights $w = \sum_k \frac{n_k}{n} w_k$), but it needs care with heterogeneity and privacy leakage through updates.

**Safe handling of anomaly detection.** An anomaly is a deviation, not necessarily a fault: new products, recipes, or startup transients also deviate. Condition on operating mode, and route alerts through triage so operators are not overwhelmed.

### Responsible Practice and Documentation

- **Model card** and **datasheet for datasets**: document intended use, training data, metrics by slice, limitations, and known failure modes.
- **Traceability**: record data lineage, code versions, parameters, and approvals, which supports audits and quality systems.
- **Human factors**: explain outputs in operator language, show uncertainty and supporting signals, and avoid alert fatigue. Alert fatigue is quantified by the number of alerts per operator per hour and the fraction acted on.
- **Governance**: assign an owner for each model, define retirement criteria, and review periodically. Consider applicable regulation (for example the EU AI Act risk classification and machinery-safety rules) with legal and compliance specialists, since obligations depend on the use case.

### Worked Example: Predictive Maintenance Framing End to End

**Scenario.** A packaging plant has 40 conveyor motors with vibration and current sensors, a CMMS, and two years of history containing 18 bearing failures.

1. **Decision**: the maintenance planner can schedule an inspection within one shift (about 12 hours). The cost of an unplanned stop is far higher than an inspection.
2. **Framing**: binary classification at 06:00 for each motor, label = bearing failure within the 72 hours that start 12 hours after decision time.
3. **Feasibility**: 18 events are few. Row-level accuracy is meaningless, and results will carry wide confidence intervals. Plan for simple models with physics-based features, and anomaly detection as a complement. Check that CMMS failure timestamps reflect real failure time, not entry time.
4. **Data**: join vibration features, current, load, and recipe using as-of joins. Exclude windows within 24 hours after a maintenance intervention.
5. **Features**: backward-looking 24-hour RMS mean and slope, kurtosis, spectral band energies around bearing defect frequencies, temperature trend, cycles since service.
6. **Split**: chronological outer holdout (last 4 months), rolling-origin folds inside the training portion with an 84-hour gap. Report a second evaluation grouped by motor.
7. **Baselines**: ISO-style vibration threshold, fixed service interval, logistic regression.
8. **Metrics**: PR-AUC against the base rate, recall at no more than 10 alerts per week, median warning lead time, bootstrap by failure event.
9. **Result analysis**: slice by motor type and recipe, review all missed failures with maintenance engineers.
10. **Rollout**: four weeks in shadow mode, then advisory mode with explanations (top contributing features and trend plots), with fallback to the threshold rule if input data is stale.
11. **Monitoring**: feature PSI per motor, alert rate, fraction of alerts confirmed by inspection, and retraining after sensor replacement or drift.

**Illustrative performance accounting** (the numbers show the arithmetic only, not a real result): Suppose the holdout has 4 failures among 40 motors over 120 days, and the model, at the chosen threshold, issues 12 alerts, 3 of which precede real failures. Then precision $= 3/12 = 0.25$ and recall $= 3/4 = 0.75$. With benefit per true alert $B_{TP} = 10{,}000$, cost per false alert $C_{FP} = 200$, and cost per missed failure $C_{FN} = 15{,}000$:

$$V = 10{,}000 \cdot 3 - 200 \cdot 9 - 15{,}000 \cdot 1 = 30{,}000 - 1{,}800 - 15{,}000 = 13{,}200$$

With only four events, the recall interval is extremely wide, so the project should present this as preliminary evidence and proceed through shadow mode before committing to automation.

### Common Pitfalls and Anti-Patterns

1. **Starting with the algorithm.** Choosing a model before defining the decision, target, and cost leads to technically correct but useless systems.
2. **Vague or moving targets.** Undefined time windows or label sources make results irreproducible and incomparable.
3. **Random splits on time series.** They inflate metrics through autocorrelation. Use chronological and group-aware splits.
4. **Leakage through preprocessing.** Fitting scalers, imputers, or selectors on all data before splitting contaminates the test set.
5. **Ignoring label timing.** Work-order timestamps are often later than the real event. Audit them against signals.
6. **Reporting accuracy on rare events.** Use PR-AUC, recall at an alert budget, lead time, and false alarms per period.
7. **Ignoring base rates.** Low prevalence turns small false-positive rates into overwhelming false alarms.
8. **Counting rows instead of events.** Correlated rows overstate sample size and confidence.
9. **Skipping baselines.** Without a persistence or rule baseline, gains cannot be judged.
10. **Treating all assets as identical.** Per-asset and per-regime differences often exceed the effect being modeled.
11. **Unit, tag, or sensor changes ignored.** Silent upstream changes break models without any code change.
12. **Training-serving skew.** Features computed differently offline and online degrade performance. Share feature code or a feature store.
13. **No fallback or shadow phase.** Deploying straight into action puts the plant at risk.
14. **Feedback-loop blindness.** Prevented failures vanish from the labels, and retraining on that data biases the model.
15. **Overfitting through repeated test-set use.** Treat the final test set as a one-shot assessment.
16. **Explanation mistaken for causation.** Feature attributions describe the model, not physical causes.
17. **No ownership or maintenance plan.** Models without owners, monitoring, and retraining decay and lose trust.
18. **Using ML where a rule suffices.** If an engineering threshold, physical equation, or SPC chart meets the need, prefer it for simplicity and auditability.

### Practice Lab

1. Choose a public run-to-failure or condition-monitoring dataset (for example a turbofan degradation or bearing vibration dataset). Write the framing canvas in YAML: decision, target, windows, metrics, costs, constraints.
2. Compute the number of independent failure events and the positive rate, and state what claims the data can and cannot support.
3. Build backward-looking features and a forward-looking label. Add an automated test that asserts no feature uses timestamps later than the decision time.
4. Evaluate three splits on the same model: random rows, chronological, and group by asset. Compare the metrics and explain the gaps.
5. Train a persistence or threshold baseline, a logistic regression, and a gradient-boosted model. Report PR-AUC against the base rate, with bootstrap intervals resampled by asset or event.
6. Select an operating threshold from the cost model and from an alert budget, and compare the resulting alert rates.
7. Introduce an artificial leak (for example a feature that encodes the work-order status) and observe the performance jump. Repeat with shuffled labels to confirm chance-level performance.
8. Simulate drift by shifting a feature's mean and scale in the test period, and compute the PSI and the performance drop.
9. Export the model to ONNX, compare outputs to the original on a validation set, and measure inference latency.
10. Write a one-page model card including intended use, data, metrics by slice, limitations, and monitoring plan.

**Self-check questions**

- Why must the framing specify decision time, gap, and prediction window, and how do they interact with feature construction?
- Why can a model with 99.9 percent accuracy be worthless for failure prediction?
- When should data be split by asset rather than by time, and when by both?
- How does the base-rate effect determine alarm workload, and what formula expresses it?
- Why is the decision threshold a function of costs rather than a fixed 0.5?
- What distinguishes data drift from concept drift, and how is each detected?
- Why can retraining on post-deployment data be biased when the model triggers interventions?
- When is it correct not to use machine learning at all?

**Conclusion**

A successful ML workflow in CPS and Industry 4.0 begins with framing: a decision-linked, precisely defined target with explicit timing, costs, baselines, and acceptance criteria. It then depends on contextualized, correctly labeled data, leakage-free feature construction, validation splits that mimic deployment (chronological and group-aware), honest evaluation with metrics suited to rare events, and calibrated, cost-aware thresholds. Deployment is staged through shadow and advisory modes with fallbacks and strict separation from safety and control functions, and the cycle continues with monitoring, drift detection, and governed retraining. Most project risk lies in the choices made before and after the algorithm, so the discipline of framing, validation, and operations matters more than model sophistication.

**Related Topics**

- Feature engineering for vibration, current, and acoustic signals
- Anomaly detection methods: isolation forest, autoencoders, one-class models
- Remaining useful life estimation and survival analysis
- Time-series forecasting: statistical, tree-based, and deep learning methods
- Imbalanced learning, cost-sensitive learning, and calibration
- Time-series cross-validation, purging, and embargo methods
- MLOps: feature stores, model registries, CI/CD for ML, and monitoring
- Edge ML: model compression, quantization, and TinyML
- Physics-informed and hybrid modeling for digital twins
- Explainable AI for industrial decision support
- Reinforcement learning for process optimization and simulation-based training
- Functional safety and assurance of ML-enabled systems
- Federated and transfer learning across plants and asset fleets
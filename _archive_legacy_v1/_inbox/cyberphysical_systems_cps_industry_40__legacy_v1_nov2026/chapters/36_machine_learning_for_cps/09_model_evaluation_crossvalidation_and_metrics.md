## Model Evaluation, Cross-Validation, and Metrics


### Overview

Model evaluation is the discipline of estimating how a trained machine learning model will behave on data it has never seen, under the conditions it will actually face in deployment. In a Cyber-Physical System (CPS), meaning a tight integration of sensing, computation, networking, and physical actuation, this estimate has to hold up against sensor drift, machine-to-machine variability, rare but costly events, strict latency budgets, and feedback between the model and the physical process.

Three questions drive the whole subject:

1. **What is the model supposed to do?** This is the task framing: fault classification, anomaly detection, remaining useful life (RUL) prediction, forecasting, soft sensing, or control.
2. **How do we split data so the estimate is honest?** This is the validation protocol: hold-out, cross-validation, grouped, blocked, or nested.
3. **What number summarizes "good"?** This is the metric: it must reflect operational cost, class imbalance, time structure, and uncertainty.

**Key Points**

- A metric computed on data that influenced training, feature scaling, thresholds, or hyperparameters is not an estimate of deployment performance.
- In CPS data, random shuffling usually produces optimistic estimates because samples are temporally autocorrelated and clustered by machine, line, or batch.
- No single metric is sufficient. Report a threshold-free metric, a threshold-dependent metric at the operating point, a calibration measure, and a resource metric.
- Operational cost (missed fault vs. false alarm) should determine the operating threshold, not a default of 0.5.
- Offline evaluation is necessary but not sufficient. Closed-loop, shadow-mode, or hardware-in-the-loop validation is needed when the model's output changes the process that generates its inputs.

### Why Evaluation in CPS Differs

| Property of CPS data | Consequence for evaluation |
| --- | --- |
| Temporal autocorrelation | Adjacent samples are near-duplicates. Random splits leak information. |
| Overlapping sliding windows | A window in training can share most of its samples with a window in test. |
| Hierarchical structure (sensor → machine → line → plant) | Generalization must be tested across the unit you will deploy to (new machine, new plant). |
| Extreme class imbalance (faults are rare) | Accuracy is nearly meaningless. Precision depends strongly on prevalence. |
| Asymmetric costs | A missed failure may cost orders of magnitude more than a false alarm. |
| Non-stationarity (wear, seasons, recalibration, firmware updates) | Past-to-future splits are required. Drift must be monitored after deployment. |
| Label scarcity and label delay | Labels (failures, maintenance records) arrive late and noisily. Evaluation labels may be weak. |
| Closed-loop feedback | The model's actions alter future data. Offline metrics cannot capture this. |
| Edge constraints | Latency, memory, and energy are part of "performance". |
| Simulation-to-reality gap | Digital-twin data may be abundant but not representative of the physical asset. |

### Core Concepts

#### Generalization Error and Empirical Risk

A model $f_\theta$ is trained to minimize empirical risk on a training set of $N$ samples:

$$\hat{R}_{\text{train}}(\theta) = \frac{1}{N}\sum_{i=1}^{N} \ell\big(f_\theta(x_i), y_i\big)$$

What matters in deployment is the true (expected) risk under the deployment distribution $P_{\text{deploy}}$:

$$R(\theta) = \mathbb{E}_{(x,y)\sim P_{\text{deploy}}}\big[\ell(f_\theta(x), y)\big]$$

The **generalization gap** is $R(\theta) - \hat{R}_{\text{train}}(\theta)$. Evaluation is the practice of estimating $R(\theta)$ with held-out data. The estimate is only valid if the held-out data resembles $P_{\text{deploy}}$ and was never used to make any modeling decision.

#### Bias-Variance and Over/Underfitting

For squared error, expected prediction error at a point decomposes as:

$$\mathbb{E}\big[(y - \hat f(x))^2\big] = \underbrace{\big(\mathbb{E}[\hat f(x)] - f(x)\big)^2}_{\text{bias}^2} + \underbrace{\mathbb{E}\big[(\hat f(x) - \mathbb{E}[\hat f(x)])^2\big]}_{\text{variance}} + \underbrace{\sigma^2_{\varepsilon}}_{\text{irreducible noise}}$$

- High bias (underfitting): both training and validation error are high. Learning curves plateau early.
- High variance (overfitting): training error is low, validation error is high, and the gap persists.
- Irreducible noise sets a floor. In CPS, sensor noise and unobserved process variables often set this floor.

#### The Three Roles of Data

| Set | Purpose | May be used for |
| --- | --- | --- |
| Training | Fit parameters | Gradient descent, tree growing, scaler fitting |
| Validation | Make modeling decisions | Hyperparameters, feature selection, early stopping, threshold selection |
| Test | Final unbiased estimate | Reported once, after all decisions are frozen |

Every time the test set influences a decision, it becomes a validation set and the final estimate becomes optimistic.

#### Baselines

A metric value is only interpretable relative to a baseline. Standard baselines in CPS:

- **Majority-class / dummy classifier** (reference for accuracy and PR-AUC).
- **Persistence (naive) forecast**: predict the last observed value (reference for forecasting error).
- **Seasonal naive**: predict the value one season ago (shift, daily cycle).
- **Fixed-threshold rule**: the existing alarm limit used by operators (reference for anomaly detection).
- **Run-to-failure average lifetime**: predict mean life minus elapsed time (reference for RUL).
- **Simple physics-based model**: a first-principles estimator the ML model must beat.

### Framing the Prediction Task

Before choosing a split or metric, the task geometry must be fixed. Three time quantities define it:

- **Observation window** $W$: the span of past sensor data used as model input (for example, 60 s of vibration at 10 kHz).
- **Prediction horizon** $H$: how far ahead the target lies (for example, "will a fault occur within the next 24 h?").
- **Label latency** $L$: the delay before the true label is known (for example, a maintenance report logged days later).

A **sliding-window segmentation** converts a continuous multivariate stream into samples: window $k$ covers $[t_k, t_k + W)$ with stride $S$. When $S < W$ consecutive windows overlap, which has direct consequences for leakage (see below).

**Example**

A bearing monitoring model uses $W = 10\ \text{s}$ windows with stride $S = 1\ \text{s}$ and predicts whether a fault occurs within $H = 6\ \text{h}$. Two windows starting 1 s apart share 90% of their samples. If one lands in training and the other in test, the test sample is essentially a copy of a training sample.

### Data Splitting and Leakage

**Data leakage** is any pathway by which information about the evaluation target reaches the model during training, making evaluation optimistic.

#### Leakage Taxonomy for CPS

| Leakage type | Mechanism | Prevention |
| --- | --- | --- |
| Window overlap | Overlapping windows span the train/test boundary | Split by contiguous time blocks or by unit, with a gap of at least $W + H$ |
| Unit leakage | Windows from the same machine appear in both train and test, so the model memorizes machine "fingerprints" (sensor bias, mounting) | Group splits (leave-one-machine-out) |
| Batch/campaign leakage | Samples from the same production batch or experiment share hidden conditions | Group by batch |
| Preprocessing leakage | Scaler, imputer, PCA, or feature selector fitted on all data before splitting | Fit inside the pipeline, per training fold |
| Target leakage | Features encode the label (maintenance flag, operator-set mode, post-failure sensor values) | Audit features against label timing |
| Future leakage | Features use data that would not yet exist at prediction time (centered rolling averages, interpolation across the boundary) | Use causal (trailing) filters only |
| Threshold/hyperparameter leakage | Tuning on the test set | Nested validation, frozen test set |
| Duplicate leakage | Re-sampled or augmented copies of one sample land in different splits | Split first, augment only the training portion |
| Label-propagation leakage | Run-to-failure labels (such as RUL) computed using the end of life, with future context embedded in training features | Verify that features are computable at inference time |

**Key Points**

- Always split before any data-dependent transformation.
- Split at the level of the deployment unit. If the model will be deployed to machines it has never seen, the test set must contain machines never seen in training.
- When data is both grouped and temporal, prefer a protocol that respects both (for example, train on earlier periods of all machines, test on later periods, or train on some machines and test on others, depending on the deployment story).

### Cross-Validation Strategies

Cross-validation (CV) repeatedly partitions the data into training and validation parts to obtain several performance estimates, reducing the variance of a single split and using data more efficiently.

#### Catalog of Strategies

| Strategy | Procedure | Use in CPS | Caveat |
| --- | --- | --- | --- |
| Hold-out | One train/test split | Large data, fast baseline | High variance on small or imbalanced data |
| k-fold | Split into $k$ folds. Each is the validation set once. | i.i.d.-like tabular data (rare in CPS) | Leaks with autocorrelated or clustered data |
| Stratified k-fold | k-fold preserving class proportions | Imbalanced classification when samples are independent | Does not address temporal or group leakage |
| Repeated k-fold | k-fold repeated with different shuffles | Reduce estimator variance | Cost multiplies |
| Leave-one-out (LOO) | $k = N$ | Tiny datasets | High variance for some estimators, expensive |
| Group k-fold / Leave-one-group-out (LOGO) | Whole groups (machines, batches) held out | Generalization to new units | Needs enough groups. Class balance per fold is not guaranteed. |
| Stratified group k-fold | Groups held out while approximating class balance | Rare-fault classification across machines | Approximate stratification, depends on group sizes |
| Time-series split (expanding window) | Train on $[0, t_i)$, test on the following block | Forecasting, drift-aware evaluation | Early folds train on little data |
| Sliding-window (rolling-origin) CV | Fixed-length train window moves forward | Non-stationary processes, bounded memory | Smaller training sets |
| Blocked / purged CV with gap (embargo) | Remove a buffer around test blocks | Overlapping windows, multi-step horizons | Choose the gap $\ge W + H$ |
| Nested CV | Inner loop tunes, outer loop evaluates | Honest estimate when tuning | Cost is (outer × inner × grid) fits |
| Leave-one-run-out / leave-one-experiment-out | Hold out complete run-to-failure trajectories | Prognostics | Few runs means high variance |

#### Expanding-Window Time-Series CV with Gap

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 720 320" width="720" height="320" role="img" aria-labelledby="ts-cv-title">
<title id="ts-cv-title">Expanding-Window Time-Series Cross-Validation with Gap (svg_diagram)</title>
<rect x="0" y="0" width="720" height="320" fill="#ffffff" />
<text x="360" y="28" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="16" font-weight="bold" fill="#222222">Expanding-Window Time-Series CV with Gap (svg_diagram)</text>
<text x="20" y="92" font-family="Arial, Helvetica, sans-serif" font-size="13" fill="#222222">Split 1</text>
<rect x="100" y="70" width="240" height="30" fill="#4C78A8" stroke="#222222" />
<rect x="340" y="70" width="40" height="30" fill="#BBBBBB" stroke="#222222" />
<rect x="380" y="70" width="80" height="30" fill="#F58518" stroke="#222222" />
<text x="20" y="142" font-family="Arial, Helvetica, sans-serif" font-size="13" fill="#222222">Split 2</text>
<rect x="100" y="120" width="320" height="30" fill="#4C78A8" stroke="#222222" />
<rect x="420" y="120" width="40" height="30" fill="#BBBBBB" stroke="#222222" />
<rect x="460" y="120" width="80" height="30" fill="#F58518" stroke="#222222" />
<text x="20" y="192" font-family="Arial, Helvetica, sans-serif" font-size="13" fill="#222222">Split 3</text>
<rect x="100" y="170" width="400" height="30" fill="#4C78A8" stroke="#222222" />
<rect x="500" y="170" width="40" height="30" fill="#BBBBBB" stroke="#222222" />
<rect x="540" y="170" width="80" height="30" fill="#F58518" stroke="#222222" />
<text x="20" y="242" font-family="Arial, Helvetica, sans-serif" font-size="13" fill="#222222">Split 4</text>
<rect x="100" y="220" width="480" height="30" fill="#4C78A8" stroke="#222222" />
<rect x="580" y="220" width="40" height="30" fill="#BBBBBB" stroke="#222222" />
<rect x="620" y="220" width="80" height="30" fill="#F58518" stroke="#222222" />
<line x1="100" y1="262" x2="705" y2="262" stroke="#222222" stroke-width="1.5" />
<polygon points="705,257 715,262 705,267" fill="#222222" />
<text x="660" y="280" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#222222">time</text>
<rect x="100" y="293" width="14" height="14" fill="#4C78A8" stroke="#222222" />
<text x="120" y="305" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#222222">Train</text>
<rect x="190" y="293" width="14" height="14" fill="#BBBBBB" stroke="#222222" />
<text x="210" y="305" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#222222">Gap (embargo, at least W + H)</text>
<rect x="400" y="293" width="14" height="14" fill="#F58518" stroke="#222222" />
<text x="420" y="305" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#222222">Test (always later than train)</text>
</svg>

#### Choosing a Strategy

```mermaid
flowchart TD
    A["Start: define deployment unit and prediction task"] --> B{"Is data time-ordered and non-stationary?"}
    B -- "Yes" --> C{"Will the model be deployed to new machines or plants?"}
    B -- "No, samples are i.i.d.-like" --> D{"Imbalanced classes?"}
    C -- "Yes" --> E["Group-aware temporal CV: hold out whole units AND use later time periods"]
    C -- "No, same machines in the future" --> F["Expanding or sliding window CV with gap of at least W plus H"]
    D -- "Yes" --> G["Stratified k-fold, repeated"]
    D -- "No" --> H["Plain k-fold or repeated k-fold"]
    A --> I{"Samples clustered by machine, batch, or run?"}
    I -- "Yes, not temporal" --> J["Group k-fold or leave-one-group-out"]
    E --> K{"Tuning hyperparameters?"}
    F --> K
    G --> K
    H --> K
    J --> K
    K -- "Yes" --> L["Nested CV: inner loop tunes, outer loop reports"]
    K -- "No" --> M["Report mean, spread, and per-fold results"]
    L --> M
```

#### Estimator Properties

Let the $k$ fold scores be $s_1,\dots,s_k$. The CV estimate and spread are:

$$\hat{s}_{\text{CV}} = \frac{1}{k}\sum_{j=1}^{k} s_j, \qquad \hat\sigma_{\text{CV}} = \sqrt{\frac{1}{k-1}\sum_{j=1}^{k}(s_j - \hat{s}_{\text{CV}})^2}$$

- The naive standard error $\hat\sigma_{\text{CV}}/\sqrt{k}$ is typically too small, because training sets overlap and fold scores are positively correlated. Treat it as a lower bound on uncertainty.
- Small $k$ (for example, 3 to 5) gives a pessimistic bias (less training data per fit) but lower variance. Large $k$ approaches LOO, with lower bias but higher variance and cost. Values of 5 to 10 are common defaults.
- With rare faults, ensure each validation fold contains positives. Otherwise metrics such as PR-AUC are undefined or noisy.
- Report per-fold values, not only the mean. A large spread across folds or machines is itself a finding about robustness.

#### Example: Random Split vs. Group Split

This synthetic example gives each machine its own sensor offset and its own fault rate. A model evaluated with random k-fold can partly learn "which machine am I looking at" and exploit that machine's base fault rate, while a group-aware split cannot.

```python
import numpy as np
from sklearn.ensemble import RandomForestClassifier
from sklearn.model_selection import KFold, StratifiedGroupKFold, cross_validate
from sklearn.pipeline import make_pipeline
from sklearn.preprocessing import StandardScaler
from sklearn.metrics import make_scorer, matthews_corrcoef

rng = np.random.default_rng(0)
n_machines, n_win, n_feat = 20, 400, 10

X_list, y_list, g_list = [], [], []
for m in range(n_machines):
    machine_offset = rng.normal(0, 2.0, size=n_feat)               # machine-specific sensor bias
    fault_rate = rng.choice([0.005, 0.03, 0.10])                   # machine-specific base rate
    y_m = (rng.random(n_win) < fault_rate).astype(int)
    fault_shift = np.zeros(n_feat)
    fault_shift[:3] = 1.0                                          # weak true fault signature
    X_m = rng.normal(0, 1, (n_win, n_feat)) + machine_offset + np.outer(y_m, fault_shift)
    X_list.append(X_m); y_list.append(y_m); g_list.append(np.full(n_win, m))

X = np.vstack(X_list)
y = np.concatenate(y_list)
groups = np.concatenate(g_list)

# Scaling lives inside the pipeline, so it is re-fitted on each training fold only.
pipe = make_pipeline(
    StandardScaler(),
    RandomForestClassifier(n_estimators=200, class_weight="balanced_subsample",
                           random_state=0, n_jobs=-1),
)

scoring = {
    "pr_auc": "average_precision",
    "roc_auc": "roc_auc",
    "mcc": make_scorer(matthews_corrcoef),
}

cv_schemes = {
    "random k-fold": KFold(n_splits=5, shuffle=True, random_state=0),
    "group k-fold": StratifiedGroupKFold(n_splits=5, shuffle=True, random_state=0),
}

for name, cv in cv_schemes.items():
    res = cross_validate(pipe, X, y, groups=groups, cv=cv, scoring=scoring)
    summary = ", ".join(
        f"{k}={res[f'test_{k}'].mean():.3f}±{res[f'test_{k}'].std():.3f}" for k in scoring
    )
    print(f"{name:>14}: {summary}")
```

**Output**

Expect the random k-fold row to report noticeably higher PR-AUC and MCC than the group k-fold row. The difference is the optimism caused by unit leakage. Exact values depend on the random seed, scikit-learn version, and model settings.

#### Example: Time-Series Backtesting with a Gap

```python
import numpy as np
from sklearn.linear_model import Ridge
from sklearn.model_selection import TimeSeriesSplit

def make_supervised(series, n_lags, horizon):
    """Features: n_lags trailing values. Target: value `horizon` steps after the last lag."""
    n = len(series) - n_lags - horizon + 1
    X = np.column_stack([series[i:i + n] for i in range(n_lags)])
    y = series[n_lags - 1 + horizon : n_lags - 1 + horizon + n]
    return X, y

def mase(y_true, y_pred, y_train, m=1):
    """Mean Absolute Scaled Error: MAE divided by in-sample MAE of the naive lag-m forecast."""
    scale = np.mean(np.abs(y_train[m:] - y_train[:-m]))
    return np.mean(np.abs(y_true - y_pred)) / scale

rng = np.random.default_rng(1)
t = np.arange(5000)
series = 20 + 0.002 * t + 3 * np.sin(2 * np.pi * t / 288) + rng.normal(0, 0.5, t.size)  # drift + daily cycle

n_lags, horizon = 48, 12
X, y = make_supervised(series, n_lags, horizon)

# Gap removes training samples whose targets lie beyond the first test forecast origin.
tscv = TimeSeriesSplit(n_splits=5, gap=horizon, test_size=500)

for fold, (tr, te) in enumerate(tscv.split(X)):
    model = Ridge(alpha=1.0).fit(X[tr], y[tr])
    pred = model.predict(X[te])
    mae = np.mean(np.abs(y[te] - pred))
    print(f"fold {fold}: MAE={mae:.3f}  MASE={mase(y[te], pred, y[tr]):.3f}")
```

A MASE below 1 means the model beats the in-sample naive forecast, and a value above 1 means it does not. The gap in this example is set conservatively to the horizon. Verify the minimum safe gap for your own feature construction and label definition.

### Hyperparameter Tuning and Nested Cross-Validation

If the same CV folds are used both to choose hyperparameters and to report performance, the reported score is biased upward, because the maximum over many candidates is optimistic. **Nested CV** separates the two roles: an inner loop selects hyperparameters using only the outer training portion, and an outer loop evaluates the selected configuration on data the inner loop never saw.

```python
import numpy as np
from sklearn.metrics import average_precision_score
from sklearn.model_selection import GridSearchCV, StratifiedGroupKFold

# Reuses X, y, groups, and pipe from the previous classification example.
inner = StratifiedGroupKFold(n_splits=3, shuffle=True, random_state=1)
outer = StratifiedGroupKFold(n_splits=5, shuffle=True, random_state=2)

param_grid = {
    "randomforestclassifier__max_depth": [4, 8, None],
    "randomforestclassifier__min_samples_leaf": [1, 5, 20],
}
search = GridSearchCV(pipe, param_grid, scoring="average_precision", cv=inner, n_jobs=-1)

outer_scores = []
for tr, te in outer.split(X, y, groups):
    search.fit(X[tr], y[tr], groups=groups[tr])               # inner CV sees training units only
    proba = search.predict_proba(X[te])[:, 1]
    outer_scores.append(average_precision_score(y[te], proba))

print(f"nested PR-AUC: {np.mean(outer_scores):.3f} ± {np.std(outer_scores):.3f}")
```

An explicit outer loop is used here because routing group labels through helper functions such as `cross_val_score` into an inner search has varied across scikit-learn versions. Behavior may vary by version.

**Key Points**

- After nested CV, the final deployed model is typically refit on all available training data using the hyperparameters chosen by a final tuning pass. The nested score estimates the quality of the whole selection procedure.
- Early stopping on a validation set is also a tuning decision and belongs inside the training portion.
- For deep models where nested CV is too expensive, use a fixed train/validation/test split with the test set locked away.

### Classification Metrics

#### Confusion Matrix

For a binary problem with the positive class as "fault":

|  | Predicted fault | Predicted normal |
| --- | --- | --- |
| **Actual fault** | TP (true positive) | FN (false negative, missed fault) |
| **Actual normal** | FP (false positive, false alarm) | TN (true negative) |

#### Threshold-Dependent Metrics

$$\text{Accuracy} = \frac{TP+TN}{TP+TN+FP+FN}$$



$$\text{Precision} = \frac{TP}{TP+FP}, \qquad \text{Recall (TPR, sensitivity)} = \frac{TP}{TP+FN}$$



$$\text{Specificity (TNR)} = \frac{TN}{TN+FP}, \qquad \text{FPR} = \frac{FP}{FP+TN}$$



$$F_1 = \frac{2PR}{P+R} = \frac{2TP}{2TP+FP+FN}, \qquad F_\beta = \frac{(1+\beta^2)\,TP}{(1+\beta^2)\,TP + \beta^2\,FN + FP}$$



$$\text{Balanced accuracy} = \frac{1}{2}\left(\text{TPR}+\text{TNR}\right)$$



$$\text{MCC} = \frac{TP\cdot TN - FP\cdot FN}{\sqrt{(TP+FP)(TP+FN)(TN+FP)(TN+FN)}}$$

- $F_\beta$ with $\beta > 1$ weights recall more heavily (use when missing a fault is worse than a false alarm). $\beta < 1$ weights precision more heavily.
- MCC uses all four cells of the confusion matrix and stays informative under heavy imbalance. It ranges from $-1$ to $1$, with $0$ equal to chance-level agreement.
- For multi-class problems (fault types), aggregate with **macro** averaging (unweighted mean over classes, sensitive to rare classes), **micro** averaging (pool all decisions, dominated by frequent classes), or **weighted** averaging (weighted by class support). Report per-class precision and recall alongside the aggregate.

#### Prevalence Dependence of Precision

Precision depends on the class prior $\pi = P(\text{fault})$:

$$\text{Precision} = \frac{\text{TPR}\cdot \pi}{\text{TPR}\cdot \pi + \text{FPR}\cdot(1-\pi)}$$

This matters in CPS because the fault rate differs between plants, product lines, and the lab dataset versus the field. A model with a fixed TPR and FPR will see its precision collapse when deployed where faults are rarer than in the evaluation data.

**Example**

Evaluate a fault classifier on 10,000 windows containing 100 true faults. The confusion matrix is TP = 80, FN = 20, FP = 300, TN = 9600.

| Metric | Computation | Value |
| --- | --- | --- |
| Accuracy | $(80+9600)/10000$ | 0.968 |
| Recall | $80/100$ | 0.800 |
| Precision | $80/380$ | 0.211 |
| Specificity | $9600/9900$ | 0.970 |
| $F_1$ | $2\cdot 80/(2\cdot 80+300+20)$ | 0.333 |
| Balanced accuracy | $(0.800+0.970)/2$ | 0.885 |
| MCC | $762000/\sqrt{380\cdot100\cdot9900\cdot9620}$ | about 0.40 |

A trivial model that always predicts "normal" would score 0.99 accuracy on this data, higher than the 0.968 above, while detecting nothing. That is why accuracy is unsuitable here. Precision of 0.211 means about four of five alarms are false.

If the same classifier (TPR 0.80, FPR about 0.0303) is deployed where only 0.1% of windows are faulty, precision falls to roughly 0.026, so about 97 of every 100 alarms would be false.

#### Threshold-Free Metrics

Many models output a score or probability $\hat p(x)$. Sweeping the decision threshold traces curves:

- **ROC curve**: TPR against FPR. **ROC-AUC** equals the probability that a randomly chosen fault window is scored higher than a randomly chosen normal window.
- **Precision-Recall (PR) curve**: precision against recall. **Average Precision (AP)** summarizes it as

$$\text{AP} = \sum_{n}(R_n - R_{n-1})\,P_n$$

where $(P_n, R_n)$ are precision and recall at the $n$-th threshold.

| Aspect | ROC-AUC | PR-AUC / AP |
| --- | --- | --- |
| Chance level | 0.5 | Equal to prevalence $\pi$ |
| Sensitivity to imbalance | Low (can look excellent when FPR is tiny but FP count is large) | High (reflects precision burden) |
| Best for | Ranking quality, balanced or moderately imbalanced data | Rare-event detection, alarm-burden analysis |

**Key Points**

- With rare faults, a ROC-AUC of 0.98 can coexist with poor precision. Always inspect PR-AUC and the precision at the operating recall.
- Report **recall at a fixed false alarm budget** (for example, recall at no more than 1 false alarm per week per machine). It maps directly onto operational constraints.
- For ordinal or multi-class costs, use a **cost matrix** and report expected cost per decision.

### Threshold Selection and Cost-Sensitive Evaluation

The decision threshold converts a score into an alarm. It is a modeling decision and must be selected on validation data, never on the test set.

If the model outputs calibrated probabilities, and a false negative costs $c_{FN}$ while a false positive costs $c_{FP}$ (with correct decisions costing zero), the expected-cost-minimizing rule is to predict "fault" when

$$\hat p(x) > t^{*} = \frac{c_{FP}}{c_{FP}+c_{FN}}$$

For example, with $c_{FN} = 5000$ and $c_{FP} = 50$ cost units, $t^{*} \approx 0.0099$, far below the default 0.5. If probabilities are not calibrated, search the threshold empirically:

```python
import numpy as np

def cost_optimal_threshold(y_true, scores, c_fn, c_fp, n_candidates=501):
    """Return the threshold minimizing total cost on validation data, and that cost."""
    y_true = np.asarray(y_true)
    scores = np.asarray(scores)
    candidates = np.unique(np.quantile(scores, np.linspace(0, 1, n_candidates)))
    costs = []
    for t in candidates:
        pred = scores >= t
        fn = np.sum((~pred) & (y_true == 1))
        fp = np.sum(pred & (y_true == 0))
        costs.append(c_fn * fn + c_fp * fp)
    i = int(np.argmin(costs))
    return candidates[i], costs[i]
```

**Example**

Using the confusion matrix from the worked example with $c_{FN} = 5000$ and $c_{FP} = 50$ cost units, the total cost is $20\cdot5000 + 300\cdot50 = 115{,}000$ units. Lowering the threshold to catch 10 more faults at the price of 400 more false alarms changes the cost to $10\cdot5000 + 700\cdot50 = 85{,}000$ units, which is cheaper even though precision drops further. Operating points should be judged by cost, not by $F_1$ alone.

Other operating-point practices:

- Use **hysteresis** or **persistence logic** (alarm only if the score exceeds the threshold for $n$ consecutive windows) to reduce false alarms. Evaluate the metric after this post-processing, because it is part of the deployed system.
- Use **per-unit thresholds** only if they are chosen without peeking at test data. Otherwise, they leak.
- Re-validate thresholds after recalibration, sensor replacement, or firmware updates.

### Probabilistic Quality and Calibration

A classifier is **calibrated** if, among all samples assigned probability $p$, a fraction $p$ are actually positive. Calibration matters whenever scores feed risk calculations, maintenance scheduling, or downstream decision logic.

Proper scoring rules evaluate probability quality:

$$\text{Log loss} = -\frac{1}{N}\sum_{i=1}^{N}\big[y_i\log \hat p_i + (1-y_i)\log(1-\hat p_i)\big]$$



$$\text{Brier score} = \frac{1}{N}\sum_{i=1}^{N}(\hat p_i - y_i)^2$$

**Expected Calibration Error (ECE)** bins predictions and averages the gap between mean predicted probability and observed frequency, weighted by bin size:

$$\text{ECE} = \sum_{b=1}^{B}\frac{|B_b|}{N}\,\big|\,\text{acc}(B_b) - \text{conf}(B_b)\,\big|$$

```python
import numpy as np

def expected_calibration_error(y_true, p, n_bins=10):
    y_true, p = np.asarray(y_true), np.asarray(p)
    edges = np.linspace(0, 1, n_bins + 1)
    idx = np.clip(np.digitize(p, edges[1:-1]), 0, n_bins - 1)
    ece = 0.0
    for b in range(n_bins):
        mask = idx == b
        if mask.any():
            ece += mask.mean() * abs(y_true[mask].mean() - p[mask].mean())
    return ece
```

**Key Points**

- Ranking metrics (ROC-AUC, PR-AUC) are unaffected by monotonic recalibration, so a model can rank well and still be badly calibrated.
- With rare positives, equal-width bins are mostly empty at high probabilities. Prefer quantile bins or reliability diagrams with confidence intervals.
- Recalibration methods (Platt scaling, isotonic regression, temperature scaling) must be fitted on a held-out calibration set separate from both training and test data.
- Calibration shifts when prevalence shifts. Re-check it per site.

### Regression and Forecasting Metrics

For targets $y_i$ and predictions $\hat y_i$ with residuals $e_i = y_i - \hat y_i$:

$$\text{MAE} = \frac{1}{N}\sum |e_i|, \qquad \text{MSE} = \frac{1}{N}\sum e_i^2, \qquad \text{RMSE} = \sqrt{\text{MSE}}$$



$$\text{MAPE} = \frac{100\%}{N}\sum \left|\frac{e_i}{y_i}\right|, \qquad \text{sMAPE} = \frac{100\%}{N}\sum \frac{2|e_i|}{|y_i|+|\hat y_i|}$$



$$R^2 = 1 - \frac{\sum e_i^2}{\sum (y_i-\bar y)^2}$$



$$\text{MASE} = \frac{\frac{1}{N}\sum |e_i|}{\frac{1}{T-m}\sum_{t=m+1}^{T}|y_t - y_{t-m}|}$$

where the MASE denominator is the in-sample MAE of the lag-$m$ naive forecast computed on the training series of length $T$.

| Metric | Strengths | Weaknesses |
| --- | --- | --- |
| MAE | Same units as target, robust to outliers | Does not penalize large errors disproportionately |
| RMSE | Penalizes large errors, differentiable | Dominated by outliers, scale-dependent |
| MAPE | Scale-free, intuitive | Undefined at $y=0$, explodes near zero, asymmetric (penalizes over-prediction less than under-prediction) |
| sMAPE | Bounded variants exist | Still unstable near zero, definitions vary between sources |
| $R^2$ | Fraction of variance explained | Can be negative, misleading for trending series, not comparable across datasets |
| MASE | Scale-free, baseline-relative, defined at zero | Requires a sensible naive baseline and training history |

**Key Points**

- For safety-relevant regression (temperature of a battery, pressure in a vessel), report **tail errors** in addition to averages: the 95th or 99th percentile of $|e_i|$, and the maximum error. A model with a low MAE may still be unsafe in the tail.
- Report **signed error (bias)** $\frac{1}{N}\sum e_i$ to detect systematic over- or under-prediction. It matters when over- and under-estimation have different consequences.
- For multi-step forecasting, report error as a function of horizon, not only an average over horizons.
- For soft sensors replacing physical sensors, compare against the physical sensor's own measurement uncertainty. A model error below sensor noise is not meaningfully improvable.

### Anomaly Detection Metrics

Anomaly detection in CPS is usually unsupervised or semi-supervised, with scarce and ambiguous labels, and anomalies that span time intervals rather than single points.

#### Point-wise vs. Event-wise Evaluation

Point-wise metrics treat every timestamp as an independent sample. They penalize a detector that fires late in a long anomaly, and they reward detectors for sparse correct points inside long intervals. Event-based metrics treat each contiguous anomalous interval as one unit.

| Metric | Definition |
| --- | --- |
| Event recall | Fraction of true anomalous events with at least one alarm inside (or within a tolerance of) the event |
| Event precision | Fraction of alarm events that overlap a true event |
| False alarms per unit time | Alarm events not overlapping any true event, divided by observation duration |
| Detection delay | Time from event start to first alarm, summarized by mean and percentiles over detected events |
| Missed-event rate | $1 - $ event recall |

```python
import numpy as np

def segments(binary):
    """Contiguous runs of 1s as (start, end_inclusive) index pairs."""
    b = np.asarray(binary).astype(int)
    d = np.diff(np.concatenate(([0], b, [0])))
    starts = np.where(d == 1)[0]
    ends = np.where(d == -1)[0] - 1
    return list(zip(starts.tolist(), ends.tolist()))

def event_metrics(y_true, y_pred, sample_period_s, tolerance=0):
    y_pred = np.asarray(y_pred).astype(int)
    true_ev, pred_ev = segments(y_true), segments(y_pred)

    detected, delays = 0, []
    for s, e in true_ev:
        lo, hi = max(0, s - tolerance), e
        alarm_idx = np.where(y_pred[lo:hi + 1] == 1)[0]
        if alarm_idx.size:
            detected += 1
            delays.append(max(0, lo + alarm_idx[0] - s) * sample_period_s)

    false_events = sum(
        1 for ps, pe in pred_ev
        if not any(ps <= e and pe >= s - tolerance for s, e in true_ev)
    )
    days = len(y_pred) * sample_period_s / 86400.0
    return {
        "event_recall": detected / len(true_ev) if true_ev else float("nan"),
        "event_precision": (len(pred_ev) - false_events) / len(pred_ev) if pred_ev else float("nan"),
        "false_alarms_per_day": false_events / days,
        "mean_detection_delay_s": float(np.mean(delays)) if delays else float("nan"),
    }
```

#### Pitfalls

- **Point-adjustment inflation**: a protocol that counts an entire true anomalous segment as detected if any single point in it is flagged can make even random or trivially simple detectors look strong. Report results without point adjustment, or alongside simple baselines (such as a random scorer or a fixed threshold on raw signal magnitude).
- **Label ambiguity**: anomaly start and end times are fuzzy. Use a tolerance window and state it.
- **Contaminated training data**: unsupervised models trained on data that includes unlabeled anomalies learn them as normal. Report how normal-only training data was verified.
- **Threshold on test scores**: selecting the anomaly-score threshold using test labels is leakage. Select on validation data, or use a label-free rule (for example, a percentile of training-score distribution) and report it.
- **Range-based and time-tolerant variants** of precision and recall exist in the literature, and scoring schemes such as the Numenta Anomaly Benchmark (NAB) weight early detection. Definitions differ between sources, so state exactly which formulation is used.

### Predictive Maintenance and RUL Metrics

**Remaining Useful Life (RUL)** is the time (or cycles) from the current moment until the asset reaches a defined end-of-life (EoL) condition. RUL prediction is a regression problem with distinctive requirements:

- Run-to-failure trajectories are the unit of data, so splits should hold out whole trajectories (leave-one-run-out or group k-fold by unit).
- Predictions are made repeatedly over the life of the unit, so accuracy as a function of life stage matters.
- Errors are asymmetric: a **late** prediction (predicting more life than remains) risks unplanned failure, while an **early** prediction wastes remaining life.

**Common practice**: training targets are often capped (piecewise-linear RUL), since early in life the degradation is imperceptible and a linearly decreasing target is not learnable. A cap such as 125 cycles is common in turbofan (C-MAPSS) literature. When a cap is used, evaluate against the same convention the benchmark uses and state it.

#### Asymmetric Scoring Function

Let $d_i = \hat{\text{RUL}}_i - \text{RUL}_i$ (positive means late prediction). The asymmetric PHM score used in turbofan benchmarks penalizes late predictions more than early ones:

$$S = \sum_{i=1}^{N} s_i, \qquad s_i = \begin{cases} e^{-d_i/13} - 1, & d_i < 0 \\ e^{\,d_i/10} - 1, & d_i \ge 0 \end{cases}$$

The exponential growth means a few large late errors dominate the sum, so $S$ is not an average and depends on $N$. Compare it only between models evaluated on the same number of units.

```python
import numpy as np

def phm_score(rul_true, rul_pred):
    d = np.asarray(rul_pred, dtype=float) - np.asarray(rul_true, dtype=float)
    return float(np.sum(np.where(d < 0, np.exp(-d / 13.0) - 1.0, np.exp(d / 10.0) - 1.0)))

def rul_report(rul_true, rul_pred):
    rul_true, rul_pred = np.asarray(rul_true, float), np.asarray(rul_pred, float)
    d = rul_pred - rul_true
    return {
        "rmse": float(np.sqrt(np.mean(d ** 2))),
        "mae": float(np.mean(np.abs(d))),
        "bias_late_positive": float(np.mean(d)),
        "late_fraction": float(np.mean(d > 0)),
        "phm_score": phm_score(rul_true, rul_pred),
    }
```

#### Prognostic Performance Metrics

Beyond point errors, prognostics literature (notably work by Saxena and colleagues) defines metrics that evaluate predictions over time:

| Metric | Idea |
| --- | --- |
| Prognostic horizon | How far before EoL the predictions first stay within a tolerance band (for example, $\pm\alpha$ of true RUL) |
| $\alpha$-$\lambda$ performance | Whether the prediction at a given fraction $\lambda$ of life lies within $\pm\alpha$ of true RUL |
| Relative accuracy | Error relative to true RUL at a given time, so errors near EoL are judged more strictly |
| Convergence | How quickly the prediction error shrinks as more data arrives |

Exact definitions and parameter choices vary between publications. State the tolerance $\alpha$ and the evaluation times used.

**Key Points**

- Evaluate RUL at several points in the life of each unit, not only at the last observed cycle. Late-life errors matter more operationally, but early-life behavior determines scheduling lead time.
- Provide a **lead-time analysis**: how many days before failure the model first issues a reliable warning, against the minimum lead time needed for parts and crew.
- When failures are rare and censored (many units still running), standard regression metrics are biased. Survival-analysis approaches and metrics such as the concordance index handle censoring.

### Evaluating Uncertainty Estimates

Safety-relevant CPS models should report uncertainty, and that uncertainty must itself be evaluated.

For a prediction interval $[\ell_i, u_i]$ with nominal coverage $1-\alpha$:

$$\text{PICP} = \frac{1}{N}\sum_{i=1}^{N}\mathbf{1}\{\ell_i \le y_i \le u_i\}, \qquad \text{MPIW} = \frac{1}{N}\sum_{i=1}^{N}(u_i - \ell_i)$$

A good interval has PICP close to $1-\alpha$ and the smallest possible MPIW. Wide intervals trivially achieve coverage and are uninformative.

For quantile predictions, the **pinball (quantile) loss** at level $\tau$ is

$$L_\tau(y, q) = \max\big(\tau\,(y-q),\ (\tau-1)(y-q)\big)$$

The Continuous Ranked Probability Score (CRPS) generalizes MAE to full predictive distributions.

**Split conformal prediction** wraps any point predictor with distribution-free intervals. Hold out a calibration set, compute absolute residuals, and take their $\lceil (n+1)(1-\alpha)\rceil/n$ empirical quantile $q$. The interval is $\hat y(x) \pm q$:

```python
import numpy as np

def split_conformal_interval(model, X_cal, y_cal, X_new, alpha=0.1):
    resid = np.abs(np.asarray(y_cal) - model.predict(X_cal))
    n = len(resid)
    level = min(1.0, np.ceil((n + 1) * (1 - alpha)) / n)
    q = np.quantile(resid, level, method="higher")   # `method` requires NumPy >= 1.22
    pred = model.predict(X_new)
    return pred - q, pred + q

def coverage_and_width(y_true, lo, hi):
    y_true = np.asarray(y_true)
    return float(np.mean((y_true >= lo) & (y_true <= hi))), float(np.mean(hi - lo))
```

The coverage guarantee of split conformal prediction assumes the calibration and test samples are exchangeable. Time series, drift, and unit-to-unit shift violate this assumption, so empirically verify coverage on a later time period and on unseen units, and expect it to degrade under shift.

### Statistical Comparison and Confidence Intervals

A difference of 0.01 in a metric may or may not be meaningful. Quantify uncertainty before claiming one model is better.

#### Bootstrap Confidence Intervals

The nonparametric bootstrap resamples the evaluation set with replacement and recomputes the metric. For clustered CPS data, resample **groups** (machines), not individual windows, otherwise intervals are too narrow:

```python
import numpy as np

def group_bootstrap_ci(y_true, scores, groups, metric, n_boot=1000, alpha=0.05, seed=0):
    y_true, scores, groups = map(np.asarray, (y_true, scores, groups))
    rng = np.random.default_rng(seed)
    uniq = np.unique(groups)
    idx_by_group = {g: np.where(groups == g)[0] for g in uniq}
    stats = []
    for _ in range(n_boot):
        sampled = rng.choice(uniq, size=len(uniq), replace=True)
        idx = np.concatenate([idx_by_group[g] for g in sampled])
        if len(np.unique(y_true[idx])) < 2:      # skip degenerate resamples
            continue
        stats.append(metric(y_true[idx], scores[idx]))
    lo, hi = np.quantile(stats, [alpha / 2, 1 - alpha / 2])
    return float(np.mean(stats)), float(lo), float(hi)
```

Use it with, for example, `metric=sklearn.metrics.average_precision_score`. With very few groups (fewer than about 10), bootstrap intervals are unreliable, so report per-group results directly.

#### Paired Tests Between Models

| Test | Setting | Notes |
| --- | --- | --- |
| McNemar's test | Two classifiers, same test set, paired correct/incorrect outcomes | $\chi^2 = \dfrac{(\lvert b-c\rvert - 1)^2}{b+c}$ where $b,c$ are the counts of samples only one model gets right |
| Corrected resampled t-test (Nadeau-Bengio) | Repeated CV or random subsampling | Corrects for overlapping training sets |
| Wilcoxon signed-rank test | Two models across multiple datasets or folds | Non-parametric, small sample |
| Friedman test with post-hoc (such as Nemenyi) | Several models across several datasets | Controls for multiple comparisons |

The Nadeau-Bengio corrected statistic over $k$ resampling rounds with score differences $d_j$ is

$$t = \frac{\bar d}{\sqrt{\left(\frac{1}{k}+\frac{n_{\text{test}}}{n_{\text{train}}}\right)\hat\sigma_d^{2}}}$$

where $\hat\sigma_d^2$ is the sample variance of $d_j$. The correction term $n_{\text{test}}/n_{\text{train}}$ accounts for correlation between folds.

**Key Points**

- Apply a multiple-comparison correction (Bonferroni, Holm) when ranking many models or tuning configurations. Otherwise, some "significant" differences appear by chance.
- Statistical significance is not practical significance. Interpret differences in operational units, such as false alarms per month or avoided downtime.
- Report effect sizes with intervals, not only p-values.

### Distribution Shift, Drift, and Robustness

Deployment data rarely matches evaluation data. Types of shift:

| Shift | Definition | CPS example |
| --- | --- | --- |
| Covariate shift | $P(x)$ changes, $P(y\mid x)$ same | New operating regimes, seasonal temperature |
| Prior (label) shift | $P(y)$ changes | Fault rate differs by site |
| Concept drift | $P(y\mid x)$ changes | Wear changes the sensor-to-fault relationship, process recipe changes |
| Sensor drift / fault | Measurement process changes | Calibration decay, replacement with a different sensor model |
| Domain shift | New unit, plant, or environment | Transfer from one line to a sibling line |
| Sim-to-real gap | Synthetic data differs from physical data | Digital-twin-trained model on a real machine |

#### Evaluation Practices

- **Temporal holdout**: evaluate on the most recent data, not a random subset. The drop between random and temporal evaluation estimates sensitivity to drift.
- **Leave-one-unit-out and leave-one-site-out**: estimate transfer to new units or plants.
- **Stress tests and perturbation analysis**: add Gaussian noise, bias, scaling error, missing channels, stuck-at values, and timestamp jitter to test inputs. Report metric degradation curves against perturbation magnitude.
- **Out-of-distribution (OOD) evaluation**: test on operating conditions outside the training envelope. Measure whether the model's uncertainty or an OOD detector flags them.
- **Sim-to-real validation**: train on simulation, test on real measurements (and the reverse). Never report only simulation-on-simulation numbers for a system intended for physical deployment.

#### Drift Monitoring Statistics

The **Population Stability Index (PSI)** compares a reference distribution (bin proportions $q_i$) with a current one ($p_i$):

$$\text{PSI} = \sum_i (p_i - q_i)\ln\frac{p_i}{q_i}$$

```python
import numpy as np

def psi(expected, actual, bins=10, eps=1e-6):
    edges = np.quantile(expected, np.linspace(0, 1, bins + 1))
    edges = np.unique(edges)                      # discrete data can create duplicate edges
    edges[0], edges[-1] = -np.inf, np.inf
    e = np.histogram(expected, edges)[0] / len(expected)
    a = np.histogram(actual, edges)[0] / len(actual)
    e, a = np.clip(e, eps, None), np.clip(a, eps, None)
    return float(np.sum((a - e) * np.log(a / e)))
```

A commonly quoted rule of thumb treats PSI below 0.1 as stable, 0.1 to 0.25 as moderate shift, and above 0.25 as major shift. These cutoffs are convention rather than theory, so calibrate them for your own process. Other options include the two-sample Kolmogorov-Smirnov test per feature, the Maximum Mean Discrepancy (MMD) for multivariate comparison, and monitoring of model-output distributions and prediction confidence.

Drift in inputs does not always mean degraded accuracy, and stable inputs do not guarantee stable accuracy. When labels are delayed, input and output drift statistics serve as early warnings while true performance metrics are computed retrospectively as labels arrive.

### System-Level and Closed-Loop Evaluation

Offline metrics evaluate a model on a static dataset. In a CPS, the model's output often drives actuation, which changes the future data, so evaluation must also consider the closed loop.

#### Evaluation Stages

```mermaid
flowchart LR
    A["Offline evaluation on historical data"] --> B["Software-in-the-loop with simulation or digital twin"]
    B --> C["Hardware-in-the-loop on real controller and I/O"]
    C --> D["Shadow mode: model runs live, outputs logged but not acted on"]
    D --> E["Canary or limited rollout with guardrails"]
    E --> F["Full deployment with continuous monitoring"]
    F --> G["Drift detection and retraining triggers"]
    G --> A
```

| Stage | What it adds | What it still misses |
| --- | --- | --- |
| Offline | Fast, cheap, reproducible | Feedback effects, real latency, unmodeled conditions |
| Software-in-the-loop (SIL) | Closed-loop dynamics in simulation | Model-reality mismatch |
| Hardware-in-the-loop (HIL) | Real timing, I/O, and controller hardware | Plant behavior is simulated |
| Shadow mode | Real data and real distribution, no risk | No feedback (model actions are not applied) |
| Canary / A-B with guardrails | True closed-loop impact | Limited exposure, risk requires safeguards |
| Production monitoring | Long-term drift and rare events | Labels may arrive late |

#### Metrics for Learned Controllers and Decision Policies

When the model closes a loop, add control-oriented and safety metrics:

- **Tracking error**: integral of absolute error (IAE) or squared error (ISE) over a trajectory, $\text{IAE} = \int_0^T |e(t)|\,dt$.
- **Transient response**: overshoot, rise time, and settling time.
- **Constraint violation rate**: fraction of time, or number of episodes, in which safety limits are crossed, and worst-case violation magnitude.
- **Control effort and actuator wear**: energy used, switching frequency.
- **Stability and robustness margins**: gain and phase margins, or performance under parameter perturbation.
- **Intervention rate**: how often a safety supervisor or operator overrides the model.
- **Cost or reward per episode** with confidence intervals across random seeds and initial conditions (for reinforcement learning, report variance across seeds because single-run results are unreliable).

For policies learned from logged data, **off-policy evaluation** (for example, importance-sampling estimators) estimates the performance of a new policy from data collected by an old one. Its variance can be very large and it relies on assumptions about coverage of the logged data, so treat estimates cautiously and confirm with simulation or limited rollout.

**Key Points**

- A model can score well offline and degrade a process in closed loop, because its decisions alter the data distribution (a feedback loop).
- Define **safety guardrails** and abort criteria before any live trial, independent of the model's own confidence.
- Log model inputs, outputs, and decisions in production. Without logs, post-hoc evaluation and incident analysis are impossible.

### Resource and Real-Time Metrics

In an edge or embedded deployment, resource constraints are part of correctness.

| Metric | Why it matters | Measurement notes |
| --- | --- | --- |
| Inference latency (p50, p95, p99, max) | Deadlines in control and protection loops | Measure on target hardware, include pre- and post-processing, report percentiles rather than the mean |
| Jitter | Variation in latency affects timing guarantees | Report spread of end-to-end latency |
| Deadline miss rate | Fraction of inferences exceeding the budget | Define the deadline from the control loop period |
| Throughput | Samples processed per second | Depends on batch size and hardware utilization |
| Memory footprint | Fits in RAM/flash | Model weights plus activation buffers plus runtime |
| Energy per inference | Battery and thermal limits | Measure on-device, not estimated from FLOPs |
| Accuracy after compression | Quantization, pruning, distillation can change behavior | Re-run the full metric suite on the compressed model, on the actual runtime |

- Warm-up effects, thermal throttling, operating-system scheduling, and concurrent workloads can change measured latency. Measurements should be repeated and conditions documented.
- FLOPs and parameter count are weak proxies for latency or energy on real hardware. Behavior varies by runtime, compiler, and accelerator.
- A model that meets its accuracy target only at a latency above its deadline does not meet its specification.

### Reporting and Evaluation Protocol Checklist

A reproducible evaluation report should state:

1. **Task definition**: target, observation window $W$, horizon $H$, label source and latency.
2. **Data description**: units, time span, sampling rate, class prevalence, missing-data handling, label quality.
3. **Split protocol**: unit-level and time-level splitting, gap size, number of folds, handling of overlapping windows.
4. **Leakage audit**: preprocessing inside the pipeline, causal feature construction, no test-set use for decisions.
5. **Baselines**: dummy, naive, rule-based, and incumbent systems.
6. **Metrics**: threshold-free and threshold-dependent, calibration, tail and event-based metrics, cost.
7. **Uncertainty of the estimate**: per-fold or per-unit results, confidence intervals, significance tests.
8. **Operating point**: how the threshold was chosen and on which data.
9. **Robustness**: temporal holdout, unseen unit, perturbation tests, OOD behavior.
10. **Resource profile**: latency percentiles, memory, and energy on target hardware.
11. **Post-deployment plan**: monitoring statistics, retraining triggers, and rollback criteria.

### Common Pitfalls

| Pitfall | Symptom | Remedy |
| --- | --- | --- |
| Random split on windowed time series | Near-perfect scores that vanish in the field | Time-blocked or group splits with a gap |
| Reporting accuracy on imbalanced data | High accuracy, no detected faults | PR-AUC, recall at fixed false alarm rate, MCC, cost |
| Scaling or feature selection before the split | Slightly optimistic metrics that are hard to trace | Put every fitted transform inside the pipeline |
| Tuning on the test set | Test score higher than any future score | Nested CV or locked test set |
| Single split, no uncertainty | Rankings flip with the seed | Repeated or grouped CV, bootstrap intervals |
| Point-adjusted anomaly metrics | Trivial detectors look excellent | Event-based metrics, honest baselines |
| Averaging over horizons or life stages | Hides late-life or long-horizon failures | Report metrics as a function of horizon and life stage |
| Ignoring calibration | Probabilities unusable for decisions | Reliability diagrams, ECE, recalibration on separate data |
| Threshold 0.5 by default | Cost far from optimal | Cost-based threshold on validation data |
| Evaluating only on simulation | Fails on real hardware | Real-data validation, sim-to-real tests |
| Ignoring prevalence change | Precision collapses after deployment | Report precision as a function of prevalence |
| No baseline | Metric value cannot be interpreted | Include naive and incumbent baselines |
| Non-causal smoothing | Test-time information from the future | Trailing filters only |

**Conclusion**

Honest model evaluation for CPS requires matching the validation protocol to the deployment story: split by the unit and the time direction you will face, keep all fitted preprocessing inside the training fold, and tune only on validation data. Metrics should be chosen to reflect imbalance, operational cost, time structure, and uncertainty rather than convenience. Event-based, cost-based, tail, and calibration measures complement the standard summary scores. Finally, offline numbers are a starting point: robustness to drift, closed-loop behavior, and real-time resource use must be verified before and after deployment.

**Related Topics**

- Data leakage detection and feature auditing for sensor time series
- Time-series feature engineering and windowing strategies
- Class imbalance handling: resampling, cost-sensitive learning, focal loss
- Probabilistic forecasting and quantile regression
- Conformal prediction for time series and under distribution shift
- Anomaly detection benchmarks and evaluation protocols
- Prognostics and Health Management (PHM): RUL estimation and survival analysis
- Concept drift detection and online/continual learning
- Transfer learning and domain adaptation across machines and plants
- Off-policy evaluation and safe reinforcement learning for control
- Digital twins and simulation-based validation, HIL testing
- TinyML and edge deployment: quantization, latency profiling
- Model monitoring, MLOps, and retraining pipelines in industrial settings
- Explainability and trust assessment for safety-relevant models
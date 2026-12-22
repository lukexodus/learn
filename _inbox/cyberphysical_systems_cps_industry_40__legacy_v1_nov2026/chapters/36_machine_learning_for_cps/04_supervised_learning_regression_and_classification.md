## Supervised Learning: Regression and Classification


### Introduction

Supervised learning fits a function $f_\theta: \mathcal{X} \to \mathcal{Y}$ from labeled examples $\{(x_i, y_i)\}_{i=1}^{n}$ so that it predicts the label for unseen inputs. When $y$ is continuous, the task is **regression**. When $y$ is a discrete category, the task is **classification**.

In Cyber-Physical Systems (CPS) and Industry 4.0, the inputs $x$ are usually feature vectors derived from sensors, PLC tags, and process records. A typical vector contains time-domain statistics (RMS, kurtosis), spectral band powers, rolling process statistics, and operating-condition variables.

| Task | Typical CPS Application | Target $y$ |
| --- | --- | --- |
| Regression | Soft sensors (inferring a hard-to-measure quality variable) | Concentration, viscosity, thickness |
| Regression | Remaining Useful Life (RUL) estimation | Time or cycles to failure |
| Regression | Energy and quality prediction | kWh per batch, dimensional deviation |
| Regression | Digital-twin surrogate modeling | Simulator output (stress, temperature field) |
| Binary classification | Fault detection, defect detection | Normal / faulty |
| Multiclass classification | Fault diagnosis, machine-state recognition | Fault type, operating mode |
| Multilabel classification | Concurrent faults, multi-defect inspection | Set of active fault labels |
| Ordinal classification | Health-state grading | Healthy / degraded / critical |

**Key Points**

- Supervised models learn only what the labels teach, so label quality, label timing, and label coverage often limit performance more than the algorithm does.
- CPS data is grouped (by machine, batch, recording, or production run) and time-ordered, so evaluation must be group-aware or time-aware to avoid inflated scores.
- Faults are rare, so class imbalance, asymmetric costs, and threshold selection are central design issues.
- Model choice is constrained by interpretability, latency, memory, and certification context as well as accuracy.
- Models trained on one machine or operating regime often degrade on another (distribution shift), so generalization must be validated explicitly.

---

### Formal Setting

#### Empirical Risk Minimization

Given a loss $\ell(y, f_\theta(x))$, learning minimizes the regularized empirical risk:

$$\hat{\theta} = \arg\min_{\theta}\ \frac{1}{n}\sum_{i=1}^{n}\ell\big(y_i, f_\theta(x_i)\big) + \lambda\,\Omega(\theta)$$

where $\Omega(\theta)$ penalizes complexity (for example $\lVert\theta\rVert_2^2$ or $\lVert\theta\rVert_1$) and $\lambda$ controls its strength.

#### Bias–Variance Decomposition

For squared error with irreducible noise variance $\sigma^2$:

$$E\big[(y-\hat{f}(x))^2\big] = \underbrace{\big(E[\hat{f}(x)]-f(x)\big)^2}_{\text{Bias}^2} + \underbrace{E\big[(\hat{f}(x)-E[\hat{f}(x)])^2\big]}_{\text{Variance}} + \sigma^2$$

Simple models underfit (high bias), and flexible models overfit (high variance). In CPS, labeled data is usually small relative to feature dimensionality, which pushes practice toward regularized, low-variance models and strong validation.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 720 340" width="720" height="340" role="img" aria-labelledby="bvt bvd">
<title id="bvt">Model Complexity vs. Error (svg_diagram)</title>
<desc id="bvd">Training error falls monotonically with model complexity, while validation error is U-shaped, marking underfitting on the left and overfitting on the right.</desc>
<rect width="720" height="340" fill="#ffffff" />
<text x="360" y="24" text-anchor="middle" font-family="sans-serif" font-size="16" font-weight="bold" fill="#222222">Model Complexity vs. Error (svg_diagram)</text>
<line x1="70" y1="280" x2="660" y2="280" stroke="#333333" stroke-width="2" />
<line x1="70" y1="280" x2="70" y2="50" stroke="#333333" stroke-width="2" />
<text x="365" y="316" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#222222">Model complexity (depth, parameters, 1/regularization)</text>
<text x="22" y="165" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#222222" transform="rotate(-90 22 165)">Error</text>
<path d="M70,90 C170,170 300,235 650,262" fill="none" stroke="#1f77b4" stroke-width="3" />
<path d="M70,80 C150,170 260,215 360,222 C460,228 560,170 650,95" fill="none" stroke="#d62728" stroke-width="3" />
<line x1="360" y1="60" x2="360" y2="280" stroke="#888888" stroke-width="1.5" stroke-dasharray="6,5" />
<text x="560" y="250" font-family="sans-serif" font-size="13" fill="#1f77b4">Training error</text>
<text x="545" y="125" font-family="sans-serif" font-size="13" fill="#d62728">Validation error</text>
<text x="200" y="70" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#444444">Underfitting (high bias)</text>
<text x="520" y="70" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#444444">Overfitting (high variance)</text>
<text x="360" y="298" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#444444">Best generalization</text>
</svg>

---

### Supervised Learning Workflow for CPS

```mermaid
flowchart LR
    A["Define task, label, and cost of errors"] --> B["Collect sensor data and labels"]
    B --> C["Clean, align, and window data"]
    C --> D["Feature engineering and selection"]
    D --> E["Group-aware or time-aware split"]
    E --> F["Baseline model"]
    F --> G["Candidate models and tuning"]
    G --> H["Evaluation: metrics, calibration, error analysis"]
    H --> I["Interpretability and robustness checks"]
    I --> J["Deployment: edge or cloud"]
    J --> K["Monitoring, drift detection, retraining"]
    K --> B
```

---

### Data and Labels in CPS

#### Sources of Labels

| Label Source | Examples | Typical Problems |
| --- | --- | --- |
| Maintenance logs / CMMS | Work orders, replaced components | Coarse timestamps, free-text, missing failures |
| Quality inspection | Vision inspection, CMM measurements, lab assays | Delay between production and result, sparse sampling |
| Run-to-failure experiments | Test-bench degradation runs | Expensive, not representative of field conditions |
| Simulation and fault injection | Digital twin with injected faults | Sim-to-real gap |
| Alarms and operator annotations | Alarm history, shift notes | Inconsistent, biased toward visible events |
| Rule-derived labels | Thresholds on a reference signal | Risk of label leakage if features use the same signal |

#### Label Pitfalls

- **Label delay.** A lab measurement arrives hours after the sensor data it describes. Align each label to the correct production unit or time interval, and never to the time the result was recorded.
- **Label noise.** Mislabeled or ambiguously timed fault onsets blur class boundaries. Robust losses, label smoothing, and relabeling workflows help.
- **Censoring.** In run-to-failure data, many assets are removed before failure (right-censored). Treating censored runs as complete biases RUL models. Survival-analysis methods handle censoring directly.
- **Label leakage.** If the label is defined by a threshold on signal $s$ and the features include $s$ or a trivial transform of it, the model learns the labeling rule and not the physics.
- **Fault-onset ambiguity.** Samples shortly before a failure are neither clearly healthy nor clearly faulty. Common practice is to exclude a guard interval or to use graded labels.

#### Data Preparation Checklist

1. Synchronize and resample channels to a common time base.
2. Segment signals into windows and compute features. Use event-aligned or cycle-aligned windows when the process has cycles.
3. Record metadata for each sample: machine ID, batch or run ID, operating condition, timestamp, and sensor configuration. Metadata supports group-aware splitting and error analysis.
4. Handle missing values without using future information, and keep a missingness indicator when missingness is informative.
5. Fit scalers, imputers, encoders, and selectors on training data only, inside a pipeline.

---

### Splitting and Validation

Overlapping windows from the same recording are almost duplicates. Cycles from one machine share a hardware signature. A random split puts such near-duplicates on both sides and inflates scores.

| Strategy | Use When | Notes |
| --- | --- | --- |
| `GroupKFold` | Samples belong to recordings, batches, or machines | No group appears in both train and test |
| `StratifiedGroupKFold` | Groups plus class imbalance | Approximately preserves class ratios |
| Leave-one-machine-out | Goal is generalization to new assets | Most realistic for fleet deployment |
| Time-ordered split (`TimeSeriesSplit`) | Predicting the future, drifting processes | Add a gap at least as long as the longest lookback |
| Purged / embargoed splits | Overlapping windows or labels with temporal extent | Remove samples near the boundary |
| Nested cross-validation | Reporting performance after hyperparameter search | Inner loop tunes, outer loop evaluates |

Keep a final held-out test set (for example, entire machines or a later time period) that is used once after model selection.

---

### Regression

#### Problem Statement

Regression estimates $E[y\mid x]$ (or another functional such as a quantile) for continuous $y$.

#### Linear Models

Ordinary least squares (OLS) minimizes the sum of squared residuals:

$$\hat{\beta}_{OLS} = (X^\top X)^{-1}X^\top y$$

Regularized variants address collinearity (very common among sensor features) and overfitting:

| Model | Objective (added penalty) | Behavior |
| --- | --- | --- |
| Ridge | $\lambda\lVert\beta\rVert_2^2$ | Shrinks coefficients, stable under collinearity, closed form $(X^\top X+\lambda I)^{-1}X^\top y$ |
| Lasso | $\lambda\lVert\beta\rVert_1$ | Sparse solutions, performs feature selection, unstable among correlated features |
| Elastic Net | $\lambda_1\lVert\beta\rVert_1+\lambda_2\lVert\beta\rVert_2^2$ | Sparsity with grouped selection of correlated features |
| Partial Least Squares (PLS) | Projects onto latent directions maximizing covariance with $y$ | Classic chemometrics and soft-sensor method for highly collinear inputs |
| Principal Component Regression | PCA then OLS | Removes collinearity, but components are chosen without reference to $y$ |

Linear models are fast, interpretable, extrapolate predictably, and are easy to run on edge hardware. They are the standard baseline for soft sensors.

#### Nonlinear Regression

| Model | Idea | Strengths | Limitations |
| --- | --- | --- | --- |
| Polynomial / spline regression | Basis expansion of inputs | Smooth, interpretable | Feature count grows quickly, extrapolation unstable |
| k-Nearest Neighbors | Average of $k$ closest training samples | No training, local | Slow inference on large data, sensitive to scaling |
| Support Vector Regression (SVR) | $\varepsilon$-insensitive loss with kernels | Good for small, noisy data | Kernel and hyperparameter tuning, poor scaling in $n$ |
| Decision tree regressor | Piecewise-constant splits | Interpretable, handles mixed types | High variance |
| Random forest / ExtraTrees | Bagged trees | Robust, little tuning | Cannot extrapolate beyond training range |
| Gradient-boosted trees (XGBoost, LightGBM, CatBoost, scikit-learn HistGradientBoosting) | Sequentially fitted trees on residuals | Often top accuracy on tabular features | Cannot extrapolate, needs tuning |
| Gaussian process regression | Distribution over functions | Calibrated uncertainty, good with few samples | Roughly $O(n^3)$ training cost |
| Neural networks (MLP, 1-D CNN, LSTM) | Learned nonlinear mappings | Handle raw signals, multi-output | Data-hungry, harder to certify and explain |

Tree ensembles predict within the range of training targets. A tree-based RUL or drift model fed inputs beyond the training range will plateau instead of extrapolating, so physics-based or linear components are often combined with trees (for example, fit a linear trend first and model the residual with trees).

#### Loss Functions

| Loss | Formula | Effect |
| --- | --- | --- |
| Squared (L2) | $(y-\hat{y})^2$ | Estimates the conditional mean, sensitive to outliers |
| Absolute (L1) | $\lvert y-\hat{y}\rvert$ | Estimates the conditional median, robust |
| Huber | Quadratic for small errors, linear for large | Compromise between L2 and L1 |
| Quantile (pinball) | $\tau(y-\hat{q})$ if $y\ge\hat{q}$, else $(1-\tau)(\hat{q}-y)$ | Estimates the $\tau$-quantile, supports prediction intervals |
| Asymmetric / cost-weighted | Different weights for over- and under-prediction | Matches asymmetric operational cost |

#### Regression Metrics

| Metric | Formula | Notes |
| --- | --- | --- |
| MAE | $\frac{1}{n}\sum\lvert y_i-\hat{y}_i\rvert$ | Same units as target, robust |
| RMSE | $\sqrt{\frac{1}{n}\sum(y_i-\hat{y}_i)^2}$ | Penalizes large errors |
| $R^2$ | $1-\frac{\sum(y_i-\hat{y}_i)^2}{\sum(y_i-\bar{y})^2}$ | Can be negative on test data, depends on target variance |
| MAPE | $\frac{100}{n}\sum\left\lvert\frac{y_i-\hat{y}_i}{y_i}\right\rvert$ | Unstable near zero targets |
| Max error | $\max\lvert y_i-\hat{y}_i\rvert$ | Relevant for tolerance-bound quality limits |
| Pinball loss / coverage | See quantile loss | For interval or quantile models |

Report errors in engineering units and compare with a trivial baseline (predict the training mean or the previous value). An $R^2$ computed over pooled data from many operating regimes can look high even when within-regime predictions are poor, so also report per-regime errors.

#### RUL Regression Specifics

- Raw RUL labels decrease linearly to zero, but early in life a machine is effectively healthy and RUL is unobservable from sensors. A common practice is a **piecewise-linear (capped) target**, where RUL is held at a maximum value early in life.
- Late predictions (overestimating RUL) are usually costlier than early ones, so asymmetric scoring functions are common.
- Predict a distribution or interval for RUL, since a point estimate without uncertainty is hard to act on.

#### Example: Soft-Sensor Regression with Group-Aware Validation

The code builds a synthetic batch process where product quality depends nonlinearly on process variables, then compares a Ridge baseline against gradient boosting using leave-batches-out cross-validation.

```python
import numpy as np
import pandas as pd
from sklearn.ensemble import HistGradientBoostingRegressor
from sklearn.linear_model import RidgeCV
from sklearn.model_selection import GroupKFold, cross_validate
from sklearn.pipeline import Pipeline
from sklearn.preprocessing import StandardScaler

rng = np.random.default_rng(0)
frames = []
for batch in range(40):
    n = 200
    offset = rng.normal(0, 3)                       # batch-specific disturbance
    temp = rng.normal(180, 5, n) + offset
    pressure = rng.normal(2.0, 0.2, n)
    speed = rng.normal(1500, 50, n)
    quality = (0.05 * temp + 3.0 * pressure + 0.002 * speed
               + 0.0005 * (temp - 180) ** 2 + rng.normal(0, 0.3, n))
    frames.append(pd.DataFrame({
        "temp": temp, "pressure": pressure, "speed": speed,
        "temp_x_pressure": temp * pressure,
        "quality": quality, "batch": batch,
    }))
df = pd.concat(frames, ignore_index=True)

X = df.drop(columns=["quality", "batch"])
y = df["quality"]
groups = df["batch"]

models = {
    "ridge": Pipeline([("scale", StandardScaler()),
                       ("reg", RidgeCV(alphas=np.logspace(-3, 3, 13)))]),
    "hgbr": HistGradientBoostingRegressor(max_iter=300, learning_rate=0.05,
                                          random_state=0),
}
cv = GroupKFold(n_splits=5)
for name, model in models.items():
    res = cross_validate(
        model, X, y, groups=groups, cv=cv,
        scoring=("neg_mean_absolute_error", "neg_root_mean_squared_error", "r2"),
    )
    print(name,
          "MAE=%.3f" % -res["test_neg_mean_absolute_error"].mean(),
          "RMSE=%.3f" % -res["test_neg_root_mean_squared_error"].mean(),
          "R2=%.3f" % res["test_r2"].mean())
```

**Output**

The values depend on the random seed and library versions. Qualitatively, both models should achieve an error near the injected noise level ($\sigma=0.3$). The gradient-boosted model is expected to capture the quadratic temperature effect without hand-crafted features, and the Ridge model benefits from the explicit interaction term.

---

### Classification

#### Problem Statement

Classification estimates $P(y=c\mid x)$ for classes $c\in\{1,\dots,C\}$ and assigns a label, usually $\hat{y}=\arg\max_c P(y=c\mid x)$ or a thresholded decision in the binary case.

#### Core Models

**Logistic regression** (binary):

$$P(y=1\mid x) = \sigma(w^\top x+b) = \frac{1}{1+e^{-(w^\top x+b)}}$$

trained by minimizing the cross-entropy (log loss):

$$\mathcal{L} = -\frac{1}{n}\sum_{i=1}^{n}\Big[y_i\log p_i+(1-y_i)\log(1-p_i)\Big]$$

For $C$ classes, the softmax function generalizes this:

$$P(y=c\mid x)=\frac{e^{z_c}}{\sum_{k=1}^{C}e^{z_k}},\quad z_c = w_c^\top x + b_c$$

| Model | Idea | Strengths | Limitations |
| --- | --- | --- | --- |
| Logistic regression | Linear decision boundary, probabilistic output | Fast, interpretable, well-calibrated when well-specified | Linear boundary unless features are expanded |
| Linear / Quadratic Discriminant Analysis | Gaussian class-conditional densities | Closed-form, works with few samples | Gaussian assumption |
| Naive Bayes | Conditional independence of features | Very fast, small data | Independence rarely holds, probabilities poorly calibrated |
| k-Nearest Neighbors | Majority vote of neighbors | Non-parametric | Distance metric and scaling matter, slow inference |
| SVM (with kernels) | Maximum-margin boundary, hinge loss $\max(0,1-y f(x))$ | Strong on small, high-dimensional data | Scaling in $n$, uncalibrated scores without extra step |
| Decision tree | Axis-aligned recursive splits | Human-readable rules | Unstable, overfits |
| Random forest | Bagged decorrelated trees | Robust, little tuning | Large model size, probabilities need calibration |
| Gradient-boosted trees | Additive trees on loss gradients | Often best on tabular features | Hyperparameter sensitivity |
| Neural networks (MLP, 1-D CNN, TCN, LSTM) | Learned representations from features or raw signals | Scales with data, end-to-end on signals | Data and compute hungry, harder to explain |

Neural models that classify raw vibration or current signals (for example 1-D CNNs on windows or CNNs on spectrograms) move feature extraction into the network. They tend to need substantially more labeled data than feature-based classifiers, so with few labeled faults a gradient-boosted or linear model on engineered features is a strong starting point [Inference: a common empirical pattern, but dataset-dependent].

#### Multiclass and Multilabel Strategies

| Strategy | Description | Notes |
| --- | --- | --- |
| Native multiclass | Softmax, trees, kNN, and naive Bayes handle $C$ classes directly | Preferred when available |
| One-vs-Rest (OvR) | $C$ binary classifiers, pick the highest score | Scores from different classifiers may not be comparable |
| One-vs-One (OvO) | $C(C-1)/2$ pairwise classifiers, vote | Used by SVM implementations, many models |
| Binary relevance (multilabel) | One independent binary classifier per label | Ignores label correlation |
| Classifier chains | Sequence of classifiers conditioning on earlier labels | Order-dependent |
| Ordinal methods | Cumulative-link models or regression plus thresholds | For ordered health states |
| Open-set / "unknown fault" handling | Reject option with confidence threshold or novelty detector | Needed because new fault types appear in the field |

#### Classification Metrics

For a binary problem with true/false positives and negatives (TP, FP, TN, FN):

|  | Predicted Fault | Predicted Normal |
| --- | --- | --- |
| **Actual Fault** | TP | FN (missed fault) |
| **Actual Normal** | FP (false alarm) | TN |

| Metric | Formula | Interpretation |
| --- | --- | --- |
| Accuracy | $\frac{TP+TN}{TP+TN+FP+FN}$ | Misleading under imbalance |
| Precision | $\frac{TP}{TP+FP}$ | Fraction of alarms that are real |
| Recall (sensitivity, TPR) | $\frac{TP}{TP+FN}$ | Fraction of faults caught |
| Specificity | $\frac{TN}{TN+FP}$ | Fraction of normal samples correctly passed |
| $F_1$ | $\frac{2PR}{P+R}$ | Harmonic mean of precision and recall |
| $F_\beta$ | $\frac{(1+\beta^2)PR}{\beta^2P+R}$ | $\beta>1$ weights recall more |
| MCC | $\frac{TP\cdot TN-FP\cdot FN}{\sqrt{(TP+FP)(TP+FN)(TN+FP)(TN+FN)}}$ | Balanced summary, informative under imbalance |
| Balanced accuracy | $\frac{1}{2}(\text{TPR}+\text{TNR})$ | Average of per-class recall |
| ROC-AUC | Area under TPR vs. FPR curve | Threshold-free ranking quality, can look optimistic when positives are rare |
| PR-AUC / Average Precision | Area under precision vs. recall curve | Preferred when faults are rare |
| Log loss, Brier score | Penalize probabilistic error | Evaluate probability quality |

For multiclass problems, report per-class precision and recall plus the confusion matrix. Macro averaging gives each class equal weight, micro averaging pools all samples, and weighted averaging weights classes by support. Macro metrics expose poor performance on rare fault classes that micro-averaged accuracy hides.

#### Class Imbalance

In production data, faulty samples may be well under 1% of the total.

| Technique | Description | Caveats |
| --- | --- | --- |
| Class weights / cost-sensitive loss | Weight minority-class errors more heavily | Simple and effective, often the first choice |
| Undersampling the majority | Remove normal samples | Loses information, but can speed training |
| Oversampling (random, SMOTE and variants) | Duplicate or interpolate minority samples | Apply only inside training folds. Interpolating between overlapping windows from one recording produces synthetic samples that may not be physically valid [Inference] |
| Focal loss | Down-weights easy examples: $-(1-p_t)^\gamma\log p_t$ | Adds a hyperparameter $\gamma$ |
| Threshold moving | Train normally, then choose the decision threshold for the target operating point | Needs reasonably calibrated scores |
| One-class / anomaly detection | Model normal behavior only | Use when few or no fault labels exist, or as a complement |
| Data augmentation and simulation | Noise injection, time-warping, fault injection from a digital twin | Check that augmentations preserve label semantics |

Resampling changes the prior class probabilities the model sees, so predicted probabilities are shifted. Recalibrate on data with the true class prior if probabilities will be used in cost calculations.

#### Decision Thresholds and Costs

A classifier outputs scores, and the **operating point** is a separate choice. For a calibrated probability $p$, minimizing expected cost with cost $c_{FN}$ for a missed fault and $c_{FP}$ for a false alarm gives the decision rule: predict "fault" when

$$p > t^{*} = \frac{c_{FP}}{c_{FP}+c_{FN}}$$

If a missed fault is nine times as costly as a false alarm, $t^{*}=0.1$. Choose the threshold on validation data (not the test set) and verify it holds up across machines. Operator alarm fatigue sets a practical upper limit on false alarm rate, so many deployments specify a maximum false alarm rate and maximize recall subject to it.

#### Probability Calibration

A model is calibrated if, among samples assigned probability $p$, a fraction $p$ are actually positive. Boosted trees, random forests, SVMs, and neural networks often need post-hoc calibration.

- **Platt scaling** fits a logistic function to scores.
- **Isotonic regression** fits a monotone nonparametric map and needs more data.
- **Temperature scaling** rescales logits in neural networks.

Expected Calibration Error with $B$ confidence bins:

$$\text{ECE}=\sum_{b=1}^{B}\frac{\lvert S_b\rvert}{n}\,\big\lvert\,\text{acc}(S_b)-\text{conf}(S_b)\,\big\rvert$$

Evaluate calibration with reliability diagrams and the Brier score, and calibrate on data separate from that used for fitting the model.

#### Example: Imbalanced Fault Classification with Group-Aware Validation and Threshold Selection

```python
import numpy as np
from sklearn.datasets import make_classification
from sklearn.ensemble import HistGradientBoostingClassifier
from sklearn.metrics import (average_precision_score, classification_report,
                             confusion_matrix, precision_recall_curve)
from sklearn.model_selection import StratifiedGroupKFold, cross_val_predict

rng = np.random.default_rng(1)
X, y = make_classification(
    n_samples=6000, n_features=20, n_informative=8, n_redundant=4,
    weights=[0.96, 0.04], class_sep=1.0, flip_y=0.01, random_state=1,
)
groups = rng.integers(0, 60, size=len(y))      # e.g. 60 recordings or machines

clf = HistGradientBoostingClassifier(
    max_iter=300, learning_rate=0.05, class_weight="balanced", random_state=1,
)
cv = StratifiedGroupKFold(n_splits=5, shuffle=True, random_state=1)

# Out-of-fold probabilities: every sample is scored by a model that never saw its group
proba = cross_val_predict(clf, X, y, groups=groups, cv=cv,
                          method="predict_proba")[:, 1]

print("PR-AUC (average precision): %.3f" % average_precision_score(y, proba))

# Choose the threshold that maximizes recall subject to precision >= 0.60
prec, rec, thr = precision_recall_curve(y, proba)
ok = prec[:-1] >= 0.60
t_star = thr[ok][np.argmax(rec[:-1][ok])] if ok.any() else 0.5
pred = (proba >= t_star).astype(int)

print("threshold = %.3f" % t_star)
print(confusion_matrix(y, pred))
print(classification_report(y, pred, digits=3))
```

**Output**

Exact metrics vary with the data and library version. The expected qualitative result is a PR-AUC well above the positive-class prevalence of about 0.04 and a confusion matrix where the threshold trades some missed faults for a bounded false alarm rate. The `class_weight` argument of `HistGradientBoostingClassifier` is available in recent scikit-learn versions, so check the installed version. The threshold above was chosen on the same out-of-fold predictions used to report results, which is optimistic. In a real study, select the threshold on validation folds and report performance on a held-out set of machines or periods.

---

### Choosing a Model

```mermaid
flowchart TD
    A["Labeled data available?"] -->|"Very few or none"| B["Anomaly detection, physics-based models, or simulation-augmented learning"]
    A -->|"Yes"| C{"Target type?"}
    C -->|"Continuous"| D{"Data size and structure?"}
    C -->|"Categorical"| E{"Data size and structure?"}
    D -->|"Small, collinear inputs"| F["Ridge, PLS, Elastic Net, GP, SVR"]
    D -->|"Medium to large tabular features"| G["Gradient-boosted trees, random forest"]
    D -->|"Raw signals, large data"| H["1-D CNN, TCN, LSTM"]
    E -->|"Small data, need rules"| I["Logistic regression, decision tree, SVM"]
    E -->|"Medium to large tabular features"| J["Gradient-boosted trees, random forest"]
    E -->|"Raw signals or images, large data"| K["CNN, TCN, transfer learning"]
    G --> L["Check extrapolation range and monotonic trends"]
    J --> M["Check imbalance, calibration, threshold"]
```

Selection criteria beyond accuracy:

| Criterion | Question |
| --- | --- |
| Latency and memory | Does it fit the edge device's compute and RAM budget at the required sampling rate? |
| Interpretability | Must operators or auditors understand the decision? |
| Extrapolation | Will inputs leave the training range (new operating points)? |
| Data volume | Are there enough labeled examples per class and per machine? |
| Uncertainty | Does the downstream decision need probabilities or intervals? |
| Robustness | How does performance change across machines, sensors, and operating regimes? |
| Maintainability | Can the team retrain, version, and monitor it? |

---

### Regularization, Hyperparameter Tuning, and Model Selection

- **Regularization.** Penalty terms (L1, L2), tree constraints (`max_depth`, `min_samples_leaf`, `max_leaf_nodes`), boosting shrinkage (`learning_rate`) with early stopping, dropout, weight decay, and data augmentation each reduce variance.
- **Hyperparameter search.** Grid search suits few parameters, and random search is usually more efficient in larger spaces. Bayesian optimization frameworks (for example Optuna or scikit-optimize) can reduce the number of trials.
- **Nested cross-validation.** When the same folds are used to tune and to report performance, the estimate is optimistically biased. Nest the tuning inside each outer training fold.
- **Early stopping.** Use a validation block that respects group and time structure.
- **Simplicity preference.** Among models with statistically indistinguishable performance, choose the simplest (the "one standard error" rule is a common heuristic).
- **Statistical comparison.** Compare models on the same folds, and consider paired tests or confidence intervals from repeated group-wise resampling, noting that fold scores are not independent.

---

### Feature Selection and Dimensionality Reduction

| Method | Type | Notes |
| --- | --- | --- |
| Variance threshold, correlation filter | Filter | Remove constant and redundant features |
| Mutual information, ANOVA F-test | Filter | Univariate relevance |
| Recursive feature elimination | Wrapper | Model-aware, costly |
| L1 regularization, tree importances | Embedded | Selection during training |
| PCA, PLS | Projection | Reduces collinearity, loses physical meaning |
| Domain-driven selection | Expert | Retain features tied to known failure mechanisms |

Do all selection inside the cross-validation pipeline. Selecting features on the full dataset before splitting leaks label information into the evaluation.

---

### Interpretability and Explainability

CPS stakeholders (maintenance engineers, quality engineers, safety assessors) need to know why a model made a prediction.

| Method | Scope | Notes |
| --- | --- | --- |
| Linear coefficients | Global | Meaningful only for standardized, non-collinear features |
| Tree rules and feature importances | Global | Impurity-based importance is biased toward high-cardinality and correlated features |
| Permutation importance | Global | Model-agnostic, compute on held-out groups, shared importance among correlated features is split or hidden |
| Partial dependence / ICE / ALE plots | Global and local | ALE is preferred when features are correlated |
| SHAP values | Global and local | Additive attributions, efficient for trees, interpretation under correlated features requires care |
| LIME | Local | Local surrogate, can be unstable |
| Counterfactual explanations | Local | "What change would flip the prediction", must respect physical feasibility |
| Surrogate rules | Global | Fit a shallow tree to mimic a complex model |

**Sanity checks.** Confirm that important features correspond to physically plausible mechanisms (for example, bearing-defect-frequency amplitude for a bearing fault). If a model relies on identifiers or artifacts (machine signature, sensor gain, timestamp patterns), it has learned a **shortcut** that will fail on new assets.

---

### Uncertainty Quantification

| Approach | Applies To | Notes |
| --- | --- | --- |
| Probabilistic outputs (calibrated) | Classification | Requires calibration |
| Quantile regression | Regression | Train models for several quantiles, watch for quantile crossing |
| Prediction intervals from residual distributions | Regression | Assumes residual behavior is stable across regimes |
| Gaussian processes, Bayesian linear and neural models | Both | Principled but computationally heavier |
| Ensembles (bagging, deep ensembles), MC dropout | Both | Practical, often under-dispersed |
| Conformal prediction | Both | Distribution-free coverage guarantees under exchangeability, which time series and shifting data may violate, so monitor empirical coverage |
| Reject option | Classification | Abstain and escalate to a human when confidence is low |

Uncertainty estimates are most valuable where the cost of a wrong automated decision is high, and they enable a human-in-the-loop design where only low-confidence cases are reviewed.

---

### CPS-Specific Challenges

#### Distribution Shift and Generalization

Models are trained on historical data but deployed on new machines, new products, changed sensors, and different seasons.

| Shift Type | Description | Mitigation |
| --- | --- | --- |
| Covariate shift | $P(x)$ changes, $P(y\mid x)$ stable | Importance weighting, per-machine normalization, regime-aware features |
| Prior (label) shift | Fault frequency changes | Recalibrate priors and thresholds |
| Concept drift | $P(y\mid x)$ changes (wear, process modification) | Monitoring, scheduled retraining, online or incremental learning |
| Sensor drift or replacement | Gain, offset, or mounting changes | Recalibration, drift-robust or ratio features |
| Domain shift between machines | Different hardware signatures | Domain adaptation, transfer learning, train on diverse fleets |
| Sim-to-real gap | Simulated faults differ from real ones | Domain randomization, fine-tuning on a small real set |

Measure shift with population stability index (PSI), Kolmogorov–Smirnov tests, or a classifier trained to distinguish training from deployment data (a domain classifier).

#### Limited Labels

- **Transfer learning** from a related machine or from simulation, with fine-tuning on a small labeled target set.
- **Semi-supervised learning** (self-training, consistency regularization) using abundant unlabeled data.
- **Self-supervised pretraining** on unlabeled signals, followed by supervised fine-tuning.
- **Active learning** to prioritize which samples an expert should label.
- **Weak supervision** combining noisy rule-based labelers.
- **Physics-informed modeling**: include model residuals, known failure frequencies, or conservation constraints as features or loss terms to reduce the data needed.

#### Multi-Sensor and Multi-Rate Inputs

Concatenating per-modality features after separate normalization (early fusion), combining per-modality model outputs (late fusion), and attention-based fusion are the usual options. Handle missing sensors explicitly (masking, imputation, or modality dropout during training), because a deployed sensor can fail.

#### Safety and Assurance

Supervised ML components typically sit in advisory roles (alerts, scheduling support, quality prediction) and are not substituted for independent safety functions. Where ML outputs influence safety-relevant behavior, wrap them with independent plausibility checks, defined fallbacks, and documented validation, and consult the applicable functional-safety standards and regulations for the domain.

---

### Deployment and Operations

```mermaid
flowchart LR
    A["Sensors and PLCs"] --> B["Edge gateway: preprocessing and feature extraction"]
    B --> C["Inference: edge or cloud"]
    C --> D["Decision layer: alarm, setpoint advice, work order"]
    C --> E["Prediction and feature log"]
    E --> F["Monitoring: accuracy, calibration, drift"]
    F --> G{"Degraded or drifted?"}
    G -->|"Yes"| H["Retrain, recalibrate, or roll back"]
    G -->|"No"| C
    H --> I["Model registry with versioned data and code"]
    I --> C
```

**Key considerations**

- **Train–serve parity.** Features at inference must use the same causal windowing, filters, units, and missing-data rules as in training. Test with golden input-output pairs across implementations.
- **Model compression.** Quantization, pruning, distillation, and conversion to portable formats (for example ONNX or TensorFlow Lite) reduce footprint for edge devices. Tree ensembles can be compiled into compact code with specialized tools, whose availability and support vary [Unverified for any specific device].
- **Latency budget.** Total detection delay equals window length plus feature computation plus inference plus communication.
- **Monitoring without labels.** True labels arrive late or never, so track input drift, prediction-score distribution, alarm rate, and proxy metrics, and compare with delayed labels when they arrive.
- **Feedback loops.** Alarms trigger maintenance, which changes the data the model later sees. Log interventions so retraining does not learn from altered outcomes without context.
- **Versioning and reproducibility.** Store data snapshots or hashes, feature definitions, hyperparameters, code versions, and metrics with each model artifact.
- **Fallbacks.** Define behavior when inputs are missing or confidence is low (rule-based alarm, last known good model, human review).
- **Security.** Sensor spoofing and data poisoning can manipulate predictions, so add integrity checks and redundancy where the decision is consequential.

---

### Error Analysis

After computing aggregate metrics, slice the errors:

1. By machine, batch, operating condition, shift, and season.
2. By fault type and severity (early faults are typically harder than advanced ones).
3. By time relative to failure (how early does the classifier detect, and how often does it raise false alarms in healthy periods).
4. By sensor configuration or data-quality flag.
5. Inspect the highest-loss samples for label errors, sensor faults, and unmodeled regimes.

Consider reporting **detection lead time** (how long before failure the first correct alarm occurs) and **false alarms per unit time**, since sample-level metrics do not capture operational value.

---

### Common Pitfalls

1. **Random splits on grouped or overlapping data**, which leak near-duplicates into the test set.
2. **Fitting preprocessing on the full dataset** (scaling, imputation, selection, SMOTE) before splitting.
3. **Using accuracy under imbalance**, where predicting "normal" for everything scores well.
4. **Optimizing and reporting on the same data**, with no nested validation or untouched test set.
5. **Label leakage** through features that define or trivially encode the label.
6. **Shortcut learning**, where the model identifies the machine, recipe, or recording session instead of the fault.
7. **Confounded operating conditions** (faults recorded only at one speed or load).
8. **Ignoring calibration** when probabilities feed cost calculations.
9. **Extrapolating with tree models** beyond the training range.
10. **Assuming stationarity**, with no drift monitoring or retraining plan.
11. **Chasing small metric gains** with complex models while label quality remains the real bottleneck.
12. **Evaluating only on average performance**, hiding failures on rare but critical fault types or regimes.

---

### Best Practices Checklist

1. Define the decision, the costs of each error type, and the target operating point before modeling.
2. Audit labels: source, timing, noise, censoring, and potential leakage.
3. Split by group (machine, batch, recording) or time, and keep an untouched final test set.
4. Start with simple, interpretable baselines (Ridge, logistic regression, shallow trees) and a trivial reference predictor.
5. Place every data-dependent step inside a pipeline fitted on training folds only.
6. Use metrics that match the task: PR-AUC, recall at fixed false alarm rate, MCC, per-class metrics for classification, and MAE or RMSE in engineering units for regression.
7. Calibrate probabilities and choose thresholds from validation data using the cost structure.
8. Verify generalization across machines and operating conditions, not just across random samples.
9. Inspect explanations for physical plausibility and shortcut features.
10. Quantify uncertainty and define a reject or escalation path.
11. Monitor drift, calibration, and alarm rates in production, with defined retraining triggers.
12. Version data, features, code, and models for reproducibility and auditability.

**Conclusion**

Supervised regression and classification turn labeled CPS data into predictive models for quality, condition, and remaining life. Success depends less on algorithm choice than on how labels are obtained and aligned, how data is split to reflect real deployment, and how errors are weighed against operational costs. Regularized linear models and tree ensembles on well-engineered features form strong, interpretable baselines, and neural models extend them when data volume supports it. Calibrated probabilities, cost-based thresholds, uncertainty estimates, and drift monitoring convert model scores into decisions that operators can trust. Careful validation across machines and regimes distinguishes a model that works on a benchmark from one that works on the shop floor.

**Related Topics**

- Feature engineering for sensor and signal data
- Time series analysis and forecasting
- Anomaly detection and one-class learning for sparse fault labels
- Ensemble methods: bagging, boosting, and stacking
- Survival analysis and censored-data modeling for RUL
- Probability calibration and conformal prediction
- Imbalanced learning and cost-sensitive decision-making
- Model interpretability with SHAP, ALE, and counterfactuals
- Transfer learning and domain adaptation across machines
- Semi-supervised, self-supervised, and active learning
- Physics-informed machine learning and digital-twin surrogates
- Edge ML deployment, model compression, and MLOps for industrial systems
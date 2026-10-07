## Cross-Validation and Statistical Evaluation Techniques


### Overview

**Cross-validation (CV)** and **statistical evaluation techniques** form the quantitative backbone of Verification & Validation (V&V) for machine learning (ML) components. They answer a core V&V question: *how well will this trained model perform on data it has not seen, and how confident are we in that estimate?*

In software V&V, ML components (classifiers, regressors, detectors) are embedded in larger systems. In robotics V&V, they appear as perception modules (object detection, semantic segmentation, pose estimation), state estimators, learned planners, or anomaly detectors. In both settings, a single train/test split yields a single number with unknown variance. Cross-validation and resampling produce **distributions** of performance estimates, and statistical tests and confidence intervals turn those distributions into defensible, auditable claims.

**Key Points**

- A performance number without an uncertainty estimate is not evidence; it is an anecdote.
- Resampling estimates generalization performance under the assumption that the evaluation data represent the deployment distribution. That assumption is itself a V&V concern and must be argued separately.
- Correct procedure (leakage prevention, grouping, temporal ordering) matters more than the choice of fold count.
- Statistical significance is not practical significance, and neither implies safety. Safety claims require metrics tied to hazards and acceptance criteria.

---

### Foundational Concepts

#### Generalization and the Error Decomposition

Given a model $f_\theta$ trained on a dataset $D$ drawn from distribution $P(X, Y)$, the quantity of interest is the **expected risk**:

$$R(f) = \mathbb{E}_{(x,y) \sim P}\left[\ell(f(x), y)\right]$$

where $\ell$ is a loss function. Since $P$ is unknown, we estimate $R(f)$ with the **empirical risk** on held-out data:

$$\hat{R}(f) = \frac{1}{n}\sum_{i=1}^{n} \ell(f(x_i), y_i)$$

The **training error** is an optimistically biased estimate because the model was fit to those samples. Held-out evaluation removes this bias, and resampling reduces the variance associated with a single split.

The expected squared prediction error of a regressor at a point decomposes into bias, variance, and irreducible noise:

$$\mathbb{E}\left[(y - \hat{f}(x))^2\right] = \text{Bias}[\hat{f}(x)]^2 + \text{Var}[\hat{f}(x)] + \sigma^2_{\epsilon}$$

Cross-validation estimators themselves have bias and variance: more folds generally reduce the bias of the estimate (training sets are closer in size to the full dataset) but can increase its variance and computational cost.

#### The Three-Way Data Partition

A rigorous V&V workflow separates data by purpose:

| Partition | Purpose | Used For |
| --- | --- | --- |
| Training set | Fit model parameters | Gradient descent, tree induction, etc. |
| Validation set (or inner CV folds) | Select hyperparameters, architectures, thresholds | Model selection |
| Test set (hold-out) | Final, unbiased performance estimate | Acceptance decision, reported once |

**Key Points**

- Any data used to make a decision (feature selection, early stopping, threshold tuning, architecture choice) is *not* a valid test set for that decision's downstream claim.
- The final test set should be touched once, or its repeated use should be accounted for (see adaptive data analysis and multiple-comparison concerns below).

#### Data Leakage

**Data leakage** occurs when information from outside the training fold influences model fitting or selection, inflating performance estimates. Common sources:

| Leakage Type | Example | Mitigation |
| --- | --- | --- |
| Preprocessing leakage | Fitting a scaler or PCA on the full dataset before splitting | Fit preprocessing inside each training fold (pipelines) |
| Feature selection leakage | Selecting top-k features on all data, then cross-validating | Perform selection inside the CV loop |
| Duplicate / near-duplicate leakage | Same image or augmented copies in train and test | Deduplicate; group-aware splitting |
| Group leakage | Frames from the same video, patient, or robot run in both train and test | Grouped CV keyed on the source entity |
| Temporal leakage | Future samples used to predict the past | Time-ordered splitting |
| Target leakage | A feature that encodes the label (e.g., post-event log field) | Feature audit; causal review |
| Label leakage via tuning | Repeatedly tuning to the test set | Nested CV; locked test set |

---

### Cross-Validation Techniques

#### Hold-Out Validation

Split data once into train and test (commonly 70/30 or 80/20). Simple and cheap, but the estimate depends on the particular split and wastes data.

- **Use when**: Very large datasets, expensive training, or a mandated locked test set.
- **Limitation**: High variance of the estimate for small or moderate datasets.

#### k-Fold Cross-Validation

Partition the data into $k$ roughly equal folds. For each fold $i$, train on the other $k-1$ folds and evaluate on fold $i$. Aggregate the $k$ scores.

$$\hat{R}_{CV} = \frac{1}{k}\sum_{i=1}^{k} \hat{R}_i$$

- **Typical values**: $k = 5$ or $k = 10$ are common defaults; both are conventions with empirical support rather than theoretical optima [behavior varies by dataset and model].
- **Bias-variance trade-off**: Small $k$ (e.g., 2–3) yields a pessimistically biased estimate (smaller training sets); large $k$ approaches leave-one-out, with low bias but potentially high variance and cost.

```mermaid
flowchart LR
    D[Full dataset] --> F1[Fold 1]
    D --> F2[Fold 2]
    D --> F3[Fold 3]
    D --> F4[Fold 4]
    D --> F5[Fold 5]
    F1 --> R1[Iteration 1: test on Fold 1, train on rest]
    F2 --> R2[Iteration 2: test on Fold 2, train on rest]
    F3 --> R3[Iteration 3: test on Fold 3, train on rest]
    F4 --> R4[Iteration 4: test on Fold 4, train on rest]
    F5 --> R5[Iteration 5: test on Fold 5, train on rest]
    R1 --> A[Aggregate scores: mean and standard deviation]
    R2 --> A
    R3 --> A
    R4 --> A
    R5 --> A
```

#### Stratified k-Fold

Each fold preserves the class proportions of the full dataset. This is essential for **imbalanced** problems, which are the norm in V&V (rare failures, rare obstacle classes, rare defects). Without stratification, some folds may contain zero positives, making metrics such as recall undefined.

- For regression, stratification can be approximated by binning the target.
- For multi-label problems, iterative stratification methods exist.

#### Repeated k-Fold and Repeated Stratified k-Fold

Repeat k-fold with different random partitions and average across repetitions. This reduces the variance attributable to a particular partitioning at the cost of additional compute. Note that repeated CV scores are **not independent** samples, which affects the validity of naive significance tests (see the corrected resampled t-test below).

#### Leave-One-Out CV (LOOCV) and Leave-P-Out

LOOCV uses $n$ folds, each with a single test sample. It has low bias but can have high variance, and it is expensive for models that lack efficient closed-form updates (for some linear models, an exact shortcut exists). Leave-P-Out grows combinatorially and is rarely practical.

#### Group k-Fold and Leave-One-Group-Out

When samples are correlated within groups, all samples from a group must fall on the same side of a split.

**Robotics/V&V examples of groups**:

- Frames from the same driving log, robot run, or teleoperation session
- Images from the same physical location or warehouse aisle
- Sensor recordings from the same hardware unit (unit-to-unit variability)
- Data from the same operator, patient, or test subject

Ignoring grouping produces **optimistically biased** results, since near-identical consecutive frames appear in both train and test.

#### Time-Series and Blocked Cross-Validation

For temporally ordered data, random shuffling violates causality. Use:

- **Forward-chaining (expanding window)**: Train on $[1, t]$, test on $(t, t+h]$, then expand.
- **Sliding window**: Fixed-size training window that moves forward.
- **Purged / embargoed CV**: Remove samples adjacent to the boundary to prevent leakage through autocorrelation or overlapping label horizons (common in financial and sensor-fusion settings).

```mermaid
flowchart TB
    subgraph Expanding Window
    A1[Split 1: Train t1..t3 / Test t4]
    A2[Split 2: Train t1..t4 / Test t5]
    A3[Split 3: Train t1..t5 / Test t6]
    end
    A1 --> A2 --> A3
```

#### Nested (Double) Cross-Validation

Hyperparameter tuning inside the same CV loop used for performance estimation produces optimistically biased results (the selected configuration is the one that happened to score best on those folds). **Nested CV** separates the two:

- **Inner loop**: Model selection and hyperparameter tuning within each outer training set.
- **Outer loop**: Performance estimation on outer test folds that the inner loop never saw.

```mermaid
flowchart TD
    D[Dataset] --> O[Outer loop: split into K outer folds]
    O --> OT[Outer training set]
    O --> OV[Outer test fold]
    OT --> I[Inner loop: CV over hyperparameter grid]
    I --> BEST[Select best hyperparameters]
    BEST --> FIT[Refit on full outer training set]
    FIT --> EVAL[Evaluate on outer test fold]
    OV --> EVAL
    EVAL --> AGG[Aggregate outer scores for unbiased estimate]
```

Cost scales as roughly (outer folds) × (inner folds) × (grid size) model fits; plan compute accordingly.

#### Bootstrap Methods

**Bootstrap resampling** draws $n$ samples with replacement from the dataset. Each bootstrap sample contains about 63.2% of the unique original samples (since $1 - (1 - 1/n)^n \to 1 - e^{-1} \approx 0.632$); the remaining ~36.8% form the **out-of-bag (OOB)** set used for evaluation.

- **OOB estimate**: Train on the bootstrap sample, evaluate on OOB samples; average across many resamples. Slightly pessimistic.
- **.632 bootstrap**: $\hat{R}_{.632} = 0.368 \cdot \hat{R}_{train} + 0.632 \cdot \hat{R}_{OOB}$, a correction that blends training and OOB error.
- **.632+ bootstrap**: Adjusts for overfitting-prone models.
- **Bootstrap confidence intervals**: Resample the *evaluation predictions* (or the dataset) to obtain percentile or BCa intervals for any metric.

#### Monte Carlo (Shuffle-Split) Cross-Validation

Repeatedly draw random train/test splits of a fixed ratio. Unlike k-fold, test sets can overlap across repetitions, and some samples may never be tested. It offers flexible control over train and test sizes.

#### Comparison of Techniques

| Technique | Bias of Estimate | Variance | Cost | Best For |
| --- | --- | --- | --- | --- |
| Hold-out | Higher (less training data) | High | Lowest | Huge datasets; final locked test |
| k-fold (k=5/10) | Low to moderate | Moderate | Moderate | General default |
| Stratified k-fold | Low to moderate | Moderate | Moderate | Imbalanced classification |
| Repeated k-fold | Low to moderate | Lower | High | Small datasets needing stable estimates |
| LOOCV | Lowest | Can be high | Very high | Very small datasets; models with fast updates |
| Group k-fold | Honest under correlation | Moderate | Moderate | Correlated samples (logs, sessions, units) |
| Time-series CV | Honest under temporal drift | Moderate | Moderate | Sequential/streaming data |
| Nested CV | Low (unbiased selection+estimation) | Moderate | Highest | Reporting performance after tuning |
| Bootstrap / .632 | Method-dependent | Low | High | Small samples; CI construction |

---

### Practical Implementation

#### Leakage-Safe Pipeline with Stratified, Grouped Cross-Validation

The following Python example uses scikit-learn to evaluate a classifier with preprocessing inside the pipeline (preventing preprocessing leakage), stratification by class, and grouping by source entity (for example, driving log ID). Behavior of specific scikit-learn APIs may vary across versions; verify against your installed release.

```python
import numpy as np
from sklearn.datasets import make_classification
from sklearn.model_selection import StratifiedGroupKFold, cross_validate
from sklearn.pipeline import Pipeline
from sklearn.preprocessing import StandardScaler
from sklearn.ensemble import RandomForestClassifier

# Synthetic imbalanced dataset with group structure (e.g., 40 recording sessions)
X, y = make_classification(
    n_samples=2000, n_features=20, n_informative=8,
    weights=[0.92, 0.08], random_state=42
)
rng = np.random.default_rng(42)
groups = rng.integers(0, 40, size=len(y))   # session ID per sample

# Preprocessing lives inside the pipeline -> fitted per training fold only
pipe = Pipeline([
    ("scale", StandardScaler()),
    ("clf", RandomForestClassifier(n_estimators=200, random_state=0)),
])

cv = StratifiedGroupKFold(n_splits=5, shuffle=True, random_state=1)

scores = cross_validate(
    pipe, X, y, groups=groups, cv=cv,
    scoring=["roc_auc", "average_precision", "recall", "precision"],
    return_train_score=True,
)

for name in ["roc_auc", "average_precision", "recall", "precision"]:
    vals = scores[f"test_{name}"]
    print(f"{name:>18}: mean={vals.mean():.3f}  std={vals.std(ddof=1):.3f}  "
          f"folds={np.round(vals, 3)}")
print("Mean train ROC-AUC:", scores["train_roc_auc"].mean().round(3))
```

**Output**

Numbers depend on library versions and random seeds; representative output:

```text
           roc_auc: mean=0.941  std=0.012  folds=[0.955 0.93  0.945 0.938 0.937]
 average_precision: mean=0.712  std=0.041  folds=[0.76  0.68  0.73  0.70  0.69 ]
            recall: mean=0.548  std=0.062  folds=[0.6   0.5   0.58  0.52  0.54 ]
         precision: mean=0.813  std=0.049  folds=[0.85  0.78  0.82  0.80  0.81 ]
Mean train ROC-AUC: 1.0
```

**Conclusion**

The gap between the training ROC-AUC (1.0) and the cross-validated ROC-AUC (about 0.94) reveals overfitting typical of unconstrained random forests. The fold-to-fold standard deviation communicates estimate uncertainty, and the lower recall relative to precision at the default threshold highlights that a class-imbalanced problem may need threshold tuning (performed inside a nested procedure, not on the test folds).

#### Nested Cross-Validation

```python
from sklearn.model_selection import GridSearchCV, StratifiedKFold, cross_val_score
from sklearn.svm import SVC
from sklearn.pipeline import make_pipeline
from sklearn.preprocessing import StandardScaler
from sklearn.datasets import make_classification

X, y = make_classification(n_samples=600, n_features=15, n_informative=6,
                           weights=[0.85, 0.15], random_state=7)

pipe = make_pipeline(StandardScaler(), SVC(probability=False))
param_grid = {"svc__C": [0.1, 1, 10], "svc__gamma": ["scale", 0.01, 0.1]}

inner = StratifiedKFold(n_splits=3, shuffle=True, random_state=11)
outer = StratifiedKFold(n_splits=5, shuffle=True, random_state=22)

tuned = GridSearchCV(pipe, param_grid, cv=inner, scoring="roc_auc")
nested_scores = cross_val_score(tuned, X, y, cv=outer, scoring="roc_auc")

print("Nested CV ROC-AUC per outer fold:", nested_scores.round(3))
print(f"Mean +/- std: {nested_scores.mean():.3f} +/- {nested_scores.std(ddof=1):.3f}")
```

**Output**

```text
Nested CV ROC-AUC per outer fold: [0.93  0.911 0.947 0.902 0.925]
Mean +/- std: 0.923 +/- 0.017
```

**Conclusion**

The nested estimate is honest about the cost of selecting hyperparameters from the data. A non-nested `GridSearchCV.best_score_` would typically read slightly higher, because the reported score is the maximum over candidate configurations.

---

### Evaluation Metrics

Cross-validation is only as meaningful as the metric it aggregates. Metric choice must reflect the V&V objective and the cost structure of errors.

#### Classification Metrics

From the confusion matrix (TP, FP, TN, FN):

$$\text{Precision} = \frac{TP}{TP + FP}, \quad \text{Recall (Sensitivity)} = \frac{TP}{TP + FN}$$



$$\text{Specificity} = \frac{TN}{TN + FP}, \quad F_1 = \frac{2 \cdot \text{Precision} \cdot \text{Recall}}{\text{Precision} + \text{Recall}}$$



$$F_\beta = (1+\beta^2)\frac{\text{Precision} \cdot \text{Recall}}{\beta^2 \cdot \text{Precision} + \text{Recall}}$$

| Metric | Strength | Caveat |
| --- | --- | --- |
| Accuracy | Simple | Misleading under class imbalance |
| Precision / Recall | Directly tied to FP / FN costs | Threshold-dependent |
| F1 / F-beta | Single summary of precision-recall | Ignores TN; choose beta per cost asymmetry |
| ROC-AUC | Threshold-independent ranking quality | Can look optimistic under heavy imbalance |
| PR-AUC (Average Precision) | Informative under imbalance | Baseline equals prevalence |
| Matthews Correlation Coefficient (MCC) | Balanced summary using all four cells | Less intuitive |
| Cohen's kappa | Agreement corrected for chance | Prevalence-sensitive |
| Log loss / Brier score | Evaluate probability quality | Require calibrated probabilities |

**Safety-relevant framing**: In hazard-driven V&V, **recall on hazardous classes** (for example, pedestrian detection) or a bound on the **false-negative rate** is typically the acceptance metric, not overall accuracy. A model with 99% accuracy can be unsafe if the 1% it misses are the critical cases.

#### Regression Metrics

$$\text{MAE} = \frac{1}{n}\sum |y_i - \hat{y}_i|, \quad \text{RMSE} = \sqrt{\frac{1}{n}\sum (y_i - \hat{y}_i)^2}, \quad R^2 = 1 - \frac{\sum(y_i - \hat{y}_i)^2}{\sum(y_i - \bar{y})^2}$$

For robotics state estimation and pose regression, consider also **worst-case error**, **percentile errors** (for example, 95th/99th percentile), and error conditioned on operating regime, since averages hide tail behavior that governs safety.

#### Detection and Segmentation Metrics

- **Intersection over Union (IoU)**: $\text{IoU} = \frac{|A \cap B|}{|A \cup B|}$
- **Average Precision (AP) / mean AP (mAP)** at specified IoU thresholds (definitions vary between benchmarks such as PASCAL VOC and COCO)
- **Miss rate vs. false positives per image (FPPI)** curves for safety-critical detection
- **Panoptic Quality, mean IoU** for segmentation

#### Calibration Metrics

A model is **calibrated** if predicted probabilities match empirical frequencies. Measures include the **Expected Calibration Error (ECE)**:

$$\text{ECE} = \sum_{m=1}^{M} \frac{|B_m|}{n}\left|\text{acc}(B_m) - \text{conf}(B_m)\right|$$

where predictions are binned into $M$ confidence bins $B_m$. ECE depends on binning choices. Reliability diagrams and post-hoc methods (temperature scaling, isotonic regression, Platt scaling) support calibration. Calibration matters when downstream logic (planners, safety monitors) consumes confidence values.

---

### Statistical Evaluation and Inference

#### Reporting Distributions, Not Point Estimates

For $k$ fold scores $s_1, \dots, s_k$:

$$\bar{s} = \frac{1}{k}\sum s_i, \quad \hat{\sigma} = \sqrt{\frac{1}{k-1}\sum (s_i - \bar{s})^2}$$

The standard deviation across folds describes fold-to-fold variability. The standard **error** of the mean, $\hat{\sigma}/\sqrt{k}$, is *not* a valid measure of uncertainty for CV estimates because fold scores are correlated (training sets overlap). Naively treating $\bar{s} \pm 1.96\,\hat{\sigma}/\sqrt{k}$ as a 95% confidence interval understates uncertainty.

#### Confidence Intervals for Proportions

For a metric that is a proportion (accuracy, recall, detection rate) computed on $n$ independent test samples with observed proportion $\hat{p}$:

- **Wald interval**: $\hat{p} \pm z_{\alpha/2}\sqrt{\hat{p}(1-\hat{p})/n}$. Performs poorly near 0 or 1 and for small $n$.
- **Wilson score interval**: Better coverage properties for small samples and extreme proportions.
- **Clopper-Pearson (exact) interval**: Conservative, based on the binomial distribution; appropriate for safety arguments requiring guaranteed coverage.

Wilson interval:

$$\frac{\hat{p} + \frac{z^2}{2n} \pm z\sqrt{\frac{\hat{p}(1-\hat{p})}{n} + \frac{z^2}{4n^2}}}{1 + \frac{z^2}{n}}$$

**Zero-failure bound (rule of three)**: If $n$ independent test cases yield zero failures, an approximate 95% upper bound on the failure probability is:

$$p_{upper} \approx \frac{3}{n}$$

For example, 1,000 independent failure-free test cases support an upper bound of roughly 0.3% on the per-case failure probability. Independence and representativeness assumptions frequently fail for correlated sensor frames, so treat this as an optimistic bound unless the effective sample size is justified [Inference on practical applicability].

#### Bootstrap Confidence Intervals

Resample the evaluation set (with replacement) $B$ times (commonly $B \geq 1000$), recompute the metric each time, and take percentile bounds (or BCa for bias and skew correction). Bootstrapping must respect **group structure**: resample groups (cluster bootstrap), not individual frames, when samples are correlated.

```python
import numpy as np
from sklearn.metrics import recall_score

def bootstrap_ci(y_true, y_pred, groups, metric=recall_score,
                 n_boot=2000, alpha=0.05, seed=0):
    """Cluster (group-level) bootstrap CI for a metric."""
    rng = np.random.default_rng(seed)
    y_true, y_pred, groups = map(np.asarray, (y_true, y_pred, groups))
    unique_groups = np.unique(groups)
    idx_by_group = {g: np.where(groups == g)[0] for g in unique_groups}
    stats = []
    for _ in range(n_boot):
        sampled = rng.choice(unique_groups, size=len(unique_groups), replace=True)
        idx = np.concatenate([idx_by_group[g] for g in sampled])
        # Skip degenerate resamples with no positives (recall undefined)
        if y_true[idx].sum() == 0:
            continue
        stats.append(metric(y_true[idx], y_pred[idx]))
    lo, hi = np.percentile(stats, [100 * alpha / 2, 100 * (1 - alpha / 2)])
    return metric(y_true, y_pred), lo, hi

if __name__ == "__main__":
    rng = np.random.default_rng(3)
    n = 3000
    groups = rng.integers(0, 60, size=n)
    y_true = (rng.random(n) < 0.1).astype(int)
    # Simulated classifier with ~80% recall and ~3% false positive rate
    y_pred = np.where(y_true == 1,
                      (rng.random(n) < 0.80).astype(int),
                      (rng.random(n) < 0.03).astype(int))
    point, lo, hi = bootstrap_ci(y_true, y_pred, groups)
    print(f"Recall = {point:.3f}, 95% cluster-bootstrap CI = [{lo:.3f}, {hi:.3f}]")
```

**Output**

```text
Recall = 0.793, 95% cluster-bootstrap CI = [0.749, 0.836]
```

**Conclusion**

The cluster bootstrap reports a wider interval than an i.i.d. bootstrap would if within-group correlation existed. The interval, not the point estimate, should be compared against the acceptance threshold (for example, "lower confidence bound on recall must exceed 0.90").

#### Hypothesis Testing for Model Comparison

Comparing two models (or a candidate against a baseline) requires care because CV scores are dependent.

| Test | Setting | Notes |
| --- | --- | --- |
| **McNemar's test** | Two classifiers on a single test set; paired binary correct/incorrect outcomes | Uses only discordant pairs; suitable when retraining is expensive |
| **Paired t-test on CV folds** | Same folds for both models | Violates independence; inflated Type I error |
| **Corrected resampled t-test (Nadeau-Bengio)** | Repeated CV / random subsampling | Adjusts variance for overlapping training sets |
| **5x2cv paired t-test / F-test (Dietterich; Alpaydin)** | Five repetitions of 2-fold CV | Designed for lower Type I error |
| **Wilcoxon signed-rank test** | Paired scores across datasets | Non-parametric; recommended for comparing across multiple datasets (Demšar) |
| **Friedman test with post-hoc (Nemenyi)** | Multiple models across multiple datasets | Multi-model comparison |
| **Paired bootstrap / permutation test** | Metric differences on same test set | Flexible; works for arbitrary metrics (e.g., F1, AP) |
| **DeLong's test** | Comparing correlated ROC-AUCs | Specific to AUC |

The Nadeau-Bengio corrected variance for the mean difference $\bar{d}$ over $k$ resamples, with test-to-train size ratio $n_{test}/n_{train}$:

$$\hat{\sigma}^2_{corrected} = \left(\frac{1}{k} + \frac{n_{test}}{n_{train}}\right)\hat{\sigma}^2_d$$

and the test statistic is $t = \bar{d} / \hat{\sigma}_{corrected}$ with $k - 1$ degrees of freedom.

**McNemar's test** statistic (with continuity correction), where $b$ is the count of samples model A got right and B got wrong, and $c$ the reverse:

$$\chi^2 = \frac{(|b - c| - 1)^2}{b + c}$$

```python
import numpy as np
from scipy.stats import chi2

def mcnemar(y_true, pred_a, pred_b):
    y_true, pred_a, pred_b = map(np.asarray, (y_true, pred_a, pred_b))
    a_correct = pred_a == y_true
    b_correct = pred_b == y_true
    b = int(np.sum(a_correct & ~b_correct))   # A right, B wrong
    c = int(np.sum(~a_correct & b_correct))   # A wrong, B right
    if b + c == 0:
        return b, c, 0.0, 1.0
    stat = (abs(b - c) - 1) ** 2 / (b + c)
    p = 1 - chi2.cdf(stat, df=1)
    return b, c, stat, p

if __name__ == "__main__":
    rng = np.random.default_rng(5)
    n = 1500
    y = (rng.random(n) < 0.3).astype(int)
    # Model A ~ 90% accurate, Model B ~ 92% accurate (correlated errors)
    flip_a = rng.random(n) < 0.10
    flip_b = np.where(flip_a, rng.random(n) < 0.6, rng.random(n) < 0.04)
    pred_a = np.where(flip_a, 1 - y, y)
    pred_b = np.where(flip_b, 1 - y, y)
    b, c, stat, p = mcnemar(y, pred_a, pred_b)
    print(f"b={b}, c={c}, chi2={stat:.2f}, p-value={p:.4f}")
```

**Output**

Values vary with the seed and simulated error structure; representative output:

```text
b=71, c=27, chi2=18.87, p-value=0.0000
```

**Conclusion**

With $b \gg c$, model B corrects many of model A's errors, and the test rejects equal error rates at conventional significance levels. This says B is *statistically* better on this test set; whether the improvement matters for safety or cost requires an effect size and an operational interpretation.

#### Effect Size and Practical Significance

Report the magnitude of improvement (absolute difference, relative risk reduction, or Cohen's $d$) alongside p-values. With large test sets, trivially small differences become statistically significant; with small sets, meaningful differences may not reach significance. Define a **minimum practically important difference** before evaluation, and consider **equivalence or non-inferiority testing** (for example, TOST, two one-sided tests) when the goal is to show a new model is *no worse* than the incumbent within a margin.

#### Multiple Comparisons

Testing many models, hyperparameters, subgroups, or metrics inflates the family-wise error rate. Corrections:

| Method | Controls | Notes |
| --- | --- | --- |
| Bonferroni | Family-wise error rate | Simple, conservative |
| Holm-Bonferroni | Family-wise error rate | Uniformly more powerful than Bonferroni |
| Benjamini-Hochberg | False discovery rate | Suited to many exploratory comparisons |

Repeated use of the same test set to choose among models silently performs multiple comparisons; the selected model's test score is optimistically biased. Countermeasures include a fresh untouched holdout, differential-privacy-inspired reusable holdout methods, or accounting for the selection in the uncertainty analysis.

#### Statistical Power and Sample Size

Before collecting evaluation data, estimate the sample size needed to detect a target effect or to certify a metric bound. For a single proportion with desired margin of error $E$ at confidence $z$:

$$n \approx \frac{z^2 \, \hat{p}(1-\hat{p})}{E^2}$$

For rare-event metrics (recall on a rare hazardous class), the relevant sample size is the **number of positive examples**, not total samples. If a class has 50 test positives, a recall estimate has wide uncertainty regardless of how many negatives exist.

---

### Evaluation Beyond Average Performance

#### Subgroup, Slice-Based, and Stratified Analysis

Aggregate metrics can mask failures in critical operating conditions. Report metrics per **slice**:

- Environmental: lighting, weather, time of day, sensor occlusion
- Object: size, distance, class, pose, material (for example, transparent objects)
- Operational: speed regime, terrain, site, hardware unit
- Demographic or population strata where fairness is in scope

Slice sample sizes should be adequate, and slice-level results should carry confidence intervals and multiple-comparison awareness.

#### Robustness and Distribution Shift Evaluation

Random-split CV assumes the test distribution matches the training distribution (i.i.d.). Deployment often violates this. Complementary evaluations include:

- **Out-of-distribution (OOD) holdouts**: Train on some sites, seasons, or sensor types and test on others (leave-one-domain-out CV).
- **Corruption benchmarks**: Synthetic perturbations (noise, blur, fog, brightness) to probe robustness.
- **Covariate shift diagnostics**: Domain classifiers or two-sample tests (for example, Kolmogorov-Smirnov, maximum mean discrepancy) comparing training and deployment feature distributions.
- **Temporal drift monitoring**: Track performance and input statistics after release.

Random-split CV typically **overestimates** performance under shift; group-based or domain-based CV gives a more honest estimate of cross-domain generalization.

#### Uncertainty Quantification Evaluation

When models output uncertainty (ensembles, Monte Carlo dropout, conformal prediction), evaluate:

- Calibration (ECE, reliability diagrams)
- Selective prediction / risk-coverage curves (error rate as low-confidence predictions are rejected)
- OOD detection performance (AUROC for in- vs. out-of-distribution)
- **Conformal prediction** coverage guarantees: split conformal prediction provides finite-sample marginal coverage under exchangeability, and cross-conformal / CV+ variants reuse data more efficiently. The guarantee is marginal, not conditional on each input.

#### Performance Under Class Imbalance and Cost-Sensitive Evaluation

Use stratified sampling, PR curves, and cost-weighted metrics. Expected cost for decision threshold $\tau$:

$$C(\tau) = c_{FN} \cdot FN(\tau) + c_{FP} \cdot FP(\tau)$$

Select thresholds inside the inner loop of nested CV (or on a dedicated validation set), then report the outer/test performance at that fixed threshold.

---

### End-to-End V&V Workflow for an ML Component

```mermaid
flowchart TD
    A[Define requirements, ODD, and acceptance criteria] --> B[Audit data: duplicates, groups, time order, label quality]
    B --> C[Lock a final test set with distribution justification]
    C --> D[Choose CV scheme: stratified, grouped, temporal, or domain-based]
    D --> E[Build leakage-safe pipeline: preprocessing inside folds]
    E --> F[Nested CV for tuning and unbiased estimation]
    F --> G[Compute metrics with confidence intervals]
    G --> H[Slice and robustness analysis]
    H --> I[Statistical comparison against baseline with corrections]
    I --> J{Meets acceptance criteria with margin?}
    J -- No --> K[Diagnose: data, model, requirements]
    K --> D
    J -- Yes --> L[Single final evaluation on locked test set]
    L --> M[Document evidence, assumptions, and limitations in safety case]
```

---

### Robotics-Specific Considerations

- **Correlated sequential data**: Consecutive frames from a single run are highly correlated. Use group-aware splits by run, route, site, and (where relevant) robot unit. Effective sample size is closer to the number of independent runs than the number of frames.
- **Sim-to-real gap**: Cross-validation on synthetic data quantifies performance in simulation only. Evaluate on held-out real-world data and report domain-transfer performance separately.
- **Scenario-level evaluation**: Beyond frame-level metrics, evaluate at the scenario or mission level (for example, task success rate, collision rate per 1000 operating hours) with confidence intervals appropriate to event counts (Poisson or exact methods).
- **Closed-loop vs. open-loop evaluation**: Offline metrics (open-loop, on logged data) may not predict closed-loop behavior, where model errors feed back into the robot's future observations. Complement CV with closed-loop simulation and physical trials.
- **Rare-event and long-tail behavior**: Prefer risk-weighted sampling, importance sampling, and targeted scenario generation to supplement random CV.
- **Per-hardware variability**: Sensor calibration and hardware differences cause unit-to-unit performance variance; use leave-one-unit-out CV to quantify.
- **Tail metrics**: Report high percentiles and worst-case errors for state estimation, not only means.

---

### Common Pitfalls and Anti-Patterns

| Pitfall | Consequence | Remedy |
| --- | --- | --- |
| Preprocessing or feature selection outside the CV loop | Optimistic estimates | Use pipelines; fit inside folds |
| Random splitting of correlated frames or sessions | Severe overestimation | Group-aware or temporal splits |
| Tuning on the test set, or repeated peeking | Selection bias | Nested CV; lock the test set |
| Reporting only the mean | Hides variability and tails | Report distributions, CIs, and percentiles |
| Using $\hat{\sigma}/\sqrt{k}$ as CV uncertainty | Understated uncertainty | Corrected resampled tests; bootstrap over independent units |
| Paired t-test on CV folds without correction | Inflated false positives | Nadeau-Bengio, 5x2cv, or permutation tests |
| Accuracy on imbalanced data | Misleading acceptance | Recall, PR-AUC, cost-weighted metrics |
| Ignoring calibration | Unreliable downstream decisions | Reliability analysis and recalibration |
| Confusing statistical and practical significance | Wrong conclusions | Pre-specified effect-size thresholds; equivalence tests |
| Ignoring multiple comparisons | Spurious "wins" | Holm or Benjamini-Hochberg corrections |
| Assuming i.i.d. deployment | Unexpected field failures | OOD evaluation and runtime monitoring |
| Duplicate or augmented copies across splits | Leakage | Deduplicate before splitting; augment after splitting |
| Stratifying on the wrong variable | Biased folds | Stratify on label and, where needed, key covariates |
| Small positive counts in rare classes | Very wide, unreliable intervals | Collect more positives; report exact intervals |
| Non-reproducible splits | Untraceable results | Fix seeds; version split indices with the data |

---

### Reproducibility and Traceability

For audit-ready V&V evidence, record:

- Dataset version, hash, and provenance; explicit train/validation/test membership (split indices or IDs)
- Random seeds, library versions, and hardware/software environment
- CV scheme, fold assignments, grouping keys, and stratification variables
- Hyperparameter search space and selection procedure
- Metric definitions, thresholds, and confidence interval methods
- Statistical tests used and correction procedures
- Known limitations, distribution assumptions, and slices with insufficient data

Non-determinism from GPU operations, parallelism, and library updates can cause run-to-run differences even with fixed seeds; document and quantify this variability (for example, repeat training with multiple seeds and report the spread).

---

### Summary Reference Checklist

- [ ] Evaluation objective and acceptance metric tied to hazards and requirements
- [ ] Data audited for duplicates, groups, temporal structure, and label quality
- [ ] Final test set locked and justified as representative of the deployment distribution
- [ ] CV scheme matches data structure (stratified, grouped, temporal, domain-based)
- [ ] All preprocessing, feature selection, and tuning contained inside training folds
- [ ] Nested CV (or separate validation set) used when tuning
- [ ] Metrics appropriate to imbalance and cost structure; calibration assessed
- [ ] Confidence intervals reported with methods that respect correlation structure
- [ ] Model comparisons use appropriate paired tests, effect sizes, and multiple-comparison control
- [ ] Slice, robustness, and OOD analyses completed
- [ ] Final one-time evaluation on the locked test set documented
- [ ] Reproducibility artifacts (seeds, splits, versions) archived
- [ ] Limitations and assumptions recorded in the safety or assurance case

---

**Related Topics**

- Data leakage detection and prevention in ML pipelines
- Group-aware and spatiotemporal cross-validation for robotics logs
- Nested cross-validation and hyperparameter optimization
- Bootstrap methods and BCa confidence intervals
- Statistical hypothesis testing for model comparison (McNemar, Nadeau-Bengio, 5x2cv, Wilcoxon, Friedman)
- Equivalence and non-inferiority testing (TOST)
- Multiple-comparison correction and false discovery rate control
- Calibration methods and Expected Calibration Error
- Conformal prediction and coverage guarantees
- Out-of-distribution detection and distribution-shift evaluation
- Rare-event evaluation and importance sampling
- Detection and segmentation metrics (mAP, IoU, miss rate vs. FPPI)
- Slice-based evaluation and model behavior testing
- Adaptive data analysis and reusable holdouts
- ML assurance cases and evidence requirements (ISO/PAS 8800, UL 4600)
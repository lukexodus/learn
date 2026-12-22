## Ensemble Methods: Random Forests and Gradient Boosting


### Introduction

An **ensemble method** combines many base learners into one predictor that is usually more accurate and more stable than any single member. This item covers the two dominant tree-ensemble families for tabular data:

- **Random Forests (RF)** train many decorrelated decision trees in parallel on resampled data and average (regression) or vote (classification) their outputs. This is **bagging** with extra randomization, and it mainly reduces variance.
- **Gradient Boosting (GB)** trains shallow trees sequentially, each one correcting the errors of the current ensemble by following the negative gradient of a loss function. It mainly reduces bias, and modern implementations add strong regularization. The best-known implementations are XGBoost, LightGBM, CatBoost, and scikit-learn's `HistGradientBoosting*`.

A **decision tree** (CART) recursively partitions the feature space with axis-aligned splits of the form $x_j \le s$, so that each region (leaf) holds a constant prediction. Splits are chosen to maximize impurity reduction: Gini impurity $G=1-\sum_c p_c^2$ or entropy $H=-\sum_c p_c\log p_c$ for classification, and variance (squared-error) reduction for regression. A single deep tree has low bias but high variance, which is the weakness that ensembling addresses.

In Cyber-Physical Systems (CPS) and Industry 4.0, tree ensembles are a standard first choice for feature-based models because they handle heterogeneous, nonlinear, partly redundant features (spectral band powers, rolling statistics, process setpoints, categorical machine states) with little preprocessing.

| CPS Application | Task | Typical Ensemble Use |
| --- | --- | --- |
| Fault detection and diagnosis | Classification | RF or GB on vibration, current, and process features |
| Soft sensors and quality prediction | Regression | GB on process variables, with monotonic constraints |
| Remaining Useful Life (RUL) estimation | Regression | GB or RF on health-indicator features, often with a capped target |
| Predictive maintenance alerts | Imbalanced classification | Class-weighted GB with a cost-based threshold |
| Energy and load forecasting | Regression | GB on lag, calendar, and weather features |
| Anomaly detection | Unsupervised | Isolation Forest, or RF-based proximity and novelty scores |
| Surrogate modeling of simulators | Regression | RF or GB approximating a digital-twin output |
| Feature ranking for engineers | Analysis | Permutation importance and SHAP on tree ensembles |

**Key Points**

- Bagging (RF) reduces variance by averaging decorrelated deep trees. Boosting (GB) reduces bias by adding shallow trees that fit the remaining error.
- RF is robust with little tuning. GB usually reaches higher accuracy on tabular features but needs careful tuning of learning rate, tree size, and regularization.
- Neither family extrapolates beyond the range of training targets, which matters for trending degradation signals and new operating points.
- Sensor data is grouped (machine, batch, recording) and time-ordered, so validation must be group-aware or time-aware. Out-of-bag (OOB) estimates and the random validation split inside some early-stopping implementations leak information when samples are near-duplicates.
- Probabilities from tree ensembles are often poorly calibrated and require post-hoc calibration before use in cost-based decisions.
- Inference cost is the number of trees times tree depth, which is cheap enough for many edge gateways, but model size and latency must be budgeted.

---

### Why Ensembles Work

#### Bias–Variance View

For squared error, the expected prediction error splits into squared bias, variance, and irreducible noise $\sigma^2_\varepsilon$:

$$E\big[(y-\hat f(x))^2\big]=\text{Bias}^2+\text{Variance}+\sigma^2_\varepsilon$$

Averaging $B$ identically distributed estimators, each with variance $\sigma^2$ and pairwise correlation $\rho$, gives:

$$\text{Var}\left(\frac{1}{B}\sum_{b=1}^{B}\hat f_b\right)=\rho\,\sigma^2+\frac{1-\rho}{B}\,\sigma^2$$

Two consequences follow:

1. Adding trees ($B\to\infty$) removes only the second term. The floor $\rho\sigma^2$ remains.
2. Lowering the **correlation between trees** lowers that floor. Random forests do this by bootstrap sampling and by random feature subsets at every split.

Boosting attacks the other term. A single shallow tree (a "weak learner") has high bias, and each boosting round reduces bias by fitting what the ensemble still gets wrong.

#### Ensemble Taxonomy

| Family | Training | Main Effect | Examples |
| --- | --- | --- | --- |
| Bagging | Parallel, on bootstrap samples | Variance reduction | Bagged trees, Random Forest, ExtraTrees |
| Boosting | Sequential, each learner depends on the previous | Bias reduction | AdaBoost, Gradient Boosting, XGBoost, LightGBM, CatBoost |
| Stacking | Meta-learner trained on base-model predictions | Combines heterogeneous models | Stacked generalization |
| Voting / averaging | Simple or weighted combination | Variance reduction, robustness | Soft-voting classifiers |

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 780 360" width="780" height="360" role="img" aria-labelledby="bbt bbd">
<title id="bbt">Bagging vs. Boosting (svg_diagram)</title>
<desc id="bbd">Left: bagging trains trees in parallel on bootstrap samples and averages them. Right: boosting trains trees sequentially, each fitted to the residual errors of the ensemble so far.</desc>
<rect width="780" height="360" fill="#ffffff" />
<text x="390" y="24" text-anchor="middle" font-family="sans-serif" font-size="16" font-weight="bold" fill="#222222">Bagging vs. Boosting (svg_diagram)</text>
<line x1="390" y1="40" x2="390" y2="345" stroke="#cccccc" stroke-width="1" stroke-dasharray="5,5" />

<text x="195" y="52" text-anchor="middle" font-family="sans-serif" font-size="14" font-weight="bold" fill="`#1f77b4`">Bagging / Random Forest (parallel)</text>

<rect x="20" y="150" width="90" height="50" rx="6" fill="`#e8f1fa`" stroke="`#1f77b4`" />

<text x="65" y="172" text-anchor="middle" font-family="sans-serif" font-size="12" fill="`#222222`">Training</text>

<text x="65" y="188" text-anchor="middle" font-family="sans-serif" font-size="12" fill="`#222222`">data</text>

<rect x="150" y="70" width="100" height="40" rx="6" fill="`#d6e8f7`" stroke="`#1f77b4`" />

<text x="200" y="94" text-anchor="middle" font-family="sans-serif" font-size="12" fill="`#222222`">Tree 1 (boot. 1)</text>

<rect x="150" y="150" width="100" height="40" rx="6" fill="`#d6e8f7`" stroke="`#1f77b4`" />

<text x="200" y="174" text-anchor="middle" font-family="sans-serif" font-size="12" fill="`#222222`">Tree 2 (boot. 2)</text>

<rect x="150" y="230" width="100" height="40" rx="6" fill="`#d6e8f7`" stroke="`#1f77b4`" />

<text x="200" y="254" text-anchor="middle" font-family="sans-serif" font-size="12" fill="`#222222`">Tree B (boot. B)</text>

<text x="200" y="215" text-anchor="middle" font-family="sans-serif" font-size="16" fill="`#555555`">...</text>

<rect x="300" y="150" width="70" height="50" rx="6" fill="`#fdf2dc`" stroke="`#ff7f0e`" />

<text x="335" y="171" text-anchor="middle" font-family="sans-serif" font-size="12" fill="`#222222`">Average</text>

<text x="335" y="187" text-anchor="middle" font-family="sans-serif" font-size="12" fill="`#222222`">or vote</text>

<line x1="110" y1="165" x2="148" y2="95" stroke="`#444444`" stroke-width="1.5" marker-end="url(#arr)" />

<line x1="110" y1="175" x2="148" y2="170" stroke="`#444444`" stroke-width="1.5" marker-end="url(#arr)" />

<line x1="110" y1="185" x2="148" y2="245" stroke="`#444444`" stroke-width="1.5" marker-end="url(#arr)" />

<line x1="250" y1="90" x2="298" y2="165" stroke="`#444444`" stroke-width="1.5" marker-end="url(#arr)" />

<line x1="250" y1="170" x2="298" y2="175" stroke="`#444444`" stroke-width="1.5" marker-end="url(#arr)" />

<line x1="250" y1="250" x2="298" y2="190" stroke="`#444444`" stroke-width="1.5" marker-end="url(#arr)" />

<text x="195" y="310" text-anchor="middle" font-family="sans-serif" font-size="12" fill="`#444444`">Deep, decorrelated trees: variance falls</text>

<text x="585" y="52" text-anchor="middle" font-family="sans-serif" font-size="14" font-weight="bold" fill="`#2ca02c`">Gradient Boosting (sequential)</text>

<rect x="405" y="150" width="80" height="50" rx="6" fill="`#e9f6e9`" stroke="`#2ca02c`" />

<text x="445" y="172" text-anchor="middle" font-family="sans-serif" font-size="12" fill="`#222222`">F0 =</text>

<text x="445" y="188" text-anchor="middle" font-family="sans-serif" font-size="12" fill="`#222222`">constant</text>

<rect x="520" y="150" width="80" height="50" rx="6" fill="`#d5ecd5`" stroke="`#2ca02c`" />

<text x="560" y="172" text-anchor="middle" font-family="sans-serif" font-size="12" fill="`#222222`">Tree 1 fits</text>

<text x="560" y="188" text-anchor="middle" font-family="sans-serif" font-size="12" fill="`#222222`">residuals</text>

<rect x="630" y="150" width="80" height="50" rx="6" fill="`#d5ecd5`" stroke="`#2ca02c`" />

<text x="670" y="172" text-anchor="middle" font-family="sans-serif" font-size="12" fill="`#222222`">Tree 2 fits</text>

<text x="670" y="188" text-anchor="middle" font-family="sans-serif" font-size="12" fill="`#222222`">residuals</text>

<text x="735" y="180" text-anchor="middle" font-family="sans-serif" font-size="16" fill="`#555555`">...</text>

<line x1="485" y1="175" x2="518" y2="175" stroke="`#444444`" stroke-width="1.5" marker-end="url(#arr)" />

<line x1="600" y1="175" x2="628" y2="175" stroke="`#444444`" stroke-width="1.5" marker-end="url(#arr)" />

<rect x="520" y="240" width="190" height="34" rx="6" fill="`#fdf2dc`" stroke="`#ff7f0e`" />

<text x="615" y="262" text-anchor="middle" font-family="sans-serif" font-size="12" fill="`#222222`">F = F0 + v*T1 + v*T2 + ...</text>

<text x="585" y="310" text-anchor="middle" font-family="sans-serif" font-size="12" fill="`#444444`">Shallow trees, shrinkage v: bias falls</text>

</svg>

---

### Ensemble Learning Workflow for CPS

```mermaid
flowchart LR
    A["Define task, labels, cost of errors"] --> B["Windowing and feature engineering"]
    B --> C["Group-aware or time-aware split"]
    C --> D["Baselines: linear model, single tree"]
    D --> E["Random Forest: robust reference"]
    E --> F["Gradient Boosting: tuned candidate"]
    F --> G["Early stopping and hyperparameter search"]
    G --> H["Evaluation: metrics, calibration, error slices"]
    H --> I["Interpretation: permutation importance, SHAP"]
    I --> J["Compression and deployment: edge or cloud"]
    J --> K["Drift monitoring and retraining"]
    K --> B
```

---

### Random Forests

#### Algorithm

For $b=1,\dots,B$:

1. Draw a **bootstrap sample** of size $n$ from the training set, sampling with replacement.
2. Grow a tree on the sample. At **each node**, choose a random subset of $m_{try}$ features and pick the best split among only those features.
3. Grow the tree deep (often to purity or to a small `min_samples_leaf`) without pruning.

Prediction:

$$\hat f_{RF}(x)=\frac{1}{B}\sum_{b=1}^{B}T_b(x)\quad\text{(regression)},\qquad \hat y=\text{majority vote or }\arg\max_c\frac{1}{B}\sum_b \hat p_{b,c}(x)\quad\text{(classification)}$$

Libraries typically average the per-tree class probabilities, which gives soft voting.

Two sources of randomness decorrelate the trees: bootstrap resampling and per-split feature subsampling. The classical guidance is $m_{try}\approx\sqrt{d}$ for classification and $d/3$ for regression, but library defaults differ (for example, scikit-learn's regressor defaults to all features), so treat $m_{try}$ as a tunable parameter.

#### Out-of-Bag Estimation

Each bootstrap sample contains about $1-(1-1/n)^n\to 1-e^{-1}\approx 63.2\%$ of the distinct training points. The remaining roughly 36.8% are **out-of-bag (OOB)** for that tree. Predicting each sample using only the trees that did not see it gives an almost free generalization estimate without a separate validation set.

OOB estimates assume samples are independent. In CPS data, overlapping windows from the same recording are near-duplicates, so a sample's near-twin may be in the tree's bootstrap sample and the OOB score becomes optimistic. Use group-aware cross-validation for reported performance and treat OOB as a convenience diagnostic only.

#### Key Hyperparameters

| Parameter | Effect | Guidance |
| --- | --- | --- |
| `n_estimators` (trees) | More trees reduce variance and plateau | Hundreds to a few thousand, limited by latency and size |
| `max_features` ($m_{try}$) | Lower values decorrelate trees but weaken each one | Tune over a range such as $\sqrt d$ to $d/2$ |
| `max_depth`, `min_samples_leaf` | Control tree size and smoothness | Larger leaves smooth predictions and shrink the model, which helps noisy sensor data |
| `max_samples` | Bootstrap sample fraction | Lower values speed training and further decorrelate trees |
| `class_weight` (`balanced_subsample`) | Cost-sensitive learning | Recomputed per bootstrap sample, useful for rare faults |
| `bootstrap` | Sampling with or without replacement | Disabled in ExtraTrees by default |
| `criterion` | Gini, entropy, squared error, absolute error | Usually a minor effect |

RF is comparatively insensitive to hyperparameters, which makes it a dependable reference model.

#### Variants

| Variant | Idea | Notes |
| --- | --- | --- |
| ExtraTrees (Extremely Randomized Trees) | Random split thresholds, usually no bootstrap | Faster training, smoother decision boundaries, often competitive |
| Quantile Regression Forest | Keeps the full distribution of training targets in leaves | Gives prediction intervals, available in dedicated packages |
| Balanced / weighted RF | Per-tree class balancing | Helps with rare faults |
| Isolation Forest | Random partitioning isolates anomalies in fewer splits | Unsupervised anomaly score |
| Oblique / rotation forests | Splits on feature combinations | Useful when informative directions are not axis-aligned |
| Random survival forests | Handle censored time-to-event data | Relevant for run-to-failure data with censoring |

#### Feature Importance

| Method | Description | Caveat |
| --- | --- | --- |
| Mean Decrease in Impurity (MDI) | Sum of impurity reductions from splits on a feature | Biased toward high-cardinality or continuous features, computed on training data |
| Permutation importance | Drop in a held-out metric when a feature's values are shuffled | Model-agnostic. Correlated features share or mask importance |
| Conditional permutation, grouped permutation | Permute within strata or permute correlated groups together | Better under correlation |
| SHAP (TreeSHAP) | Additive per-prediction attributions | Interpretation under correlated features requires care |

Compute permutation importance on **held-out groups**, and permute groups of correlated features (for example all spectral features from one sensor) when the question is "does this sensor matter".

#### Strengths and Limitations

- Strengths: little tuning, robust to outliers and irrelevant features, handles mixed scales, built-in nonlinearity and interaction modeling, parallel training, useful diagnostics.
- Limitations: large models (deep trees times many estimators), cannot extrapolate, piecewise-constant predictions, less accurate than tuned boosting on many tabular benchmarks, and uncalibrated probabilities (probability estimates are pulled toward 0.5 by averaging).

---

### Gradient Boosting

#### Functional Gradient Descent

Boosting builds an additive model in stages:

$$F_M(x)=F_0(x)+\nu\sum_{m=1}^{M}h_m(x)$$

where each $h_m$ is a small tree and $\nu\in(0,1]$ is the **learning rate (shrinkage)**. The algorithm performs gradient descent in function space:

1. Initialize with the best constant: $F_0=\arg\min_\gamma\sum_i L(y_i,\gamma)$.
2. For $m=1,\dots,M$:
   - Compute **pseudo-residuals**, the negative gradient of the loss at the current model:



     $$r_{im}=-\left.\frac{\partial L(y_i,F(x_i))}{\partial F(x_i)}\right|_{F=F_{m-1}}$$
   - Fit a regression tree $h_m$ to $\{(x_i,r_{im})\}$, giving leaf regions $R_{jm}$.
   - Optimize each leaf value: $\gamma_{jm}=\arg\min_\gamma\sum_{x_i\in R_{jm}}L\big(y_i,F_{m-1}(x_i)+\gamma\big)$.
   - Update: $F_m(x)=F_{m-1}(x)+\nu\sum_j\gamma_{jm}\mathbf 1(x\in R_{jm})$.

```mermaid
flowchart TD
    A["Initialize F0 as best constant"] --> B["Compute pseudo-residuals from current model"]
    B --> C["Fit a shallow tree to the pseudo-residuals"]
    C --> D["Optimize leaf values for the loss"]
    D --> E["Update model: F = F + learning_rate * tree"]
    E --> F{"Validation metric still improving?"}
    F -->|"Yes"| B
    F -->|"No: early stopping"| G["Final ensemble"]
```

#### Losses and Their Pseudo-Residuals

| Task | Loss $L(y,F)$ | Pseudo-residual | Notes |
| --- | --- | --- | --- |
| Regression (squared error) | $\tfrac12(y-F)^2$ | $y-F$ | Fits the conditional mean, outlier-sensitive |
| Regression (absolute error) | $\lvert y-F\rvert$ | $\operatorname{sign}(y-F)$ | Conditional median, robust |
| Regression (Huber) | Quadratic near zero, linear in the tails | Clipped residual | Compromise, needs a threshold parameter |
| Quantile (pinball) | $\tau(y-F)$ if $y\ge F$, else $(1-\tau)(F-y)$ | $\tau$ if $y\ge F$, else $\tau-1$ | Prediction intervals and asymmetric cost |
| Binary classification (log loss) | $-[y\log p+(1-y)\log(1-p)]$, $p=\sigma(F)$ | $y-p$ | $F$ is the log-odds |
| Multiclass | Softmax cross-entropy | $y_c-p_c$ per class | One tree per class per round |
| Count data | Poisson or Tweedie deviance | Loss-specific | Event counts, claims, failures per period |
| Ranking | LambdaRank-type objectives | Loss-specific | Prioritizing assets or alarms |
| Custom | Any twice-differentiable loss | Supplied gradient and Hessian | Asymmetric over/under-prediction cost |

Custom objectives let engineers encode operating cost directly, for example penalizing late RUL predictions more heavily than early ones.

#### Second-Order Boosting and Regularization (XGBoost-Style)

XGBoost approximates the loss with a second-order Taylor expansion. With gradients $g_i=\partial_{\hat y}l(y_i,\hat y_i)$ and Hessians $h_i=\partial^2_{\hat y}l(y_i,\hat y_i)$, the regularized objective for a new tree with $T$ leaves and leaf weights $w_j$ is:

$$\mathcal{L}\approx\sum_{j=1}^{T}\Big[G_jw_j+\tfrac12(H_j+\lambda)w_j^2\Big]+\gamma T,\qquad G_j=\sum_{i\in I_j}g_i,\ H_j=\sum_{i\in I_j}h_i$$

The optimal leaf weight is:

$$w_j^{*}=-\frac{G_j}{H_j+\lambda}$$

and the gain of splitting a node into left and right children is:

$$\text{Gain}=\tfrac12\left[\frac{G_L^2}{H_L+\lambda}+\frac{G_R^2}{H_R+\lambda}-\frac{(G_L+G_R)^2}{H_L+H_R+\lambda}\right]-\gamma$$

Here $\lambda$ is L2 regularization on leaf weights and $\gamma$ is the minimum gain required to split (a complexity penalty per leaf). A split with negative gain is pruned.

#### Implementation Landscape

| Library | Distinguishing Features | Notes |
| --- | --- | --- |
| scikit-learn `GradientBoosting*` | Exact greedy splits, classic API | Slower on large data |
| scikit-learn `HistGradientBoosting*` | Histogram binning, native missing-value and categorical support, optional early stopping | Fast, good default inside scikit-learn pipelines |
| XGBoost | Second-order objective, regularization, sparsity-aware splits, histogram and exact algorithms, GPU support | Mature, widely deployed |
| LightGBM | Histogram-based, **leaf-wise** (best-first) growth, GOSS (gradient-based one-side sampling), EFB (exclusive feature bundling), native categorical handling | Very fast on large data, leaf-wise growth can overfit small data without `min_data_in_leaf` and `num_leaves` limits |
| CatBoost | **Ordered boosting** and ordered target statistics to reduce target leakage, symmetric (oblivious) trees, strong categorical handling | Often good defaults, symmetric trees give fast inference |

Defaults and parameter names change between versions, so check the documentation of the installed version.

#### Key Hyperparameters

| Parameter (LightGBM / XGBoost names) | Effect | Guidance |
| --- | --- | --- |
| `learning_rate` / `eta` ($\nu$) | Step size per tree | Small values (0.01–0.1) with more trees generalize better, at a training-time cost |
| `n_estimators` / `num_boost_round` | Number of rounds | Set large and let **early stopping** pick it |
| `num_leaves`, `max_depth` | Tree complexity | Shallow trees (depth 3–8) capture low-order interactions, and deeper trees capture higher-order ones |
| `min_child_samples` (`min_data_in_leaf`) / `min_child_weight` | Minimum evidence per leaf | Key regularizer against fitting noise and near-duplicate windows |
| `subsample` / `bagging_fraction` | Row sampling per tree (stochastic gradient boosting) | 0.5–0.9 often helps generalization and speed |
| `colsample_bytree` / `feature_fraction` | Feature sampling | Reduces correlation between trees, helps with many redundant features |
| `reg_lambda`, `reg_alpha` | L2 and L1 on leaf weights | Smooths predictions |
| `gamma` / `min_split_gain` | Minimum gain to split | Prunes weak splits |
| `scale_pos_weight`, class weights | Imbalance handling | Interacts with probability calibration |
| `max_bin` | Histogram resolution | Lower values speed up training and regularize |
| `monotone_constraints` | Enforce monotone feature effects | Encodes physical prior knowledge |

A common tuning order is: fix a moderate learning rate and use early stopping to find the number of trees, then tune tree size and leaf constraints, then sampling and regularization, and finally lower the learning rate and retrain for the final model.

#### Special Capabilities Useful in CPS

- **Monotonic constraints**: force the prediction to be non-decreasing or non-increasing in selected features (for example, wear should never decrease predicted risk as accumulated load grows). This makes models physically consistent and often improves robustness.
- **Native missing-value handling**: the learner routes missing values down a learned default direction. This is convenient for sensor dropouts, but if missingness is informative or differs between training and deployment, it can become a shortcut.
- **Interaction constraints**: restrict which features may appear together in a tree, which encodes known independence.
- **Categorical features**: native handling (LightGBM, CatBoost, HistGradientBoosting) avoids one-hot explosion for machine type, recipe, or shift.
- **Sample weights**: weight rare faults, recent data, or reliable labels.
- **Quantile and distributional objectives**: prediction intervals from quantile loss or distributional boosting.
- **Continued training and warm starts**: add trees to an existing model, with the caveat that the original validation data is no longer independent.

#### Strengths and Limitations

- Strengths: typically top accuracy on tabular features, flexible losses, native handling of heterogeneous data, good speed with histogram methods, and rich regularization.
- Limitations: sensitive to hyperparameters, can overfit noise and near-duplicate samples, cannot extrapolate, sequential training limits parallelism across trees (parallelism is within a tree), and probability outputs need calibration.

---

### Random Forest vs. Gradient Boosting

| Aspect | Random Forest | Gradient Boosting |
| --- | --- | --- |
| Training | Parallel across trees | Sequential across trees |
| Tree depth | Deep (low bias, high variance each) | Shallow (high bias each) |
| Main effect | Variance reduction | Bias reduction |
| Tuning effort | Low | Moderate to high |
| Overfitting with more trees | Plateaus, rarely worsens | Can overfit, so early stopping is needed |
| Sensitivity to label noise | More robust | More sensitive (later trees chase noise) |
| Typical accuracy on tabular features | Strong | Often the strongest |
| Probability quality | Under-confident, needs calibration | Often over-confident or distorted, needs calibration |
| Model size | Large (deep trees) | Smaller per tree, many trees |
| Interpretability tools | Importance, partial dependence, SHAP | Same, plus monotonic constraints |
| Extrapolation | None | None |

Which one wins depends on the dataset, so compare both under identical group-aware validation [Inference: commonly observed pattern, not a rule].

```mermaid
flowchart TD
    A["Tabular features available?"] -->|"Yes"| B{"Label noise or small data?"}
    A -->|"No: raw signals, large data"| C["Consider 1-D CNN or TCN, keep tree model as baseline"]
    B -->|"High"| D["Random Forest or ExtraTrees with larger leaves"]
    B -->|"Low to moderate"| E["Gradient Boosting with early stopping"]
    D --> F{"Inputs may leave the training range?"}
    E --> F
    F -->|"Yes"| G["Add linear trend or physics model, model the residual with trees"]
    F -->|"No"| H{"Physical monotonic relationships known?"}
    H -->|"Yes"| I["Gradient Boosting with monotonic constraints"]
    H -->|"No"| J["Tune, calibrate, and validate per machine"]
    G --> J
    I --> J
```

---

### Validation and Leakage Control for Ensembles

Both families fit training data very closely: a deep forest or a long boosting run can memorize near-duplicate windows. That makes leakage-aware evaluation essential.

| Risk | Mechanism | Remedy |
| --- | --- | --- |
| Window leakage | Overlapping windows from one recording appear in train and test | `GroupKFold`, `StratifiedGroupKFold`, leave-one-machine-out |
| OOB optimism | OOB samples have near-twins in the tree's bootstrap sample | Report group-wise CV, not OOB |
| Internal early-stopping leakage | A random validation split inside `fit` mixes groups | Pass an explicit group-based validation set |
| Time leakage | Future information in features or splits | `TimeSeriesSplit` with a gap at least as long as the longest lookback |
| Tuning leakage | Tuning and reporting on the same folds | Nested cross-validation, or an untouched final test set (whole machines or later period) |
| Preprocessing leakage | Scalers, imputers, selectors, resamplers fitted on all data | Put every data-dependent step in a pipeline fitted on training folds |
| Shortcut learning | Trees pick up machine identity, sensor gain, or timestamp artifacts | Leave-one-machine-out, inspect importance and SHAP for non-physical drivers |

Tree models are scale-invariant, so scaling is not needed for the trees themselves, but it still matters if the same features feed a linear or neural baseline.

---

### Practical Implementation

#### Example: Random Forest Fault Classifier with Group-Aware Validation

The code builds an imbalanced synthetic fault dataset with recording identifiers, evaluates a random forest with group-aware cross-validation, and computes permutation importance on held-out groups.

```python
import numpy as np
import pandas as pd
from sklearn.datasets import make_classification
from sklearn.ensemble import RandomForestClassifier
from sklearn.inspection import permutation_importance
from sklearn.metrics import average_precision_score, roc_auc_score
from sklearn.model_selection import (GroupShuffleSplit, StratifiedGroupKFold,
                                     cross_val_predict)

rng = np.random.default_rng(0)
X, y = make_classification(
    n_samples=6000, n_features=16, n_informative=6, n_redundant=3,
    weights=[0.94, 0.06], class_sep=1.0, flip_y=0.01, random_state=0,
)
cols = [f"f{i}" for i in range(X.shape[1])]
X = pd.DataFrame(X, columns=cols)
groups = rng.integers(0, 60, size=len(y))        # e.g. recording or machine ids

rf = RandomForestClassifier(
    n_estimators=400, min_samples_leaf=5, max_features="sqrt",
    class_weight="balanced_subsample", oob_score=True,
    n_jobs=-1, random_state=0,
)

# Group-aware out-of-fold probabilities
cv = StratifiedGroupKFold(n_splits=5, shuffle=True, random_state=0)
proba = cross_val_predict(rf, X, y, groups=groups, cv=cv,
                          method="predict_proba")[:, 1]
print("Group-CV PR-AUC: %.3f | ROC-AUC: %.3f"
      % (average_precision_score(y, proba), roc_auc_score(y, proba)))

# OOB score for comparison (can be optimistic with grouped, overlapping data)
rf.fit(X, y)
print("OOB accuracy: %.3f" % rf.oob_score_)

# Permutation importance on held-out groups
gss = GroupShuffleSplit(n_splits=1, test_size=0.25, random_state=0)
tr, te = next(gss.split(X, y, groups))
rf.fit(X.iloc[tr], y[tr])
pi = permutation_importance(rf, X.iloc[te], y[te], scoring="average_precision",
                            n_repeats=10, random_state=0, n_jobs=-1)
imp = pd.Series(pi.importances_mean, index=cols).sort_values(ascending=False)
print(imp.head(6).round(4))
```

**Output**

Exact values depend on the seed and library versions. Qualitatively, the group-wise PR-AUC is well above the positive prevalence of about 0.06, and the permutation importance concentrates on the informative features (the redundant and noise features score near zero). Impurity-based `feature_importances_` would typically spread weight more broadly because it is computed on training data.

#### Example: Gradient Boosting with Group-Based Early Stopping and Monotonic Constraints

This example uses LightGBM (requires the `lightgbm` package). The validation set is built by holding out whole batches so early stopping does not see near-duplicates of training samples.

```python
import numpy as np
import pandas as pd
import lightgbm as lgb
from sklearn.metrics import mean_absolute_error
from sklearn.model_selection import GroupShuffleSplit

rng = np.random.default_rng(1)
frames = []
for batch in range(50):
    n = 150
    offset = rng.normal(0, 2.0)                       # batch-level disturbance
    temp = rng.normal(180, 5, n) + offset
    pressure = rng.normal(2.0, 0.2, n)
    wear = rng.uniform(0, 1, n)                       # tool wear index
    quality = (0.04 * temp + 3.0 * pressure - 4.0 * wear      # wear lowers quality
               + 0.0004 * (temp - 180) ** 2 + rng.normal(0, 0.3, n))
    frames.append(pd.DataFrame({"temp": temp, "pressure": pressure,
                                "wear": wear, "quality": quality,
                                "batch": batch}))
df = pd.concat(frames, ignore_index=True)

X = df[["temp", "pressure", "wear"]]
y = df["quality"]
groups = df["batch"]

# Hold out whole batches: test first, then validation from the remaining batches
outer = GroupShuffleSplit(n_splits=1, test_size=0.2, random_state=0)
dev, test = next(outer.split(X, y, groups))
inner = GroupShuffleSplit(n_splits=1, test_size=0.2, random_state=1)
tr_rel, va_rel = next(inner.split(X.iloc[dev], y.iloc[dev], groups.iloc[dev]))
tr, va = dev[tr_rel], dev[va_rel]

model = lgb.LGBMRegressor(
    n_estimators=2000, learning_rate=0.03, num_leaves=15,
    min_child_samples=40, subsample=0.8, subsample_freq=1,
    colsample_bytree=0.8, reg_lambda=1.0,
    monotone_constraints=[0, 0, -1],     # quality must not increase with wear
    random_state=0, verbose=-1,
)
model.fit(
    X.iloc[tr], y.iloc[tr],
    eval_set=[(X.iloc[va], y.iloc[va])], eval_metric="l1",
    callbacks=[lgb.early_stopping(100), lgb.log_evaluation(0)],
)
pred = model.predict(X.iloc[test])
print("best iteration:", model.best_iteration_)
print("test MAE: %.3f" % mean_absolute_error(y.iloc[test], pred))
```

**Output**

The best iteration is chosen automatically by early stopping, and the test MAE should approach the injected noise level (about 0.24 for Gaussian noise with $\sigma=0.3$). The monotonic constraint guarantees that the fitted function is non-increasing in `wear`, even where noisy data would otherwise suggest local reversals. Parameter names and callback APIs can change between LightGBM versions.

#### Example: Handling Extrapolation with a Trend Plus Tree Residual Model

Tree ensembles predict within the range of training targets. When a degradation signal trends beyond training, the forest plateaus. A linear (or physics-based) component captures the trend, and the trees model the remainder.

```python
import numpy as np
from sklearn.ensemble import RandomForestRegressor
from sklearn.linear_model import LinearRegression
from sklearn.metrics import mean_absolute_error

rng = np.random.default_rng(2)
n = 1000
t = np.arange(n)                                    # cumulative operating time
load = rng.uniform(0.3, 1.0, n)                     # operating-condition variable
y = 0.02 * t + 5.0 * load + rng.normal(0, 0.3, n)   # linear drift plus load effect
X = np.column_stack([t, load])

train, test = t < 800, t >= 800                     # test lies beyond the training range

rf = RandomForestRegressor(n_estimators=300, min_samples_leaf=3,
                           random_state=0, n_jobs=-1).fit(X[train], y[train])

trend = LinearRegression().fit(X[train][:, [0]], y[train])
resid_rf = RandomForestRegressor(n_estimators=300, min_samples_leaf=3,
                                 random_state=0, n_jobs=-1)
resid_rf.fit(X[train], y[train] - trend.predict(X[train][:, [0]]))

pred_plain = rf.predict(X[test])
pred_hybrid = trend.predict(X[test][:, [0]]) + resid_rf.predict(X[test])
print("plain RF MAE:  %.2f" % mean_absolute_error(y[test], pred_plain))
print("hybrid MAE:    %.2f" % mean_absolute_error(y[test], pred_hybrid))
```

**Output**

The plain forest underpredicts increasingly as time moves past the training range (its predictions flatten near the last training values), so its MAE is large. The hybrid model continues the trend and reaches an error near the noise level. In real systems, replace the raw time index with physically meaningful cumulative variables (energy throughput, cycle count) and prefer a physics-based trend when one is available.

#### Example: Prediction Intervals with Quantile Gradient Boosting

```python
import numpy as np
from sklearn.ensemble import HistGradientBoostingRegressor

rng = np.random.default_rng(3)
n = 4000
x = rng.uniform(0, 10, n)
y = 2 * x + rng.normal(0, 0.5 + 0.3 * x)            # heteroscedastic noise
X = x.reshape(-1, 1)
tr, te = np.arange(n) < 3000, np.arange(n) >= 3000

lo = HistGradientBoostingRegressor(loss="quantile", quantile=0.1, max_iter=200).fit(X[tr], y[tr])
hi = HistGradientBoostingRegressor(loss="quantile", quantile=0.9, max_iter=200).fit(X[tr], y[tr])

lo_p, hi_p = lo.predict(X[te]), hi.predict(X[te])
coverage = np.mean((y[te] >= lo_p) & (y[te] <= hi_p))
print("empirical coverage of the 10-90 interval: %.3f" % coverage)
```

**Output**

The empirical coverage should land near the nominal 80%, and the interval widens with $x$ because the quantile models adapt to heteroscedastic noise. Independently trained quantile models can cross (the lower prediction exceeding the upper), so check and repair crossings. Under distribution shift, coverage degrades, so monitor it in production.

#### Example: Stacking with Out-of-Fold Predictions

Stacking trains a meta-learner on the out-of-fold predictions of diverse base models. The folds must respect groups, or the meta-learner sees optimistic base-model outputs.

```python
from sklearn.ensemble import (RandomForestClassifier, StackingClassifier,
                              HistGradientBoostingClassifier)
from sklearn.linear_model import LogisticRegression
from sklearn.model_selection import GroupKFold

folds = list(GroupKFold(n_splits=5).split(X, y, groups))   # explicit group-aware splits
stack = StackingClassifier(
    estimators=[("rf", RandomForestClassifier(300, min_samples_leaf=5, n_jobs=-1, random_state=0)),
                ("hgb", HistGradientBoostingClassifier(random_state=0))],
    final_estimator=LogisticRegression(max_iter=1000),
    cv=folds, stack_method="predict_proba",
)
# Evaluate the whole stack on separate held-out groups (nested), never on the folds used to build it.
```

Stacking adds training cost, latency, and complexity, and the gain over a single well-tuned booster is often small, so it should be justified by measured improvement on held-out machines [Inference: commonly reported experience, dataset-dependent].

---

### Imbalance, Calibration, and Decision Thresholds

- **Class weighting** is the usual first approach: `class_weight="balanced_subsample"` for forests and `scale_pos_weight` (XGBoost, LightGBM) or class weights for boosting. Resampling (undersampling, SMOTE-type oversampling) must be applied inside training folds only. Interpolating between overlapping windows of one recording can create physically implausible samples [Inference].
- **Probability calibration**: forest probabilities are averages of leaf fractions and tend to be pulled away from 0 and 1, while boosted probabilities can be distorted by class weights and early stopping. Calibrate with Platt scaling (sigmoid) or isotonic regression on data not used for fitting, and check reliability diagrams and the Brier score. Reweighting classes shifts the implied prior, so recalibrate on data with the true class prior before using probabilities in cost calculations.
- **Threshold choice**: for a calibrated probability $p$, with cost $c_{FN}$ for a missed fault and $c_{FP}$ for a false alarm, predict "fault" when:

$$p>t^{*}=\frac{c_{FP}}{c_{FP}+c_{FN}}$$

Choose the threshold on validation data and verify it across machines. Many deployments instead fix a maximum false-alarm rate (to limit operator alarm fatigue) and maximize recall subject to it.

---

### Interpretability

| Tool | Use | Caveat |
| --- | --- | --- |
| Permutation importance (held-out groups) | Global ranking of features or feature groups | Correlated features split or hide importance |
| TreeSHAP | Exact Shapley-value attributions for tree ensembles, global and local | Attribution among correlated features depends on the value-function choice, so interpret with care |
| Partial dependence, ICE, ALE | Effect of a feature on predictions | ALE is preferred when features are correlated |
| Surrogate shallow tree | Human-readable approximation of the ensemble | Only approximates the model |
| Monotonic constraints and shape review | Verify physical plausibility | Constraints encode assumptions that must be true |
| Contribution analysis per alarm | Explain why a specific prediction was raised | Present alongside raw signals for engineers |

A minimal SHAP workflow for a fitted tree model (requires the `shap` package):

```python
import shap

explainer = shap.TreeExplainer(model)          # model: fitted LightGBM/XGBoost/RF
shap_values = explainer.shap_values(X_test)    # output shape differs across versions and model types
shap.summary_plot(shap_values, X_test)
```

**Sanity checks.** Confirm that dominant features map to a plausible physical mechanism (for example, an envelope-spectrum amplitude at a bearing defect frequency for a bearing fault). If the model relies on machine identifiers, recording session artifacts, timestamps, or sensor gain, it has learned a shortcut that will fail on new assets.

---

### CPS-Specific Design Considerations

| Consideration | Guidance |
| --- | --- |
| Features from signals | Tree ensembles work on feature vectors, so build time-domain, spectral, and process features first. Raw windows are high-dimensional and shift-sensitive for trees. |
| Operating conditions | Include speed, load, and recipe as features or normalize by them, otherwise regime changes mimic faults. |
| Label timing and censoring | Align labels to the correct time interval. Handle right-censored run-to-failure data with survival methods (for example random survival forests) or appropriate target definitions. |
| RUL targets | A piecewise-linear (capped) RUL target avoids asking the model to distinguish healthy states. Late predictions are usually costlier than early ones, so consider asymmetric losses. |
| Drift | Tree ensembles do not adapt online by default. Monitor feature and score distributions and schedule retraining. |
| Missing sensors | Decide how missing values are handled at inference (native missing-value routing, imputation, or masked sub-models) and train accordingly. |
| Multiple assets | Global models trained over many machines with asset-level features often beat per-machine models when each machine has little data, but validate with leave-one-machine-out. |
| Multi-output | RF supports native multi-output regression. For boosting, train one model per target or use libraries with multi-target support. |
| Safety | Treat model outputs as advisory unless validated under the relevant functional-safety processes. Wrap them with plausibility checks and fallbacks. |

---

### Deployment and Operations

**Inference cost and size.** A forest or boosted ensemble with $T$ trees of depth $D$ needs up to $T\cdot D$ comparisons per prediction, which is small for typical industrial models. Memory grows with the total number of nodes. As an order-of-magnitude illustration, 300 trees with about 60 nodes each is roughly 18,000 nodes, which at a few tens of bytes per node is on the order of hundreds of kilobytes [Inference: depends on the node layout and runtime]. Deep random forests with large leaves-per-tree counts can reach tens or hundreds of megabytes.

```mermaid
flowchart LR
    A["Sensors and PLCs"] --> B["Edge gateway: causal preprocessing and feature extraction"]
    B --> C["Tree ensemble inference: edge, fog, or cloud"]
    C --> D["Calibrated score and threshold"]
    D --> E["Decision layer: alarm, setpoint advice, work order"]
    C --> F["Log features, scores, and model version"]
    F --> G["Monitoring: drift, calibration, alarm rate, delayed labels"]
    G --> H{"Retrain or recalibrate?"}
    H -->|"Yes"| I["Offline retraining with group-aware validation"]
    H -->|"No"| C
    I --> J["Model registry: versioned data, code, metrics"]
    J --> C
```

**Key considerations**

- **Size reduction**: fewer and shallower trees, larger `min_child_samples`, reduced `max_bin`, feature pruning (fewer features means less feature-extraction compute), and distilling a large ensemble into a smaller one.
- **Portable runtimes**: ONNX-based runtimes and tree-compilation tools can convert models into optimized code. Support and operator coverage vary by library, version, and target device [Unverified for any specific device], so test numerical agreement between the training library and the deployed runtime.
- **Numerical parity**: floating-point precision, handling of missing values, and categorical encodings must match between training and deployment. Verify with golden input–output pairs and a tolerance.
- **Latency**: total delay equals window length plus feature computation plus inference plus communication. For tree models, feature extraction often dominates inference.
- **Determinism**: random seeds, multithreading, and GPU nondeterminism can change trained models slightly. Record seeds and versions for reproducibility.
- **Monitoring**: track input feature drift (PSI or KS tests), score distribution, alarm rate, and calibration. When delayed labels arrive, compute realized precision and recall by machine and regime.
- **Retraining**: retrain on schedule or on drift triggers, keep a frozen reference model for comparison, and log interventions so maintenance actions triggered by alarms do not silently alter the label distribution.
- **Security**: adversaries who can manipulate sensor values can shift trees' decisions near split thresholds. Add integrity checks and redundancy for consequential decisions.
- **Governance**: store data snapshots or hashes, feature definitions, hyperparameters, code versions, and metrics with each model artifact.

---

### Error Analysis

1. Slice errors by machine, batch, operating condition, shift, and season.
2. Slice by fault type and severity (early faults are harder than advanced ones).
3. Evaluate relative to time-to-failure: detection lead time and false alarms per unit time are often more meaningful than sample-level accuracy.
4. Examine the highest-loss samples for label errors, sensor faults, and unmodeled regimes.
5. Compare against a simple baseline (linear model or shallow tree) per slice. Complex ensembles that do not beat the baseline on key slices are not justified.
6. Check calibration per machine, since global calibration can hide per-asset miscalibration.

---

### Common Pitfalls

1. **Random splits on grouped or overlapping data**, which place near-duplicates in train and test and inflate scores.
2. **Trusting OOB scores** on grouped, autocorrelated data.
3. **Early stopping on a random validation split** that shares groups with the training data.
4. **Letting boosting run unconstrained** on noisy labels, which fits noise (use early stopping, small learning rate, larger leaves, row subsampling).
5. **Using impurity-based importance as evidence of causal relevance**, when it is biased and computed on training data.
6. **Extrapolating with trees** on trending or out-of-range inputs.
7. **Ignoring calibration** when probabilities feed cost-based decisions, or reweighting classes without recalibrating.
8. **Leaky target-derived features**, including rolling statistics of a signal that defines the label.
9. **Shortcut learning** via machine identifiers, recording-session artifacts, or missingness patterns.
10. **Leaf-wise growth without limits** (LightGBM `num_leaves` too large with a small `min_child_samples`) on small datasets.
11. **Tuning on the test set**, or reporting cross-validation scores from the same folds used to tune.
12. **Assuming stationarity**, with no drift monitoring or retraining plan.
13. **Chasing small metric gains** with stacking or large ensembles while label quality and validation design remain the real bottlenecks.

---

### Best Practices Checklist

1. Define the decision, error costs, and target operating point before modeling.
2. Build physically meaningful features first, and add operating-condition variables deliberately.
3. Split by group (machine, batch, recording) or time, and keep an untouched final test set.
4. Start with a linear baseline and a random forest as a robust reference, then tune gradient boosting.
5. Use early stopping on a group-aware validation set, with a small learning rate and enough regularization (leaf size, sampling, L2).
6. Apply monotonic constraints where physics dictates the direction of an effect.
7. Handle extrapolation explicitly with a trend, physics model, or linear component plus tree residuals.
8. Use metrics suited to the task (PR-AUC, recall at fixed false-alarm rate, MCC for classification, MAE or RMSE in engineering units for regression) and analyze errors by slice.
9. Calibrate probabilities and choose thresholds from validation data using the cost structure.
10. Validate explanations for physical plausibility and screen for shortcut features.
11. Budget size and latency, test numerical parity between training and deployment runtimes, and version everything.
12. Monitor drift, calibration, and alarm rates in production, with defined retraining and rollback procedures.

**Conclusion**

Random forests and gradient boosting are the workhorse learners for feature-based modeling in cyber-physical systems. Random forests offer a robust, low-maintenance reference by averaging many decorrelated deep trees, and gradient boosting typically delivers higher accuracy by sequentially fitting shallow trees to the loss gradient under strong regularization. Their shared limitations (no extrapolation, optimistic evaluation on grouped data, uncalibrated probabilities, and exposure to distribution shift) are manageable through trend or physics components, group-aware and time-aware validation, calibration, and drift monitoring. Combined with monotonic constraints, SHAP-based review, and careful edge deployment, tree ensembles give industrial teams accurate, auditable models that fit within real-world latency and resource budgets.

**Related Topics**

- Decision trees (CART), pruning, and split criteria
- AdaBoost and the margin view of boosting
- Feature engineering for sensor and signal data
- Probability calibration and conformal prediction for tree ensembles
- Isolation Forest and ensemble-based anomaly detection
- Survival analysis and random survival forests for censored RUL data
- SHAP, ALE, and counterfactual explanations for tabular models
- Hyperparameter optimization (random search, Bayesian optimization, Optuna)
- Imbalanced learning and cost-sensitive decision-making
- Stacking, blending, and model distillation
- Model compression and tree-ensemble compilation for edge deployment
- Concept drift detection and model retraining policies
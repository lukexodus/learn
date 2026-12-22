## Support Vector Machines and Kernel Methods


### Introduction

A **Support Vector Machine (SVM)** is a supervised learner that finds a decision boundary maximizing the **margin** between classes. **Kernel methods** generalize linear algorithms to nonlinear problems by implicitly mapping inputs into a high-dimensional feature space $\phi(x)$ and computing only inner products $k(x,x')=\langle\phi(x),\phi(x')\rangle$ (the **kernel trick**). The same machinery supports classification (SVC), regression (SVR), novelty detection (One-Class SVM, SVDD), and unsupervised or probabilistic extensions (kernel PCA, kernel ridge regression, Gaussian processes, kernel two-sample tests).

In Cyber-Physical Systems (CPS) and Industry 4.0, SVMs remain relevant because labeled fault data is scarce and feature vectors are moderate in size (tens to a few hundreds of features), which is the regime where margin-based, strongly regularized models perform well.

| CPS Application | Task | Typical Kernel Method |
| --- | --- | --- |
| Bearing, gear, and motor fault diagnosis | Multiclass classification | RBF SVC on time, spectral, and wavelet features |
| Surface and defect inspection | Binary classification | SVC on texture or learned embeddings |
| Soft sensors and quality prediction | Regression | SVR or kernel ridge on process variables |
| Anomaly and novelty detection | One-class | One-Class SVM, SVDD on healthy-state features |
| Intrusion detection in industrial networks | Classification, novelty detection | SVC or One-Class SVM on traffic and telemetry features |
| Health-indicator mapping and RUL | Regression | SVR on degradation features |
| Machine-state recognition | Multiclass classification | SVC with RBF or chi-squared kernel on histograms |
| Time-series comparison | Similarity learning | Global alignment kernels, string or sequence kernels |
| Domain adaptation across machines | Distribution comparison | Maximum Mean Discrepancy (MMD) with kernel embeddings |

**Key Points**

- SVMs optimize a convex objective, so training has a global optimum with no local minima. Solutions depend only on a subset of training points, the **support vectors**.
- The regularization parameter $C$ and kernel parameters (for the RBF kernel, $\gamma$) control the bias–variance trade-off and must be tuned with group-aware or time-aware cross-validation.
- Feature scaling is mandatory for RBF and polynomial kernels, because the kernel depends on distances or dot products.
- Training cost scales between roughly $O(n^2)$ and $O(n^3)$ in the number of samples for kernel SVMs, which limits them to tens or low hundreds of thousands of samples. Linear SVMs scale nearly linearly.
- SVM scores are not probabilities. Calibration (Platt scaling or isotonic regression) is needed when outputs feed cost-based decisions.
- Sensor data is grouped and time-ordered, so overlapping windows from one recording must stay in the same fold to avoid inflated scores.

---

### Workflow for SVM-Based CPS Models

```mermaid
flowchart LR
    A["Define task, labels, cost of errors"] --> B["Windowing and feature engineering"]
    B --> C["Group-aware or time-aware split"]
    C --> D["Scaling fitted on training data only"]
    D --> E["Linear baseline: logistic regression or linear SVM"]
    E --> F["Kernel SVM: RBF, polynomial, custom"]
    F --> G["Tune C, gamma, class weights with nested CV"]
    G --> H["Calibration and threshold selection"]
    H --> I["Error analysis and robustness checks"]
    I --> J["Compression and deployment"]
    J --> K["Drift monitoring and retraining"]
    K --> B
```

---

### Linear SVM: Maximum-Margin Classification

#### Hard-Margin Formulation

For binary labels $y_i\in\{-1,+1\}$ and a linear classifier $f(x)=w^\top x+b$, the signed distance of a point to the hyperplane is $y_i f(x_i)/\lVert w\rVert$. Requiring $y_i f(x_i)\ge 1$ for all points fixes the scale so the margin equals $2/\lVert w\rVert$. Maximizing the margin is equivalent to the convex quadratic program:

$$\min_{w,b}\ \tfrac12\lVert w\rVert^2\quad\text{s.t.}\quad y_i(w^\top x_i+b)\ge 1,\ \ i=1,\dots,n$$

This is feasible only when the classes are linearly separable.

#### Soft-Margin Formulation

Slack variables $\xi_i\ge0$ allow margin violations:

$$\min_{w,b,\xi}\ \tfrac12\lVert w\rVert^2 + C\sum_{i=1}^{n}\xi_i\quad\text{s.t.}\quad y_i(w^\top x_i+b)\ge 1-\xi_i,\ \ \xi_i\ge0$$

Equivalently, this is regularized empirical risk minimization with the **hinge loss**:

$$\min_{w,b}\ \tfrac12\lVert w\rVert^2 + C\sum_{i=1}^{n}\max\big(0,\,1-y_i(w^\top x_i+b)\big)$$

| Quantity | Meaning |
| --- | --- |
| $\xi_i=0$ | Point is outside or on the margin, correctly classified |
| $0<\xi_i\le1$ | Point is inside the margin but correctly classified |
| $\xi_i>1$ | Point is misclassified |
| Large $C$ | Few violations tolerated, narrow margin, lower bias and higher variance |
| Small $C$ | More violations tolerated, wide margin, higher bias and lower variance |

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 400" width="760" height="400" role="img" aria-labelledby="svmt svmd">
<title id="svmt">Maximum-Margin Hyperplane with Support Vectors (svg_diagram)</title>
<desc id="svmd">Two classes of points separated by a hyperplane with parallel margin boundaries. Points lying on the margin boundaries are highlighted as support vectors.</desc>
<rect width="760" height="400" fill="#ffffff" />
<text x="380" y="26" text-anchor="middle" font-family="sans-serif" font-size="16" font-weight="bold" fill="#222222">Maximum-Margin Hyperplane with Support Vectors (svg_diagram)</text>
<line x1="150" y1="360" x2="610" y2="60" stroke="#222222" stroke-width="3" />
<line x1="100" y1="330" x2="560" y2="30" stroke="#888888" stroke-width="1.5" stroke-dasharray="7,5" transform="translate(70,40)" />
<line x1="100" y1="330" x2="560" y2="30" stroke="#888888" stroke-width="1.5" stroke-dasharray="7,5" transform="translate(-70,-40) translate(100,40) translate(-30,0)" opacity="0" />
<line x1="230" y1="400" x2="690" y2="100" stroke="#888888" stroke-width="1.5" stroke-dasharray="7,5" opacity="0" />
<line x1="80" y1="320" x2="540" y2="20" stroke="#888888" stroke-width="1.5" stroke-dasharray="7,5" opacity="0" />
<line x1="95" y1="305" x2="555" y2="5" stroke="#888888" stroke-width="1.5" stroke-dasharray="7,5" opacity="0" />
<line x1="205" y1="345" x2="665" y2="45" stroke="#888888" stroke-width="1.5" stroke-dasharray="7,5" opacity="0" />
<line x1="100" y1="372" x2="560" y2="72" stroke="#888888" stroke-width="1.5" stroke-dasharray="7,5" />
<circle cx="130" cy="120" r="7" fill="#1f77b4" />
<circle cx="190" cy="80" r="7" fill="#1f77b4" />
<circle cx="250" cy="140" r="7" fill="#1f77b4" />
<circle cx="310" cy="90" r="7" fill="#1f77b4" />
<circle cx="200" cy="190" r="7" fill="#1f77b4" />
<circle cx="370" cy="150" r="7" fill="#1f77b4" />
<circle cx="290" cy="215" r="9" fill="#1f77b4" stroke="#000000" stroke-width="3" />
<circle cx="450" cy="110" r="9" fill="#1f77b4" stroke="#000000" stroke-width="3" />
<circle cx="560" cy="300" r="7" fill="#d62728" />
<circle cx="640" cy="260" r="7" fill="#d62728" />
<circle cx="600" cy="350" r="7" fill="#d62728" />
<circle cx="520" cy="360" r="7" fill="#d62728" />
<circle cx="690" cy="340" r="7" fill="#d62728" />
<circle cx="450" cy="300" r="7" fill="#d62728" />
<circle cx="350" cy="320" r="9" fill="#d62728" stroke="#000000" stroke-width="3" />
<circle cx="540" cy="215" r="9" fill="#d62728" stroke="#000000" stroke-width="3" />
<text x="95" y="60" font-family="sans-serif" font-size="13" fill="#1f77b4">Class +1</text>
<text x="640" y="385" font-family="sans-serif" font-size="13" fill="#d62728">Class -1</text>
<text x="600" y="55" font-family="sans-serif" font-size="13" fill="#222222">Decision boundary</text>
<text x="600" y="72" font-family="sans-serif" font-size="12" fill="#444444">w'x + b = 0</text>
<text x="40" y="385" font-family="sans-serif" font-size="12" fill="#444444">Circled points = support vectors (illustrative schematic)</text>
<text x="40" y="402" font-family="sans-serif" font-size="12" fill="#444444"> </text>
</svg>

#### Dual Formulation

Introducing Lagrange multipliers $\alpha_i$ for the margin constraints gives the dual problem:

$$\max_{\alpha}\ \sum_{i=1}^{n}\alpha_i-\tfrac12\sum_{i=1}^{n}\sum_{j=1}^{n}\alpha_i\alpha_j y_i y_j\,k(x_i,x_j)\quad\text{s.t.}\quad 0\le\alpha_i\le C,\ \ \sum_{i}\alpha_i y_i=0$$

with $k(x_i,x_j)=x_i^\top x_j$ in the linear case. The solution has:

$$w=\sum_{i}\alpha_i y_i\,\phi(x_i),\qquad f(x)=\sum_{i\in SV}\alpha_i y_i\,k(x_i,x)+b$$

The Karush–Kuhn–Tucker (KKT) conditions classify the training points:

| $\alpha_i$ | Location | Role |
| --- | --- | --- |
| $\alpha_i=0$ | Outside the margin, correctly classified | Not a support vector, does not affect the model |
| $0<\alpha_i<C$ | Exactly on the margin ($y_if(x_i)=1$) | Free support vector, used to compute $b$ |
| $\alpha_i=C$ | Inside the margin or misclassified | Bounded support vector |

Only support vectors enter the prediction, so inference cost is proportional to the number of support vectors times the kernel evaluation cost. When the data are noisy or classes overlap, many points become support vectors, and the model grows.

---

### The Kernel Trick

A kernel is a function $k:\mathcal X\times\mathcal X\to\mathbb R$ such that $k(x,x')=\langle\phi(x),\phi(x')\rangle_{\mathcal H}$ for some feature map into a Hilbert space $\mathcal H$. By **Mercer's theorem**, a symmetric function is a valid kernel if and only if every Gram matrix $K_{ij}=k(x_i,x_j)$ is positive semi-definite. The algorithm never constructs $\phi(x)$ explicitly, which allows infinite-dimensional feature spaces at the cost of working with the $n\times n$ Gram matrix.

**Closure properties** let engineers build kernels from valid ones. If $k_1,k_2$ are valid kernels and $a,b\ge0$, then $a k_1+b k_2$, $k_1 k_2$, and $f(x)k_1(x,x')f(x')$ are valid. Sums act like concatenating feature spaces (for example, one kernel per sensor), and products act like interactions.

#### Common Kernels

| Kernel | Formula | Parameters | Characteristics |
| --- | --- | --- | --- |
| Linear | $x^\top x'$ | none | Fast, interpretable, good when $d$ is large relative to $n$ |
| Polynomial | $(\gamma\,x^\top x'+r)^p$ | degree $p$, $\gamma$, $r$ | Models feature interactions up to order $p$, numerically sensitive at high degree |
| RBF (Gaussian) | $\exp(-\gamma\lVert x-x'\rVert^2)$ | $\gamma>0$ | Universal approximator, default nonlinear choice, $\gamma=1/(2\sigma^2)$ |
| Laplacian | $\exp(-\gamma\lVert x-x'\rVert_1)$ | $\gamma$ | Less smooth, more robust to outlying coordinates |
| Sigmoid | $\tanh(\gamma\,x^\top x'+r)$ | $\gamma$, $r$ | Not positive semi-definite for all parameters, so use with caution |
| Chi-squared | $\exp\!\big(-\gamma\sum_j\frac{(x_j-x'_j)^2}{x_j+x'_j}\big)$ | $\gamma$ | For non-negative histograms (spectra, band-power distributions) |
| Histogram intersection | $\sum_j\min(x_j,x'_j)$ | none | Non-negative histogram features |
| Cosine / normalized linear | $\dfrac{x^\top x'}{\lVert x\rVert\lVert x'\rVert}$ | none | Compares shape and ignores amplitude |
| Matérn, rational quadratic | Smoothness-controlled stationary kernels | length-scale, $\nu$ | Common in Gaussian processes |
| Periodic | $\exp\!\big(-\tfrac{2\sin^2(\pi\lvert x-x'\rvert/p)}{\ell^2}\big)$ | period $p$, $\ell$ | Cyclic processes (daily or per-revolution patterns) |
| Global alignment (GAK), DTW-based | Soft-min over alignments | bandwidth | Time-series kernels, see caveat below |
| String / spectrum kernels | Count of shared subsequences | length $k$ | Event sequences, alarm logs, PLC state sequences |
| Graph kernels | Walk or substructure similarity | various | Plant topologies, process graphs |

**Important caveat on DTW.** The raw DTW distance does not yield a positive semi-definite kernel when used as $\exp(-\gamma\,\text{DTW}(x,x'))$, so the Gram matrix may have negative eigenvalues. Use kernels designed to be valid (global alignment kernels), or regularize and correct the Gram matrix before use [Inference: widely reported limitation, and the practical impact varies by dataset].

#### The RBF Kernel in Detail

The RBF kernel depends only on the distance between points, so its meaning comes from the scale $\sigma=1/\sqrt{2\gamma}$.

| $\gamma$ | Effect |
| --- | --- |
| Small (large $\sigma$) | Smooth, nearly linear boundary, high bias |
| Large (small $\sigma$) | Each training point influences only a tiny neighborhood, high variance, risk of memorization |

A common heuristic starting point is the **median heuristic**: set $\sigma$ to the median pairwise distance of the (scaled) training data, then refine via cross-validation. The default `gamma="scale"` in scikit-learn uses $1/(d\cdot\text{Var}(X))$ and is a reasonable initialization.

For $C$ and $\gamma$, effects interact: a larger $\gamma$ usually needs a smaller $C$ to avoid overfitting, so search them jointly, typically on a logarithmic grid (for example $C\in[10^{-2},10^{3}]$, $\gamma\in[10^{-4},10^{1}]$ for standardized features).

#### Feature Maps That Make the Kernel Explicit

When $n$ is too large for the Gram matrix, approximate the kernel with an explicit low-dimensional map $z(x)$ so that $k(x,x')\approx z(x)^\top z(x')$, then train a fast linear model:

| Method | Idea | Notes |
| --- | --- | --- |
| Random Fourier Features (RFF) | Sample frequencies from the Fourier transform of a shift-invariant kernel | Approximates RBF, accuracy improves with more features |
| Nyström approximation | Use $m\ll n$ landmark points to approximate the Gram matrix | Data-dependent, usually more accurate than RFF for the same dimension |
| Explicit polynomial / count-sketch features | Approximate polynomial kernels | Sparse features |
| Additive chi-squared map | Explicit map for histogram kernels | Linear-time training |

These approximations convert an $O(n^2)$ to $O(n^3)$ problem into a linear problem in $m$ dimensions and also make edge inference cheap, since prediction becomes a single dot product after the map.

---

### Multiclass and Imbalanced Problems

#### Multiclass Strategies

SVMs are natively binary, so multiclass problems use decomposition schemes.

| Strategy | Description | Notes |
| --- | --- | --- |
| One-vs-One (OvO) | $C(C-1)/2$ binary classifiers, voting | LIBSVM-based `SVC` uses this by default, each sub-problem is small, so training is often fast |
| One-vs-Rest (OvR) | $C$ binary classifiers, pick the highest score | Scores from different classifiers are not necessarily comparable, class imbalance within each sub-problem is severe |
| Crammer–Singer | Single joint optimization | Linear solvers, less common |
| Error-correcting output codes | Code-word decomposition | Adds redundancy |
| Hierarchical / DAG | Tree of binary decisions | Useful when fault classes have natural structure |

For fault diagnosis with many classes and a small number of samples per class, OvO with an RBF kernel is a strong baseline.

#### Class Imbalance and Costs

Faults are rare, so a standard SVM tends to place the boundary close to the minority class.

- Use **class weights** (`class_weight="balanced"` or explicit values) so that the penalty becomes $C_+$ and $C_-$ for the two classes.
- Choose the **decision threshold** on validation data from the cost structure, because moving the threshold on the decision function changes the precision–recall trade-off.
- Resampling (undersampling, SMOTE-type oversampling) must be applied inside training folds only. Interpolating between overlapping windows of one recording can produce physically implausible samples [Inference].
- Use PR-AUC, recall at a fixed false-alarm rate, MCC, and per-class metrics instead of accuracy.

#### Probability Outputs and Calibration

The decision function $f(x)$ is a signed margin, not a probability. **Platt scaling** fits $P(y=1\mid f)=\sigma(Af+B)$ on held-out scores. scikit-learn's `SVC(probability=True)` performs internal cross-validated Platt scaling, which adds substantial training cost, and its probabilities can be inconsistent with `predict` on small datasets. A more controlled approach is `CalibratedClassifierCV` with group-aware folds, or isotonic regression when data is plentiful.

For a calibrated probability $p$, with costs $c_{FN}$ for a missed fault and $c_{FP}$ for a false alarm, predict "fault" when:

$$p>t^{*}=\frac{c_{FP}}{c_{FP}+c_{FN}}$$

Class weights shift the implied prior, so recalibrate on data with the true class prior before using probabilities in cost calculations.

---

### Support Vector Regression

**$\varepsilon$-SVR** fits a function that deviates from targets by at most $\varepsilon$ wherever possible, and penalizes larger deviations linearly:

$$\min_{w,b,\xi,\xi^*}\ \tfrac12\lVert w\rVert^2+C\sum_{i=1}^{n}(\xi_i+\xi_i^{*})$$



$$\text{s.t.}\quad y_i-w^\top\phi(x_i)-b\le\varepsilon+\xi_i,\quad w^\top\phi(x_i)+b-y_i\le\varepsilon+\xi_i^{*},\quad \xi_i,\xi_i^{*}\ge0$$

This corresponds to the **$\varepsilon$-insensitive loss** $\max(0,\lvert y-f(x)\rvert-\varepsilon)$. Points inside the $\varepsilon$-tube contribute no loss and are not support vectors. The prediction is:

$$f(x)=\sum_{i\in SV}(\alpha_i-\alpha_i^{*})\,k(x_i,x)+b$$

| Parameter | Effect |
| --- | --- |
| $C$ | Penalty on deviations beyond the tube |
| $\varepsilon$ | Tube width, trades sparsity against fit. Set relative to measurement noise (for example, near the sensor's noise level) |
| Kernel parameters | Smoothness of the fitted function |

**$\nu$-SVR** replaces $\varepsilon$ with a parameter $\nu\in(0,1]$ that bounds the fraction of support vectors and margin errors.

Practical notes for CPS regression:

- Scale the **target** as well as the inputs when using RBF kernels, since $C$ and $\varepsilon$ interact with target scale.
- SVR with a bounded kernel (RBF) **reverts to the intercept far from the data**, so it cannot extrapolate trends. For degradation or drift signals that leave the training range, combine a linear or physics-based trend with a kernel model on the residual.
- SVR is robust to outliers through the linear loss, but sensitive to the choice of $\varepsilon$.
- Quantile-style intervals are not native. Use residual-based intervals, conformal prediction, or Gaussian processes when uncertainty is required.

#### Kernel Ridge Regression and Gaussian Processes

**Kernel ridge regression (KRR)** minimizes squared loss with an RKHS norm penalty and has a closed-form solution:

$$\hat\alpha=(K+\lambda I)^{-1}y,\qquad f(x)=\sum_{i}\hat\alpha_i\,k(x_i,x)$$

KRR uses all training points (no sparsity), but fitting is a single linear solve, which makes cross-validation efficient (leave-one-out error has a closed form). **Gaussian process (GP) regression** uses the same kernel as a covariance function and adds a predictive variance:

$$\mu(x_*)=k_*^\top(K+\sigma_n^2I)^{-1}y,\qquad \sigma^2(x_*)=k(x_*,x_*)-k_*^\top(K+\sigma_n^2I)^{-1}k_*$$

GPs choose kernel hyperparameters by maximizing the marginal likelihood and are attractive for small-data surrogate modeling and calibration of digital twins. Their $O(n^3)$ cost motivates sparse and inducing-point approximations for larger datasets.

---

### One-Class SVM and Support Vector Data Description

When fault labels are absent or too sparse, model only the normal class and flag deviations.

**One-Class SVM (Schölkopf)** separates the training data from the origin in feature space with maximum margin:

$$\min_{w,\rho,\xi}\ \tfrac12\lVert w\rVert^2+\frac{1}{\nu n}\sum_{i}\xi_i-\rho\quad\text{s.t.}\quad w^\top\phi(x_i)\ge\rho-\xi_i,\ \ \xi_i\ge0$$

The decision function is $f(x)=\operatorname{sign}\!\big(\sum_i\alpha_i k(x_i,x)-\rho\big)$. The parameter $\nu\in(0,1]$ is an upper bound on the fraction of training points treated as outliers and a lower bound on the fraction of support vectors.

**Support Vector Data Description (SVDD)** finds the smallest hypersphere in feature space enclosing the normal data, with radius $R$ and center $a$:

$$\min_{R,a,\xi}\ R^2+C\sum_i\xi_i\quad\text{s.t.}\quad\lVert\phi(x_i)-a\rVert^2\le R^2+\xi_i,\ \ \xi_i\ge0$$

With an RBF kernel (where $k(x,x)=1$), SVDD and One-Class SVM give equivalent solutions.

| Aspect | Guidance |
| --- | --- |
| Training data | Healthy-state data covering all legitimate operating modes. If modes are missing, legitimate states appear anomalous |
| Scaling | Mandatory. Use robust scaling when sensor spikes exist |
| $\nu$ | Expected contamination or tolerated false-alarm fraction on healthy data |
| $\gamma$ | Controls how tightly the boundary hugs the data, and no labeled faults are available to tune it, so validate with injected or historical faults when possible |
| Multi-regime plants | Fit per-regime models, or include operating conditions as context features |
| Contamination | Even a small fraction of unlabeled faults in training data distorts the boundary, so clean the training set or use a robust variant |
| Scores | Use the signed distance $f(x)$ as an anomaly score and set thresholds from healthy-data quantiles |

One-Class SVM does not scale well beyond tens of thousands of samples. Approximations (RFF or Nyström features with a linear SGD One-Class SVM) enable larger training sets and cheap edge inference.

---

### Choosing Between Linear and Kernel SVMs

```mermaid
flowchart TD
    A["Features per sample (d) and samples (n)?"] --> B{"n very large (above ~100k)?"}
    B -->|"Yes"| C["Linear SVM (SGD or LIBLINEAR) or kernel approximation + linear model"]
    B -->|"No"| D{"d large relative to n, or sparse features?"}
    D -->|"Yes"| E["Linear SVM, often sufficient"]
    D -->|"No"| F["RBF SVM as default nonlinear model"]
    F --> G{"Histogram or spectrum features?"}
    G -->|"Yes"| H["Chi-squared or histogram-intersection kernel"]
    G -->|"No"| I{"Structured inputs: sequences, graphs, series?"}
    I -->|"Yes"| J["Custom valid kernel, check positive semi-definiteness"]
    I -->|"No"| K["Tune C and gamma, compare against random forest or boosting"]
    A --> L{"Labels available?"}
    L -->|"None or only healthy data"| M["One-Class SVM or SVDD"]
    L -->|"Continuous target"| N["SVR, kernel ridge, or Gaussian process"]
```

| Criterion | Linear SVM | Kernel (RBF) SVM |
| --- | --- | --- |
| Training scale | Near-linear in $n$ | Roughly $O(n^2)$ to $O(n^3)$ |
| Model size | $d+1$ parameters | Number of support vectors times $d$ |
| Inference cost | $O(d)$ | $O(n_{SV}\cdot d)$ |
| Interpretability | Coefficients per feature (with scaled, non-collinear features) | Hard, needs permutation importance or SHAP-type methods |
| Nonlinear structure | No | Yes |
| Edge deployment | Trivial | Needs compression or kernel approximation |

---

### Practical Implementation

#### Example: Fault Classification with Pipelines, Group-Aware Nested Cross-Validation, and Calibration

The code builds an imbalanced synthetic fault dataset with recording identifiers, tunes an RBF SVM inside a pipeline using group-aware folds, and evaluates it with an outer group-aware loop.

```python
import numpy as np
from sklearn.datasets import make_classification
from sklearn.metrics import average_precision_score
from sklearn.model_selection import GridSearchCV, StratifiedGroupKFold
from sklearn.pipeline import Pipeline
from sklearn.preprocessing import RobustScaler
from sklearn.svm import SVC

rng = np.random.default_rng(0)
X, y = make_classification(
    n_samples=3000, n_features=14, n_informative=6, n_redundant=3,
    weights=[0.93, 0.07], class_sep=1.0, flip_y=0.01, random_state=0,
)
groups = rng.integers(0, 50, size=len(y))     # recording or machine identifiers

pipe = Pipeline([
    ("scale", RobustScaler()),                # fitted on training folds only
    ("svc", SVC(kernel="rbf", class_weight="balanced")),
])
param_grid = {
    "svc__C": np.logspace(-1, 3, 5),
    "svc__gamma": np.logspace(-4, 0, 5),
}

outer = StratifiedGroupKFold(n_splits=5, shuffle=True, random_state=0)
inner = StratifiedGroupKFold(n_splits=3, shuffle=True, random_state=1)

scores = []
for tr, te in outer.split(X, y, groups):
    search = GridSearchCV(pipe, param_grid, scoring="average_precision",
                          cv=inner, n_jobs=-1)
    search.fit(X[tr], y[tr], groups=groups[tr])           # inner loop tunes
    dec = search.decision_function(X[te])                 # margin scores, no probabilities needed
    scores.append(average_precision_score(y[te], dec))
    print(search.best_params_, "PR-AUC=%.3f" % scores[-1])

print("Nested group-CV PR-AUC: %.3f +/- %.3f" % (np.mean(scores), np.std(scores)))
```

**Output**

Exact values depend on the seed and library versions. Qualitatively, the nested PR-AUC is well above the positive prevalence of about 0.07, and the selected $\gamma$ and $C$ vary across outer folds, which shows how sensitive these parameters are. PR-AUC is computed from the decision function directly, which avoids the cost and inconsistency of `probability=True`.

#### Example: Calibration and Cost-Based Threshold Selection

```python
from sklearn.calibration import CalibratedClassifierCV
from sklearn.model_selection import GroupShuffleSplit

gss = GroupShuffleSplit(n_splits=1, test_size=0.25, random_state=0)
dev, test = next(gss.split(X, y, groups))
gss2 = GroupShuffleSplit(n_splits=1, test_size=0.25, random_state=1)
tr_rel, val_rel = next(gss2.split(X[dev], y[dev], groups[dev]))
tr, val = dev[tr_rel], dev[val_rel]

base = Pipeline([("scale", RobustScaler()),
                 ("svc", SVC(kernel="rbf", C=10, gamma=0.01, class_weight="balanced"))])
base.fit(X[tr], y[tr])

# Sigmoid (Platt) calibration fitted on held-out groups only
cal = CalibratedClassifierCV(base, method="sigmoid", cv="prefit").fit(X[val], y[val])

c_fn, c_fp = 9.0, 1.0
t_star = c_fp / (c_fp + c_fn)                     # = 0.1
p_test = cal.predict_proba(X[test])[:, 1]
pred = (p_test > t_star).astype(int)
print("threshold=%.2f  flagged fraction=%.3f" % (t_star, pred.mean()))
```

The `cv="prefit"` option is deprecated or changed in some recent scikit-learn versions (a frozen-estimator wrapper is used instead), so check the installed version. Class weighting changes the prior seen during training, so the calibration set should reflect the true class prevalence.

#### Example: Support Vector Regression for a Soft Sensor

```python
import numpy as np
from sklearn.compose import TransformedTargetRegressor
from sklearn.metrics import mean_absolute_error
from sklearn.model_selection import GroupKFold, GridSearchCV
from sklearn.pipeline import Pipeline
from sklearn.preprocessing import StandardScaler
from sklearn.svm import SVR

rng = np.random.default_rng(1)
n_batches, n = 40, 150
rows = []
for b in range(n_batches):
    off = rng.normal(0, 2)
    temp = rng.normal(180, 5, n) + off
    pres = rng.normal(2.0, 0.2, n)
    speed = rng.normal(1500, 50, n)
    q = (0.04 * temp + 3 * pres + 0.002 * speed
         + 0.0004 * (temp - 180) ** 2 + rng.normal(0, 0.3, n))
    rows.append(np.column_stack([temp, pres, speed, q, np.full(n, b)]))
D = np.vstack(rows)
X, y, groups = D[:, :3], D[:, 3], D[:, 4]

model = TransformedTargetRegressor(
    regressor=Pipeline([("scale", StandardScaler()), ("svr", SVR(kernel="rbf"))]),
    transformer=StandardScaler(),                 # scales the target as well
)
grid = {"regressor__svr__C": [1, 10, 100],
        "regressor__svr__gamma": [0.01, 0.1, 1.0],
        "regressor__svr__epsilon": [0.05, 0.1, 0.2]}   # relative to the scaled target

search = GridSearchCV(model, grid, cv=GroupKFold(n_splits=5),
                      scoring="neg_mean_absolute_error", n_jobs=-1)
search.fit(X, y, groups=groups)
print(search.best_params_, "CV MAE=%.3f" % -search.best_score_)
```

**Output**

The cross-validated MAE should approach the injected noise level (about 0.24 for Gaussian noise with $\sigma=0.3$). Because $\varepsilon$ is applied to the scaled target here, convert it back to engineering units when reasoning about the tube width.

#### Example: One-Class SVM for Novelty Detection

```python
import numpy as np
from sklearn.metrics import roc_auc_score
from sklearn.pipeline import Pipeline
from sklearn.preprocessing import StandardScaler
from sklearn.svm import OneClassSVM

rng = np.random.default_rng(2)
healthy_train = rng.normal(0, 1, size=(1500, 6))
healthy_test = rng.normal(0, 1, size=(300, 6))
faulty_test = rng.normal(0, 1, size=(100, 6)) + np.array([2.5, 0, 0, 1.5, 0, 0])   # shifted mean

oc = Pipeline([("scale", StandardScaler()),
               ("ocsvm", OneClassSVM(kernel="rbf", gamma="scale", nu=0.02))])
oc.fit(healthy_train)

X_eval = np.vstack([healthy_test, faulty_test])
y_eval = np.r_[np.zeros(len(healthy_test)), np.ones(len(faulty_test))]
score = -oc.decision_function(X_eval)             # larger = more anomalous
print("AUC: %.3f" % roc_auc_score(y_eval, score))
print("false-alarm rate on healthy test: %.3f" % (oc.predict(healthy_test) == -1).mean())
```

**Output**

The AUC is high because the injected shift is large. The false-alarm rate on healthy data should be near $\nu$ but not exactly equal, since $\nu$ bounds the training outlier fraction. Real faults are subtler, so validate on historical or injected faults and monitor the false-alarm rate over time.

#### Example: Large-Scale Approximation with Nyström Features and a Linear Model

```python
from sklearn.kernel_approximation import Nystroem
from sklearn.linear_model import SGDClassifier
from sklearn.pipeline import make_pipeline
from sklearn.preprocessing import StandardScaler

approx = make_pipeline(
    StandardScaler(),
    Nystroem(kernel="rbf", gamma=0.05, n_components=300, random_state=0),
    SGDClassifier(loss="hinge", alpha=1e-4, class_weight="balanced",
                  max_iter=2000, tol=1e-4, random_state=0),
)
# Evaluate with the same group-aware cross-validation as above.
```

This replaces an $O(n^2)$ kernel solve by a 300-dimensional explicit map and a linear SGD hinge-loss model, so training is nearly linear in $n$ and inference is one 300-dimensional dot product after the map.

---

### Kernel Methods Beyond SVMs

| Method | Idea | CPS Use |
| --- | --- | --- |
| Kernel PCA | PCA in feature space via the centered Gram matrix | Nonlinear process monitoring, nonlinear denoising |
| Kernel k-means / spectral clustering | Clustering with kernel-induced distances | Operating-mode discovery with non-convex modes |
| Kernel Fisher / kernel LDA | Discriminant analysis in feature space | Fault discrimination with few samples |
| Kernel ridge regression | Regularized least squares in RKHS | Fast, closed-form surrogates |
| Gaussian processes | Bayesian kernel regression and classification | Uncertainty-aware surrogates, Bayesian optimization of process parameters |
| Kernel mean embedding and MMD | Represent a distribution as a mean in RKHS, compare with $\text{MMD}^2=\lVert\mu_P-\mu_Q\rVert^2_{\mathcal H}$ | Drift detection, domain adaptation across machines, two-sample tests |
| Kernel density estimation | Smooth density with a kernel | Operating-region density, novelty scoring |
| Multiple Kernel Learning (MKL) | Learn weights for a combination of kernels | Fusing vibration, current, and thermal sensors with one kernel per modality |
| Kernel-based change detection | Compare windows through MMD or kernel CUSUM | Regime-change detection |

**Sensor fusion with kernel sums.** For $M$ sensors, define $k(x,x')=\sum_{m=1}^{M}\beta_m k_m(x^{(m)},x'^{(m)})$ with $\beta_m\ge0$. Each $k_m$ can use a kernel suited to that sensor (RBF for process variables, chi-squared for spectra), and MKL or cross-validation sets the weights. Normalize each Gram matrix (for example, to unit trace or unit diagonal) so one modality does not dominate.

**MMD for drift monitoring.** The unbiased empirical $\text{MMD}^2$ between a reference window and a current window with RBF kernel is a distribution-level drift score. Permutation tests give p-values. The bandwidth choice affects sensitivity, so the median heuristic is a common default [Inference: sensitivity depends on the nature of the drift].

---

### Hyperparameter Tuning and Model Selection

| Practice | Rationale |
| --- | --- |
| Log-scale search for $C$ and $\gamma$ | Effects are multiplicative |
| Coarse-to-fine grid, or random / Bayesian search | Reduces cost in two-parameter spaces |
| Group-aware or time-aware inner and outer folds | Prevents optimistic estimates from near-duplicate windows |
| Tune $\varepsilon$ (SVR) relative to noise level | Controls sparsity and fit |
| Tune $\nu$ (One-Class SVM) from the tolerated false-alarm rate | Directly interpretable |
| Early diagnostics: fraction of support vectors | If nearly all points are support vectors, the model is overfitting or the kernel scale is wrong |
| Compare with a regularized linear model and a tree ensemble | Establishes whether the nonlinearity is needed |
| Fix random seeds and library versions | Training is deterministic for a given Gram matrix, but cross-validation splits and approximations are not |

Use the **kernel alignment** or the **leave-one-out error bound** proxies to prune candidate kernels cheaply, but confirm with grouped cross-validation.

---

### Interpretability

| Tool | Use | Caveat |
| --- | --- | --- |
| Linear SVM weights | Direct per-feature effect | Requires standardized features, collinearity splits or flips weights |
| Support-vector inspection | Examine borderline training samples | Reveals label noise and ambiguous cases |
| Permutation importance (held-out groups) | Model-agnostic ranking of features or sensor groups | Correlated features share importance |
| SHAP (KernelSHAP) | Local and global attributions | Computationally heavy for kernel models, approximate |
| Partial dependence, ICE, ALE | Effect of a feature | ALE is preferred under correlation |
| Surrogate shallow tree | Human-readable approximation | Only approximates the model |

**Sanity checks.** Confirm that important features correspond to a physical mechanism. If predictions depend on machine identifiers, recording-session artifacts, or sensor gain, the model has learned a shortcut that will fail on new assets.

---

### CPS-Specific Design Considerations

| Consideration | Guidance |
| --- | --- |
| Feature quality | SVM accuracy depends heavily on features. Use physically meaningful time, spectral, and process features, and remove redundant or irrelevant ones, since RBF distances weigh all features equally |
| Scaling and units | Standardize or robust-scale each feature. A unit change or gain setting silently changes distances |
| Operating conditions | Include speed, load, and recipe as features or normalize by them. Otherwise regime changes shift points across the boundary |
| Window leakage | Overlapping windows are near-duplicates, so split by recording, batch, or machine |
| Label timing and noise | Soft-margin SVMs tolerate some label noise, but mislabeled points become bounded support vectors and distort the boundary |
| Distribution shift across machines | Validate leave-one-machine-out. Consider domain adaptation, per-machine normalization, or MMD-based alignment |
| Concept drift | Kernel SVMs do not adapt online by default. Monitor scores and feature distributions and schedule retraining. Incremental and online SVM variants exist but are less common in practice |
| Missing sensors | SVMs need complete vectors, so define an imputation or sub-model strategy and train accordingly |
| Safety | Treat outputs as advisory unless validated under the relevant functional-safety process. Wrap them with plausibility checks and fallbacks |

---

### Deployment and Operations

**Model size and latency.** A kernel SVM stores its support vectors, dual coefficients, and kernel parameters. Prediction cost is $O(n_{SV}\cdot d)$ kernel evaluations. As an order-of-magnitude illustration, 2,000 support vectors in 30 dimensions at 32-bit precision occupy about $2000\times30\times4=240$ KB, plus the coefficients [Inference: depends on the runtime layout]. When $n_{SV}$ reaches tens of thousands, edge deployment becomes costly.

```mermaid
flowchart LR
    A["Sensors and PLCs"] --> B["Edge gateway: causal preprocessing, feature extraction, stored scaler"]
    B --> C["SVM inference: edge, fog, or cloud"]
    C --> D["Calibrated score and cost-based threshold"]
    D --> E["Decision layer: alarm, setpoint advice, work order"]
    C --> F["Log features, scores, model version"]
    F --> G["Monitoring: drift, calibration, alarm rate, delayed labels"]
    G --> H{"Retrain or recalibrate?"}
    H -->|"Yes"| I["Offline retraining with group-aware validation"]
    H -->|"No"| C
    I --> J["Model registry: versioned data, code, metrics"]
    J --> C
```

**Key considerations**

- **Model compression**: reduce support vectors through a larger $\varepsilon$ (SVR), larger margin (smaller $C$ or $\gamma$), reduced-set methods, kernel approximation (RFF or Nyström with a linear model), or distillation into a small neural network or tree model.
- **Persist the whole chain**: scaler parameters, feature definitions, support vectors, dual coefficients, intercept, kernel parameters, calibration map, and threshold.
- **Numerical parity**: floating-point precision, kernel parameter conventions (for example $\gamma$ versus $\sigma$), and class-label ordering must match between training and runtime. Verify with golden input–output pairs and a tolerance.
- **Fixed-point and MCU targets**: the exponential in the RBF kernel needs an efficient approximation or a lookup table. Linear and polynomial kernels are easier on microcontrollers [Unverified for any specific device].
- **Latency budget**: window length plus feature computation plus inference plus communication. Feature extraction often dominates for small SVMs.
- **Monitoring**: track input feature drift (PSI, KS, or MMD), score distributions, alarm rate, fraction of samples far from all support vectors (a novelty signal), and calibration. Compute realized precision and recall when delayed labels arrive.
- **Retraining and versioning**: retrain on schedule or drift triggers, keep a frozen reference model for comparison, and log maintenance interventions so alarms do not silently change the label distribution.
- **Security**: sensor spoofing near the decision boundary can flip predictions. Add integrity checks and redundancy for consequential decisions.

---

### Error Analysis

1. Slice errors by machine, batch, operating condition, shift, and season.
2. Slice by fault type and severity, since early faults are harder than advanced ones.
3. Evaluate detection lead time and false alarms per unit time, which are more informative operationally than sample-level accuracy.
4. Inspect support vectors and highest-loss samples for label errors, sensor faults, and unmodeled regimes.
5. Compare against a regularized linear model and a tree ensemble per slice. A kernel SVM that does not beat the simpler baselines on key slices is not justified.
6. Check calibration per machine, because global calibration can hide per-asset miscalibration.

---

### Common Pitfalls

1. **Forgetting to scale features**, which lets one large-range channel dominate RBF distances.
2. **Fitting the scaler, selector, or resampler on all data** before splitting.
3. **Random splits on grouped or overlapping data**, which place near-duplicates in train and test.
4. **Tuning and reporting on the same folds**, with no nested validation or untouched test set.
5. **Using `probability=True` as if it were free** or consistent with `predict`, and interpreting raw margins as probabilities.
6. **Reweighting classes without recalibrating**, then using probabilities in cost calculations.
7. **Excessive $\gamma$ with large $C$**, which memorizes training points (nearly every point becomes a support vector and cross-validated performance collapses).
8. **Applying RBF-SVR to trending signals** and expecting extrapolation.
9. **Using an invalid kernel** (a non-positive-semi-definite similarity such as raw DTW exponentials or some sigmoid parameters), which can break the convexity guarantee.
10. **Training One-Class SVM on data containing faults or missing operating modes**, then misreading mode changes as anomalies.
11. **Ignoring irrelevant or redundant features**, which dilute distances in RBF kernels.
12. **Assuming stationarity**, with no drift monitoring or retraining plan.
13. **Choosing kernel SVM for very large datasets** without approximation, leading to impractical training and inference time.

---

### Best Practices Checklist

1. Define the decision, the cost of each error type, and the target operating point before modeling.
2. Build physically meaningful features, include operating-condition variables deliberately, and scale inside a pipeline.
3. Split by group (machine, batch, recording) or time, and keep an untouched final test set.
4. Start with a linear model (logistic regression or linear SVM), then add an RBF SVM and a tree ensemble as comparison points.
5. Search $C$ and $\gamma$ jointly on a log grid with nested, group-aware cross-validation.
6. Use class weights for rare faults and select thresholds on validation data from the cost structure.
7. Calibrate scores on held-out groups, and recalibrate after any class reweighting.
8. For regression, scale targets, set $\varepsilon$ relative to the noise level, and handle extrapolation with a trend or physics component.
9. For anomaly detection, train on clean data covering all legitimate modes, set $\nu$ from the tolerated false-alarm rate, and validate with injected or historical faults.
10. Use kernel approximation or reduced-set methods when training size or edge constraints demand it.
11. Verify the validity of custom kernels (positive semi-definite Gram matrices) and normalize kernels when combining modalities.
12. Check explanations for physical plausibility, version all artifacts, and monitor drift, calibration, and alarm rates in production.

**Conclusion**

Support vector machines and kernel methods give CPS practitioners a mathematically grounded, convex, and strongly regularized toolbox for classification, regression, and novelty detection on moderate-size feature sets. The margin principle and the kernel trick let a small number of support vectors define flexible nonlinear boundaries, while kernels for histograms, sequences, and multi-sensor sums extend the approach to structured industrial data. Their limitations (superlinear training cost, uncalibrated scores, no extrapolation with bounded kernels, sensitivity to scaling and kernel parameters, and exposure to distribution shift) are manageable through kernel approximation, calibration, trend or physics components, group-aware validation, and drift monitoring. Used alongside linear baselines and tree ensembles, kernel methods remain a competitive and interpretable-by-inspection choice for fault diagnosis, soft sensing, and anomaly detection on the factory floor.

**Related Topics**

- Kernel PCA and kernel-based process monitoring
- Gaussian processes and Bayesian optimization for process parameters
- Maximum Mean Discrepancy for drift detection and domain adaptation
- Multiple Kernel Learning for multi-sensor fusion
- Time-series kernels (global alignment kernels, DTW variants) and sequence kernels
- Random Fourier Features, Nyström approximation, and scalable kernel learning
- Probability calibration and conformal prediction for margin-based classifiers
- Anomaly detection and one-class learning for sparse fault labels
- Ensemble methods: random forests and gradient boosting
- Feature engineering for sensor and signal data
- Model compression and distillation for edge deployment
- Transfer learning and domain adaptation across machines
## Dataset Bias, Coverage, and Distributional Shift


### Introduction and Scope

A trained machine-learning (ML) model can only be as trustworthy as the relationship between the data it was built on and the situations it meets in operation. Three concepts describe that relationship, and they are tightly linked:

- **Dataset bias** is a systematic difference between the data used to build or evaluate a model and the population or process the model is meant to serve. Bias distorts what the model learns and what the evaluation measures.
- **Coverage** is the extent to which a dataset spans the operating domain, including rare and safety-relevant conditions. Coverage gaps leave regions of the input space where model behavior is unsupported by evidence.
- **Distributional shift** is a change between the distribution of the data the model was trained or validated on and the distribution it encounters after deployment, or between any two stages of the pipeline. Shift invalidates the assumption that test performance transfers to the field.

Standard statistical learning theory assumes that training and deployment data are drawn independently from the same distribution. Real systems violate that assumption routinely, since data collection is opportunistic, environments change, sensors age, and deployment populations differ from development populations. Verification and Validation (V&V) of an ML component must therefore establish not just how well the model performs on a test set, but for whom, where, and under which conditions that performance claim holds, and how the claim is defended once conditions change.

This reference covers the taxonomy of bias sources, formal descriptions of shift, methods to measure coverage and detect bias and shift, statistical tools for estimating performance under shift, mitigation strategies, runtime monitoring, and how to express the resulting evidence in an assurance argument. It applies to software and robotics ML components, including perception, prediction, and learned decision functions.

**Key Points**

- Bias, coverage gaps, and shift are different phenomena that produce a common symptom: performance measured in development does not predict performance in operation.
- Aggregate metrics conceal all three. Detection requires slice-level analysis, comparison with deployment data, and monitoring over time.
- No method can guarantee robustness to an arbitrary unseen shift. Credible arguments define the operating domain, measure coverage against it, detect departures at runtime, and limit the consequences when departures occur.
- Fairness-type bias (unequal performance across groups) and safety-type bias (unequal performance across operating conditions) use the same analytical machinery, and both matter in V&V.
- Behavior of any given detector, threshold, or correction method varies with data and model. Numeric examples below are illustrative.

---

### Conceptual Relationships

```mermaid
flowchart TD
    A[Operating Domain: what the system must handle] --> B[Data Collection and Sampling Process]
    B --> C[Dataset: train, validation, test]
    C --> D[Trained Model]
    A --> E[Deployment Distribution]
    C -. bias: systematic mismatch .-> E
    C -. coverage gap: regions absent .-> A
    E -. shift over time .-> F[Future Deployment Distribution]
    D --> G[Performance in Operation]
    E --> G
    F --> G
    H[Measurement: slice metrics, coverage, drift detection] --> C
    H --> E
    I[Mitigation: data, training, architecture, runtime monitors, restriction] --> D
    I --> G
```

The three concepts occupy different positions in this picture:

| Concept | Where the Mismatch Lies | Typical Question |
| --- | --- | --- |
| Bias | Between the sampling process and the intended population | Does the dataset over- or under-represent some conditions, groups, or outcomes relative to what the system will meet? |
| Coverage | Between the dataset and the operating domain definition | Which regions of the domain have no or too little evidence? |
| Shift | Between two distributions across time, place, or pipeline stage | Has the input or label process changed since the model was built or validated? |

---

### Sources and Types of Dataset Bias

Bias enters at every stage of the data lifecycle. Identifying the stage points to the appropriate detection and correction approach.

#### Bias by Lifecycle Stage

| Stage | Bias Type | Description | Example |
| --- | --- | --- | --- |
| Problem framing | Specification bias | The target function or label definition omits or mis-weights relevant cases | "Pedestrian" defined to exclude wheelchair users or people carrying large objects |
| Sampling | Selection / sampling bias | Data source over-represents some conditions | Data recorded by a fleet operating mainly in sunny, dry regions |
| Sampling | Convenience bias | Data collected where it is easiest | Test recordings on well-maintained roads near the development site |
| Sampling | Survivorship bias | Only cases that passed a filter are recorded | Logging only completed runs, excluding aborted or failed ones |
| Sampling | Feedback-loop bias | The deployed system influences what data is collected next | A robot that avoids narrow passages never collects data from them |
| Measurement | Sensor and instrument bias | Device characteristics affect data | One camera model with a particular color response; a calibrated lab sensor versus field sensors |
| Measurement | Temporal bias | Data reflects a limited period | Collection only in summer months |
| Annotation | Labeler bias | Annotators apply rules unevenly or reflect their own perspective | Consistently labeling partly occluded persons as background |
| Annotation | Guideline bias | Rules encode a particular convention | Bounding box conventions that differ from the deployment consumer's convention |
| Annotation | Automation bias in labeling | Model-assisted pre-labels accepted without review | Pre-labels from an earlier detector carry over its blind spots |
| Preprocessing | Filtering and cleaning bias | Removal of "outliers" that are valid hard cases | Discarding blurred frames that represent real driving conditions |
| Splitting | Split bias | Splits differ systematically in composition | Test set from different sites than training without this being intended and documented |
| Evaluation | Metric bias | Metrics favor some outcomes | Accuracy dominated by common classes |
| Historical | Legacy bias | Data reflects past behaviors or infrastructure that no longer apply | Older road layouts or superseded regulations |

#### Statistical Description of Selection Bias

Let $S$ be a binary variable indicating whether a sample from the population is included in the dataset. The dataset distribution is the population distribution conditioned on selection:

$$P_{data}(x, y) = P_{pop}(x, y \mid S = 1) = \frac{P(S = 1 \mid x, y)\,P_{pop}(x, y)}{P(S = 1)}$$

The dataset differs from the population whenever the selection probability $P(S = 1 \mid x, y)$ depends on $x$ or $y$. Three cases are commonly distinguished:

- **Selection depends only on $x$** (covariate-based selection): $P(S = 1 \mid x, y) = P(S = 1 \mid x)$. The conditional $P(y \mid x)$ is preserved, and the effect is covariate shift, which importance weighting can correct if the selection probabilities are known or estimable.
- **Selection depends only on $y$** (label-based selection): $P(S = 1 \mid x, y) = P(S = 1 \mid y)$. The class prior changes while $P(x \mid y)$ is preserved. This is label shift, and it can be corrected by adjusting for the class priors.
- **Selection depends on both** (or on unobserved variables correlated with them): the conditional $P(y \mid x)$ itself is distorted, and no correction is possible from the dataset alone. External knowledge or new data is required.

#### Spurious Correlation as Bias

A dataset can contain correlations between the label $y$ and a nuisance attribute $a$ (background, device, site, time of day) that hold in the sampling process but not in deployment:

$$P_{data}(y, a) \neq P_{deploy}(y, a)$$

A model can use $a$ as a shortcut for $y$. Performance on data with the same correlation appears excellent, and it degrades when the correlation weakens or reverses. Such **shortcut learning** is a bias in what the dataset teaches, even when every individual label is correct.

**Example**

A weld-inspection classifier is trained on images where defective welds were mostly photographed under a particular lamp, and good welds under a different lamp. The model learns lighting color. In production, with a single lamp, its decisions become effectively random for the underlying defect signal.

---

### Coverage

#### Defining the Reference: The Operating Domain

Coverage is always relative to a reference. The reference is a structured description of the operating domain (often called the Operational Design Domain, ODD, in automated driving and robotics), for example:

- Environmental parameters: lighting, weather, time of day, surface conditions, temperature
- Scene parameters: road or terrain type, geometry, clutter, infrastructure
- Actor and object parameters: classes, sizes, poses, speeds, densities, occlusion levels
- Sensor parameters: sensor models, mounting, calibration state, contamination
- System parameters: platform speed, load, operating modes

A parameterized description allows measuring which parts of the domain the dataset actually reaches.

#### Combinatorial Growth and the Long Tail

If the domain is described by $d$ parameters with $k$ discretization levels each, the number of cells is:

$$N_{cells} = k^d$$

With $d = 8$ and $k = 6$, $N_{cells} = 6^8 \approx 1.7 \times 10^{6}$. Uniform coverage is neither achievable nor desirable. Real conditions follow heavy-tailed frequencies: a few configurations are very common, and a large number of configurations are individually rare while jointly significant. If a rare scenario class occurs with probability $q$ per unit of data collection, the expected amount of data needed to see $c$ examples is about $c/q$. For $q = 10^{-5}$ and $c = 50$, that is roughly $5 \times 10^{6}$ units of collection, which passive data gathering rarely delivers.

#### Coverage Measures

| Measure | Definition | Use | Limitation |
| --- | --- | --- | --- |
| Cell coverage | Fraction of prioritized parameter cells with at least $m_{min}$ independent samples | Slice-level completeness | Depends on the chosen parameters and binning |
| Group-aware cell coverage | Cells that also have at least $g_{min}$ distinct sessions, sites, or subjects | Prevents one recording from satisfying a cell | Requires reliable grouping metadata |
| Weighted (exposure-based) coverage | Sum of exposure probability of covered cells | Emphasizes common conditions | Can hide uncovered rare but critical cells |
| Criticality-weighted coverage | Weights cells by hazard relevance | Emphasizes safety-relevant regions | Requires a defensible criticality model |
| Pairwise / t-way coverage | Fraction of parameter-value pairs (or t-tuples) that appear together | Checks interactions at lower cost | Higher-order interactions can still be missed |
| Embedding-space coverage | Density or distance of the dataset in a learned feature space | Applies where parameters are not annotated | Feature space may not align with safety-relevant factors |
| Coverage relative to field data | Fraction of field samples that have a nearby training or test neighbor | Data-driven check on real conditions | Depends on the embedding and distance threshold |
| Neuron or structural coverage | Fraction of neurons or activation patterns triggered | Sometimes proposed as test adequacy | Reported to correlate weakly with failure detection or input diversity; not reliable on its own [Inference: results vary by model and metric] |

#### Coverage Calculation Example

```python
import pandas as pd
import numpy as np

def cell_coverage(df, axes, m_min, group_col=None, g_min=1, weights=None):
    """
    df: one row per labeled instance, with parameter columns.
    axes: {col: bin edges (list) or None for categorical}
    m_min: minimum samples per cell.
    group_col/g_min: require at least g_min distinct groups per cell.
    weights: optional Series indexed by cell (exposure or criticality).
    """
    b = df.copy()
    for col, edges in axes.items():
        if edges is not None:
            b[col] = pd.cut(b[col], bins=edges)
    keys = list(axes.keys())
    stats = b.groupby(keys, observed=False).size().rename("count").to_frame()
    if group_col:
        stats["groups"] = b.groupby(keys, observed=False)[group_col].nunique()
        stats["covered"] = (stats["count"] >= m_min) & (stats["groups"] >= g_min)
    else:
        stats["covered"] = stats["count"] >= m_min
    result = {
        "cells": len(stats),
        "covered_cells": int(stats["covered"].sum()),
        "unweighted": float(stats["covered"].mean()),
    }
    if weights is not None:
        w = weights.reindex(stats.index).fillna(0.0)
        result["weighted"] = float((w * stats["covered"]).sum() / w.sum())
    return result, stats[~stats["covered"]].sort_values("count")

axes = {
    "distance_m": [0, 10, 20, 40, 80],
    "lighting": None,
    "weather": None,
    "occlusion": None,
}
summary, gaps = cell_coverage(df, axes, m_min=300, group_col="session", g_min=15)
print(summary)
print(gaps.head())
```

**Output**

```text
{'cells': 108, 'covered_cells': 71, 'unweighted': 0.657, 'weighted': 0.934}
                                                count  groups  covered
distance_m lighting weather occlusion
(40, 80]   night    fog     heavy         2       1    False
(40, 80]   night    rain    heavy         9       3    False
(20, 40]   night    fog     partial      17       4    False
...
```

*(Illustrative.)* The exposure-weighted coverage (93%) is much higher than the unweighted coverage (66%), because most of the uncovered cells are rare. Whether that is acceptable depends on the criticality of those cells, which the weighted-by-exposure number does not show.

#### Coverage of Field Data by the Dataset

To check whether real deployment inputs have neighbors in the dataset, compute a novelty score for each field sample using distances in an embedding space $\phi$:

$$d(x) = \min_{x_i \in D} \|\phi(x) - \phi(x_i)\|_2$$

and report the fraction of field samples for which $d(x)$ exceeds a threshold $\tau$ calibrated on held-out in-domain data (for example, the 99th percentile of $d$ within the validation set). A high fraction indicates regions of the field distribution that the dataset does not cover. The threshold and embedding must themselves be validated against failure evidence, since distance in a learned feature space does not always track model failure [Inference].

---

### Distributional Shift: Formal Description

Let $x$ denote the input, $y$ the label, $P_{train}$ the distribution on which the model was trained and validated, and $P_{deploy}$ the distribution encountered in operation. The joint distribution factors in two ways:

$$P(x, y) = P(y \mid x)\,P(x) = P(x \mid y)\,P(y)$$

Different shifts change different factors.

| Shift Type | What Changes | What Is Preserved | Example |
| --- | --- | --- | --- |
| Covariate shift | $P(x)$ | $P(y \mid x)$ | New city with different lighting and architecture; same meaning of "pedestrian" |
| Label (prior) shift | $P(y)$ | $P(x \mid y)$ | Seasonal change in the proportion of cyclists |
| Concept shift (concept drift) | $P(y \mid x)$ | Possibly $P(x)$ | Changed regulations or annotation convention; changed meaning of a category |
| Sub-population shift | Mixture weights over subgroups | Within-subgroup distributions | Fleet expansion to a region with a different mix of vehicle types |
| Sensor / pipeline shift | The process generating $x$ from the scene | Scene semantics | New camera, firmware, compression setting, or image signal processor |
| Temporal drift | Any of the above, gradually |  | Aging sensors, evolving infrastructure and behavior |
| Adversarial / strategic shift | Inputs chosen or changed in response to the system |  | Deliberate manipulation; other agents adapting to the system |
| Domain shift (general) | Any combination across environments |  | Simulation to real world; one site to another |
| Novel class / open-set shift | New values of $y$ appear |  | Object types absent from training |

Concept shift is the most damaging for verification, because the evidence from the old distribution no longer describes the mapping from inputs to correct outputs, and it is also the hardest to detect from unlabeled inputs alone.

#### Loss Under Shift and Importance Weighting

The expected loss of a model $f$ under the deployment distribution is:

$$R_{deploy}(f) = E_{(x,y)\sim P_{deploy}}\left[\ell(f(x), y)\right]$$

Under **covariate shift** (with $P(y \mid x)$ unchanged and the support of $P_{deploy}(x)$ contained in that of $P_{train}(x)$), the deployment risk can be written using held-out labeled data from the source distribution:

$$R_{deploy}(f) = E_{(x,y)\sim P_{train}}\left[w(x)\,\ell(f(x), y)\right], \qquad w(x) = \frac{P_{deploy}(x)}{P_{train}(x)}$$

The estimated risk from $n$ samples is $\hat{R}_{deploy} = \frac{1}{n}\sum_{i=1}^{n} w(x_i)\,\ell(f(x_i), y_i)$. The variance grows with the spread of the weights. A useful diagnostic is the **effective sample size** of the weighted estimate:

$$n_{eff} = \frac{\left(\sum_i w_i\right)^2}{\sum_i w_i^2}$$

If a few samples carry most of the weight (small $n_{eff}$ relative to $n$), the estimate is unreliable, which signals poor overlap between the distributions.

Under **label shift** with known deployment class priors $\pi^{deploy}_c$ and training priors $\pi^{train}_c$, the weights are class-based:

$$w(y) = \frac{\pi^{deploy}_{y}}{\pi^{train}_{y}}$$

The deployment priors can be estimated without labels by methods such as black-box shift estimation, which solves a linear system involving the model's confusion matrix $C$ (with $C_{ij}$ the joint probability of predicting $i$ when the true class is $j$ on source data) and the distribution $\mu$ of predictions on deployment data:

$$\mu = C\,\pi^{deploy}$$

This estimation assumes that label shift is the only shift and that $C$ is invertible and well-conditioned [Inference: violations, such as concept shift, can produce misleading priors].

**Key Points**

- Importance weighting requires overlap: where $P_{deploy}(x) > 0$ but $P_{train}(x) = 0$, the weight is undefined and no reweighting can supply the missing evidence. This is precisely the coverage problem.
- Weight estimation in high dimensions is difficult, and results are sensitive to the estimator. Treat corrected estimates as approximate and report their uncertainty.

---

### Detecting and Measuring Bias

#### Slice-Based Analysis

The primary tool for finding bias in what a model has learned or what an evaluation measures is to compare performance across slices defined by meaningful attributes (conditions, sites, sensors, object types, demographics where relevant). For a metric $M$ and slices $s \in \mathcal{S}$:

- **Worst-slice performance**: $\min_s M_s$ for a metric where higher is better. It is the value an unlucky deployment will experience, and a small slice with large error can dominate the risk in its region.
- **Performance gap**: $\max_s M_s - \min_s M_s$.
- **Ratio to reference**: $M_s / M_{ref}$.

Each slice metric needs a confidence interval, and slices with few independent samples give wide intervals. A gap between slices is significant only if the intervals separate, considering the effective sample size when samples are grouped.

For a slice with $n_s$ samples grouped into clusters of average size $m$ and intra-cluster correlation $\rho$:

$$DEFF = 1 + (m - 1)\rho, \qquad n_{s,eff} = \frac{n_s}{DEFF}$$

#### Fairness-Style Measures

Where performance differences across groups have ethical, legal, or safety consequences, standard group-fairness measures can be computed. For a binary decision with prediction $\hat{y}$, label $y$, and group attribute $a$:

- **Demographic parity difference**: $P(\hat{y} = 1 \mid a = 0) - P(\hat{y} = 1 \mid a = 1)$
- **Equal opportunity difference** (true-positive-rate gap): $P(\hat{y} = 1 \mid y = 1, a = 0) - P(\hat{y} = 1 \mid y = 1, a = 1)$
- **Equalized odds**: equality of both true-positive and false-positive rates across groups.

These criteria cannot all be satisfied simultaneously in general when base rates differ across groups, so the choice of criterion is a requirements decision that has to be justified, not only computed [Inference: standard impossibility results apply under stated conditions]. In perception for robots and vehicles, the same computations apply to groups such as pedestrian age or size, clothing, mobility aids, skin tone in cameras, and vehicle types, where unequal recall is both a safety and a fairness concern.

```python
import numpy as np
import pandas as pd
from scipy.stats import beta

def wilson_interval(k, n, z=1.96):
    if n == 0:
        return (0.0, 1.0)
    p = k / n
    denom = 1 + z**2 / n
    center = (p + z**2 / (2 * n)) / denom
    half = z * np.sqrt(p * (1 - p) / n + z**2 / (4 * n**2)) / denom
    return (center - half, center + half)

def slice_recall_report(df, slice_cols, y_col="y_true", pred_col="y_pred",
                        group_col=None, rho=0.0):
    rows = []
    positives = df[df[y_col] == 1]
    for key, g in positives.groupby(slice_cols, observed=True):
        n = len(g)
        k = int((g[pred_col] == 1).sum())
        if group_col and g[group_col].nunique() > 0:
            m = n / g[group_col].nunique()
            deff = 1 + (m - 1) * rho
        else:
            deff = 1.0
        n_eff = n / deff
        k_eff = k / deff
        lo, hi = wilson_interval(k_eff, n_eff)
        rows.append({"slice": key, "n": n, "n_eff": round(n_eff, 1),
                     "recall": k / n, "ci_low": lo, "ci_high": hi})
    out = pd.DataFrame(rows).sort_values("recall")
    return out

def slice_gap(report):
    return float(report["recall"].max() - report["recall"].min())
```

**Output**

```text
   slice                 n   n_eff  recall  ci_low  ci_high
   (night, wheelchair)   140   9.3   0.821   0.60    0.93
   (dusk, child)         420  22.6   0.874   0.75    0.94
   (day, adult)         9800 180.4   0.981   0.96    0.99
gap = 0.160
```

*(Illustrative.)* The wide intervals for the worst slices show the limited statistical support, and the gap between the best and worst slices flags a bias that the overall recall (about 0.98) conceals.

#### Testing for Spurious Attributes

- **Attribute-only baseline**: train a simple model to predict $y$ from metadata alone (site, device, time, background statistics). Accuracy well above the base rate indicates that nuisance attributes leak information about the label.
- **Counterfactual and masking tests**: remove or randomize the object region and check whether the model still predicts $y$ from context; swap backgrounds or apply controlled edits to nuisance attributes and measure prediction change.
- **Worst-group analysis**: identify groups defined by the combination of label and nuisance attribute (for example, "defective, lamp A" versus "defective, lamp B"), and compare group accuracies. A large gap between the majority and minority combinations indicates shortcut reliance.
- **Ablation by source**: remove one site or device from training and observe how accuracy on that source changes.

#### Annotation Bias Checks

- Inter-annotator agreement per slice (kappa or Krippendorff's alpha), since agreement often drops in exactly the difficult slices.
- Audit error rate per slice by expert re-labeling of stratified samples.
- Annotator-level effects: compare label distributions per annotator after controlling for content.

---

### Detecting and Quantifying Distributional Shift

Shift detection compares two samples: a reference sample $D_{ref}$ (training, validation, or a recent stable period) and a current sample $D_{cur}$ (field data, a new site, a new time window).

#### Univariate Measures

For a feature discretized into bins with reference proportions $q_i$ and current proportions $p_i$:

**Population Stability Index**

$$PSI = \sum_i (p_i - q_i)\ln\frac{p_i}{q_i}$$

**Kullback-Leibler divergence**

$$D_{KL}(p \,\|\, q) = \sum_i p_i \ln\frac{p_i}{q_i}$$

**Jensen-Shannon divergence**, a symmetric and bounded alternative:

$$JSD(p, q) = \tfrac{1}{2}D_{KL}(p \,\|\, m) + \tfrac{1}{2}D_{KL}(q \,\|\, m), \qquad m = \tfrac{1}{2}(p + q)$$

**Kolmogorov-Smirnov statistic** for continuous features:

$$D_{KS} = \sup_x \left|F_{ref}(x) - F_{cur}(x)\right|$$

where $F$ denotes the empirical cumulative distribution function.

**Wasserstein-1 distance** (earth mover's distance), which respects the geometry of the feature axis:

$$W_1(P, Q) = \int \left|F_P(x) - F_Q(x)\right| dx \quad \text{(one dimension)}$$

Common cutoff bands for PSI (for example, below 0.1 stable, above 0.25 significant) are conventions from credit-risk modeling and must be calibrated for the application [Inference].

#### Multivariate Two-Sample Tests

**Maximum Mean Discrepancy (MMD)** with kernel $k$:

$$MMD^2(P, Q) = E_{x,x'\sim P}[k(x,x')] + E_{y,y'\sim Q}[k(y,y')] - 2E_{x\sim P,\,y\sim Q}[k(x,y)]$$

An unbiased estimate from samples of sizes $n$ and $m$ is computed from kernel evaluations, and significance is judged by a permutation test: repeatedly shuffle the pooled samples, recompute the statistic, and take the fraction of permuted statistics at least as large as the observed one as the $p$-value.

**Classifier two-sample test**: train a classifier to distinguish reference samples from current samples on a training portion, and evaluate it on held-out samples. An area under the receiver operating characteristic curve (AUC) close to 0.5 indicates that the samples are hard to tell apart. A high AUC indicates shift, and the classifier's most informative features (or explanations) point to what changed.

```python
import numpy as np

def psi(ref, cur, bins=10, eps=1e-6):
    edges = np.quantile(ref, np.linspace(0, 1, bins + 1))
    edges[0], edges[-1] = -np.inf, np.inf
    q = np.histogram(ref, bins=edges)[0] / len(ref)
    p = np.histogram(cur, bins=edges)[0] / len(cur)
    q, p = np.clip(q, eps, None), np.clip(p, eps, None)
    return float(np.sum((p - q) * np.log(p / q)))

def mmd2_rbf(X, Y, gamma=None):
    from sklearn.metrics.pairwise import rbf_kernel
    if gamma is None:
        Z = np.vstack([X, Y])
        d = np.linalg.norm(Z[:200, None] - Z[None, :200], axis=-1)
        gamma = 1.0 / (2 * np.median(d[d > 0]) ** 2)
    Kxx, Kyy, Kxy = rbf_kernel(X, X, gamma=gamma), rbf_kernel(Y, Y, gamma=gamma), rbf_kernel(X, Y, gamma=gamma)
    n, m = len(X), len(Y)
    np.fill_diagonal(Kxx, 0); np.fill_diagonal(Kyy, 0)
    return Kxx.sum() / (n * (n - 1)) + Kyy.sum() / (m * (m - 1)) - 2 * Kxy.mean()

def permutation_pvalue(X, Y, stat_fn, n_perm=200, seed=0):
    rng = np.random.default_rng(seed)
    obs = stat_fn(X, Y)
    pooled = np.vstack([X, Y])
    count = 0
    for _ in range(n_perm):
        idx = rng.permutation(len(pooled))
        Xp, Yp = pooled[idx[:len(X)]], pooled[idx[len(X):]]
        count += stat_fn(Xp, Yp) >= obs
    return (count + 1) / (n_perm + 1), obs

def classifier_two_sample_auc(X_ref, X_cur, seed=0):
    from sklearn.ensemble import GradientBoostingClassifier
    from sklearn.model_selection import cross_val_predict
    from sklearn.metrics import roc_auc_score
    X = np.vstack([X_ref, X_cur])
    y = np.r_[np.zeros(len(X_ref)), np.ones(len(X_cur))]
    clf = GradientBoostingClassifier(random_state=seed)
    p = cross_val_predict(clf, X, y, cv=5, method="predict_proba")[:, 1]
    return float(roc_auc_score(y, p))
```

**Output**

```text
PSI(brightness)          : 0.31
MMD^2 p-value (200 perms): 0.005
Classifier two-sample AUC: 0.83
```

*(Illustrative.)* All three indicators point to a substantial shift. The next step is diagnosis (which features, which sub-populations), not an automatic conclusion that performance has degraded.

#### Feature Space Choices

- **Raw inputs** (pixels, point clouds) are high-dimensional, and simple statistics on them rarely reflect semantic change.
- **Handcrafted statistics** (brightness, contrast, noise level, blur measure, object count, object size distribution) are interpretable, and they map to operating-domain parameters.
- **Model embeddings** (penultimate-layer features) reflect what the model considers relevant, and they support density and distance-based detection.
- **Model outputs** (confidence distribution, predicted class frequencies, detection counts) are cheap to monitor and need no additional models, but they change only when the model itself reacts to the shift.

#### Label-Dependent Detection

When labels are available (for a sampled subset of field data), monitor performance metrics directly. When labels arrive late or rarely, use proxy signals (confidence, disagreement between redundant channels, downstream corrections, human interventions), and estimate performance under shift using techniques such as importance-weighted validation or confidence-based estimators, with the caveat that these estimators can be wrong under concept shift.

#### Detecting Shift Over Time

For streaming data, apply sequential procedures. A **CUSUM** chart for a monitored statistic $x_t$ with in-control mean $\mu_0$, slack $\kappa$, and threshold $h$ accumulates deviations:

$$S_t = \max\bigl(0,\; S_{t-1} + x_t - \mu_0 - \kappa\bigr)$$

and signals when $S_t > h$. For an event rate modeled as Poisson (for example, low-confidence detections per 1,000 km), the sequential probability ratio test compares a baseline rate $\lambda_0$ with an elevated rate $\lambda_1$ using the log-likelihood ratio after $k$ events in exposure $T$:

$$\Lambda = k\,\ln\frac{\lambda_1}{\lambda_0} - (\lambda_1 - \lambda_0)\,T$$

Both approaches need thresholds chosen for an acceptable false-alarm rate, and both assume that the in-control behavior is stable and well characterized [Inference].

---

### Performance Under Shift: What Can Be Claimed

A test result is a statement about the test distribution. Claims about other distributions require additional assumptions or evidence.

| Situation | What the Evidence Supports | Additional Requirement for a Deployment Claim |
| --- | --- | --- |
| Test data drawn from the same distribution as deployment | Estimate of deployment performance with statistical uncertainty | Demonstrate representativeness; handle drift over time |
| Test data covers deployment but with different proportions | Per-slice performance; reweighted aggregate | Justified weights (exposure model) and overlap |
| Deployment contains regions absent from test data | Nothing about those regions | Restrict the claim, collect data, or protect with runtime measures |
| Held-out sites, sensors, or seasons available | Estimate of cross-domain generalization | Argue that the held-out domains resemble future domains |
| Shift is unknown but bounded | Worst-case or robust estimates | Justified bound and a method that respects it |
| Shift is arbitrary | No guarantee | Detection, restriction, and consequence limitation |

#### Domain Generalization Estimates

Leave-one-domain-out evaluation (train on all sites but one, test on the held-out site, repeat) gives an empirical distribution of performance across unseen domains. Reporting the mean, the spread, and the worst held-out result is more informative than a single in-domain figure. It estimates the performance on new domains only to the extent that future domains resemble the held-out ones.

#### Bounding Deployment Risk Under a Bounded Shift

One way to reason about a bounded shift is to allow deployment distributions within a divergence ball around the reference. For a shift bounded by total variation distance $TV(P_{deploy}, P_{test}) \leq \epsilon$ and a loss bounded in $[0, 1]$, the deployment risk satisfies:

$$R_{deploy}(f) \leq R_{test}(f) + \epsilon$$

The bound is simple and often loose, and it depends on being able to justify the value of $\epsilon$, which is difficult to obtain in high dimensions. It is useful mainly to show the structure of the argument: a claim about deployment risk equals a test result plus an explicit, justified allowance for shift.

---

### Mitigation Strategies

Mitigation acts at four levels: data, training, architecture, and operation. No single level suffices.

#### Data-Level

| Action | Purpose | Cautions |
| --- | --- | --- |
| Targeted data collection for coverage gaps | Add evidence where the dataset is thin | Ensure independent groups, not repeated captures of one scene |
| Reweighting or resampling | Correct known selection or class-prior differences | High-variance weights; verify effect on tail slices |
| Stratified and quota sampling | Achieve planned representation | Requires an accurate domain model |
| Guideline revision and relabeling | Reduce annotation bias | Track guideline versions; relabel consistently |
| Synthetic data and simulation | Cover rare, dangerous, or new conditions | Needs a validity argument; verify on real data |
| Augmentation | Add nuisance variation (brightness, noise, blur, weather) | Unrealistic augmentation adds artifacts; augment only training data |
| Removal or repair of spurious cues | Break shortcut correlations | May reduce measured accuracy while improving robustness |
| Active learning and uncertainty-driven collection | Acquire informative samples | Can bias toward hard cases; keep an unbiased evaluation set |

#### Training-Level

- **Robust optimization across groups** (for example, minimizing the worst-group loss instead of the average) targets the worst slice directly, at the possible cost of average performance:

$$\min_\theta \max_{g \in \mathcal{G}} \; E_{(x,y)\sim P_g}\left[\ell(f_\theta(x), y)\right]$$

- **Domain-invariant representation learning and domain generalization methods** aim to learn features that do not depend on the domain. Empirical comparisons have found that carefully tuned baselines are competitive with many specialized methods, so any such method must be verified on held-out domains [Inference].
- **Invariance-promoting objectives and consistency regularization** with respect to nuisance transformations.
- **Adaptation to a new domain** (fine-tuning, unsupervised domain adaptation, test-time adaptation) can improve performance in the target domain but changes the verified artifact, so it triggers re-verification.
- **Calibration under shift**: temperature scaling fitted on in-domain data usually leaves calibration poorer under shift, so calibration should be evaluated on shifted data, and calibration methods designed for shift may be needed.

#### Architecture-Level

- Redundant channels with different sensor physics and, where possible, different data and model families, so that a shift that degrades one channel does not degrade all. Independence must be argued against shared triggering conditions and shared training data.
- Input and output monitors, out-of-distribution detectors, and cross-channel plausibility checks.
- A deterministic supervisor or safety envelope that bounds the consequences of learned-component errors.
- Uncertainty estimation (ensembles, evidential methods, Monte Carlo dropout) feeding decision logic.

#### Operation-Level

- Runtime detection of departures from the validated envelope, with defined responses (alert, degrade, restrict, minimal risk behavior).
- Field monitoring with drift indicators, trigger-based logging, and periodic re-estimation of performance on sampled labeled data.
- Controlled updates with regression testing, non-inferiority tests, and staged rollout.
- Operating-domain enforcement, so that the function is not active where evidence is absent.

---

### Runtime Detection of Out-of-Envelope Inputs

Offline coverage and shift analysis cannot foresee every input. A runtime **envelope monitor** compares each incoming input (or a short window of inputs) with the validated distribution and flags departures.

#### Common Approaches

| Approach | Signal | Strength | Weakness |
| --- | --- | --- | --- |
| Softmax / max-confidence | Model confidence | Cheap | Overconfident on many out-of-distribution inputs |
| Ensemble disagreement | Variance across models | Often informative | Cost; ensemble members share biases |
| Feature-space distance | Mahalanobis distance to class-conditional Gaussians in the embedding space | Effective for many settings | Assumes approximately Gaussian features; sensitive to layer choice |
| Density estimation | Likelihood of the input under a generative model | Model-agnostic in principle | Likelihood can be high for out-of-distribution inputs [Inference: reported failure mode of some deep generative models] |
| Reconstruction error | Autoencoder error | Simple | Reconstructs simple out-of-distribution inputs well |
| Input quality metrics | Blur, exposure, noise, contamination | Interpretable, tied to sensor issues | Misses semantic novelty |
| Conformal / nonconformity scores | Rank of a score against a calibration set | Distribution-free guarantee under exchangeability | Guarantee fails under shift, which is the case of interest |
| Cross-sensor consistency | Disagreement between channels | Independent of any one model | Only detects errors that differ between channels |

For a class-conditional Gaussian model in embedding space with class mean $\mu_c$ and shared covariance $\Sigma$, the Mahalanobis score of input $x$ is:

$$M(x) = \min_c \; (\phi(x) - \mu_c)^{\top}\Sigma^{-1}(\phi(x) - \mu_c)$$

with larger values indicating more unfamiliar inputs. The alarm threshold $\tau$ is set from in-domain validation data (for example, at the 99th percentile) and evaluated for detection rate and false-alarm rate on datasets that contain genuine field novelties, not just standard benchmark out-of-distribution sets, since detectors often score higher on benchmark novelty than on real novelty [Inference].

```python
import numpy as np

class MahalanobisMonitor:
    def __init__(self, tau_quantile=0.99):
        self.tau_quantile = tau_quantile

    def fit(self, feats, labels, val_feats):
        classes = np.unique(labels)
        self.means = {c: feats[labels == c].mean(axis=0) for c in classes}
        centered = np.vstack([feats[labels == c] - self.means[c] for c in classes])
        cov = np.cov(centered, rowvar=False) + 1e-6 * np.eye(feats.shape[1])
        self.prec = np.linalg.inv(cov)
        self.tau = np.quantile(self.score(val_feats), self.tau_quantile)
        return self

    def score(self, feats):
        s = np.full(len(feats), np.inf)
        for mu in self.means.values():
            d = feats - mu
            s = np.minimum(s, np.einsum("ij,jk,ik->i", d, self.prec, d))
        return s

    def is_out_of_envelope(self, feats):
        return self.score(feats) > self.tau
```

**Key Points**

- A monitor is an ML-adjacent component with its own failure modes, so it needs its own requirements, verification (detection rate, false-alarm rate, latency), and monitoring.
- False alarms have costs. A monitor that fires constantly forces degraded operation or gets ignored. Thresholds are a trade-off that should be set from the consequences of each error type.
- Monitor detection is limited to what the monitor's features can see. A shift in $P(y \mid x)$ (concept shift) is invisible to a monitor that looks only at inputs.

---

### Field Monitoring for Bias, Coverage, and Shift

After deployment, the validated distribution is a reference to compare against, and the field provides the current distribution.

| Indicator | Detects | Notes |
| --- | --- | --- |
| Input feature drift (PSI, MMD, embedding distance) | Covariate shift | Compare with a stable reference window; segment by site and sensor |
| Output distribution drift (class frequencies, confidence histograms) | Label shift, model behavior change | Changes may be real-world changes or model artifacts |
| Fraction of inputs flagged out-of-envelope | Coverage gaps encountered in operation | Track by condition and region |
| Cross-channel disagreement rate | Channel-specific degradation | Independent of labels |
| Sampled-label performance | Actual performance, including concept shift | Requires ongoing labeling; use stratified sampling |
| Slice performance over time | Bias and regional degradation | Needs enough labeled volume per slice |
| Operator interventions and overrides | Unacceptable behavior | Biased toward visible failures |
| Sensor health and contamination statistics | Sensor and pipeline shift | Ties to maintenance |
| Coverage of field data by the dataset | New scenarios entering the field | Compute novelty scores and cluster novel samples |
| New-scenario discovery rate | Saturation of scenario catalog | Species-discovery estimators such as Good-Turing |

The **Good–Turing estimator** approximates the probability that the next event belongs to a type not seen before as $P_{new} \approx N_1 / N$, where $N$ is the total number of classified events and $N_1$ is the number of event types observed exactly once. It assumes stable sampling and consistent classification, and it says nothing about types that never occur in the observed data [Inference].

Field data are observational and selectively logged. Rates should be computed against exposure measured independently of event triggers, and stratified by software version, site, and condition to avoid Simpson's paradox, where a trend in aggregate data reverses within strata.

#### Response Playbook

```mermaid
flowchart TD
    A[Drift or Coverage Signal] --> B[Verify Signal: data integrity, version, pipeline artifact?]
    B --> C{Genuine Shift?}
    C -- No --> D[Fix Pipeline, Tune Detector, Record]
    C -- Yes --> E[Diagnose: which features, sub-populations, sites, sensors]
    E --> F[Estimate Impact: sampled labels, slice metrics, replay of flagged inputs]
    F --> G{Performance Claim Still Supported?}
    G -- Yes --> H[Continue Monitoring, Update Reference If Justified]
    G -- Partially --> I[Restrict Domain or Increase Protection]
    G -- No --> J[Contain: restrict function, fallback, notify]
    I --> K[Collect Data, Retrain or Adapt, Re-Verify]
    J --> K
    K --> L[Regression and Non-Inferiority Testing]
    L --> M[Staged Rollout and Argument Update]
    M --> A
```

---

### Expressing the Evidence in an Assurance Argument

Claims about dataset bias, coverage, and shift belong in the assurance argument as explicit claims with evidence and stated assumptions.

| Claim | Evidence | Assumption to Monitor |
| --- | --- | --- |
| The dataset covers the defined operating domain to the required level | Coverage tables (cell and group-aware), coverage of field data, documented exclusions | Domain definition is complete; exposure model is current |
| Known biases have been identified and controlled | Bias analysis by lifecycle stage, slice metrics with confidence intervals, spurious cue tests, annotation audits | Slice definitions capture the relevant factors |
| Performance holds across relevant slices | Per-slice results with effective sample sizes; worst-slice results | Test data independent of training; labels accurate |
| Performance transfers to new domains within stated limits | Held-out site, sensor, and season results | Future domains resemble held-out domains |
| Shift is detected before it invalidates the claim | Detector specification, detection rate and false-alarm rate on realistic shifts, monitoring latency | Detector features capture the shifts that matter |
| Consequences of undetected shift are limited | Redundancy, safety envelope, fallback tests | Independence of channels, including shared triggering conditions |
| Argument is maintained after deployment | Field monitoring plan, update triggers, regression process | Field logging is unbiased enough to detect problems |

**Defeaters** (reasons the argument may be wrong) should be listed explicitly, for example: "Night-time heavy-rain pedestrian data comes from two sessions," "Embedding-based novelty threshold not validated against failure evidence," "Concept shift in labeling convention would not be detected by input-only monitors."

---

### Worked Example: Lane Detection for a Delivery Robot Fleet Expansion

**Context**

A camera-based lane and path-edge detector for sidewalk delivery robots was validated in one city and is being deployed to two more. The validation report shows 98.5% path-edge recall on the in-domain test set. Numbers are illustrative.

**Step 1: Bias analysis of the existing dataset**

| Stage | Finding |
| --- | --- |
| Sampling | 87% of frames recorded between 10:00 and 16:00; only 2% at dusk or night |
| Sampling | Recordings from paved concrete sidewalks (91%); few brick, gravel, or worn surfaces |
| Measurement | 92% of data from a single camera model; two later models differ in color response |
| Annotation | Path edges under leaf litter or snow labeled inconsistently (kappa 0.48 on these frames versus 0.86 overall) |
| Feedback loop | Robots avoid narrow or cluttered sidewalks, so those are rare in the data |
| Spurious cue | A metadata-only model predicts edge visibility with 68% accuracy from time of day and city zone, indicating context leakage |

**Step 2: Coverage analysis against the operating domain**

- Domain parameters: surface type (5 levels), lighting (4), weather (4), surface condition (clean, leaf litter, wet, snow), obstruction density (3), camera model (3).
- Prioritized cells (excluding physically impossible combinations): 420. Cells meeting the minimum of 300 independent frames from at least 15 sessions: 141 (34%). Exposure-weighted coverage: 88%, because the uncovered cells are rare, but they include hazardous cases (wet brick at dusk, leaf litter with low sun).

**Step 3: Shift assessment for new cities**

- Field samples from the pilot in new city A (2,000 frames, unlabeled) versus the training set:
  - Brightness PSI: 0.08 (stable). Surface texture statistics PSI: 0.34 (shifted).
  - Classifier two-sample test AUC on embeddings: 0.87. The most informative features are surface texture and curb color.
- 23% of city A field frames are flagged by the embedding-based novelty monitor (validated threshold: 1% on in-domain validation data). A manual review of a sample of 200 flagged frames finds that 61% show materials or curb designs absent from training.

**Step 4: Labeled estimate of the shift impact**

- 1,200 stratified frames from city A are labeled by two annotators plus adjudication.
- Edge recall in city A: 91.2% overall. On brick surfaces: 82.7% (95% interval about 76% to 88% based on effective sample size). Compare with 98.5% in-domain.
- Importance-weighted estimate of city A performance from in-domain test data, using a classifier-based density ratio: 94.9% with an effective sample size of only 71 out of 12,000 test frames. The team judges the weighting unreliable due to poor overlap, and relies on the directly labeled sample.

**Step 5: Countermeasures**

- Targeted collection on brick, gravel, and worn surfaces at dusk, from at least 20 sessions per cell; add all three camera models to the training and test groupings.
- Revise the annotation guideline for leaf litter and snow; relabel affected frames with redundant annotation; re-audit.
- Break the metadata shortcut: rebalance training frames across time-of-day and city zone; retest the metadata-only baseline.
- Add an embedding-based envelope monitor with a validated threshold. When the monitor flags a sustained run, the robot reduces speed and increases clearance, and requests remote supervision if the flag persists.
- Introduce a second channel using a short-range depth sensor for curb detection, with the dependence analysis noting that both channels degrade under heavy snow.
- Restrict the deployment claim: snow and heavy leaf litter excluded from the operating domain until data are available.

**Step 6: Monitoring and update plan**

- Weekly drift reports by city and camera model (PSI on texture and brightness, MMD on embeddings, flagged-frame fraction).
- Continuous stratified labeling of a small sample of field frames for per-slice recall estimates.
- Trigger-based logging for monitor flags, cross-channel disagreement, and remote-supervision requests.
- Any retraining triggers regression on the field-derived library, negative-flip and non-inferiority checks per slice, and staged rollout.

**Conclusion**

The original headline number described one city, one dominant camera, and a limited set of surfaces and lighting conditions. The revised claim is stated per operating-domain slice with confidence bounds, identifies the uncovered regions explicitly, includes a detector and response for departures from the validated envelope, and defines how the argument is maintained as the fleet expands.

---

### Common Pitfalls

- Reporting aggregate metrics without slice analysis, so weak conditions, groups, or sites are invisible.
- Treating dataset size as coverage, when the samples come from few sessions, sites, or subjects.
- Measuring coverage against the dataset's own contents instead of an independent operating-domain definition.
- Assuming an enriched or stress-oriented test set represents deployment proportions.
- Assuming that shift means only covariate shift, and using input-only monitors while concept shift goes unnoticed.
- Applying importance weighting where distributions barely overlap, producing high-variance or meaningless corrections.
- Setting drift thresholds (PSI bands, distance quantiles) from conventions in other fields without checking them against actual performance loss.
- Relying on out-of-distribution detectors validated only on benchmark novelty sets rather than realistic field novelty.
- Deploying an out-of-envelope monitor with no defined system response, or with a threshold that causes constant alarms.
- Using conformal or calibration guarantees outside their exchangeability assumption, without noting that shift invalidates them.
- Cleaning or filtering "outliers" that are legitimate rare conditions, which raises measured accuracy and narrows real coverage.
- Missing feedback-loop bias: retraining on data collected by the deployed system without exploration or independent sampling.
- Ignoring sensor, firmware, and calibration variation as a source of shift.
- Computing rates from triggered logs without independent exposure normalization.
- Adapting or retraining for a new domain without re-verifying the adapted model on the old domains and on the new one.
- Treating a fairness-style disparity as unrelated to safety, or a condition-based weakness as unrelated to fairness, when both are performance gaps across sub-populations.

---

### Practical Checklist

1. Define the operating domain as a parameterized structure before evaluating coverage, and prioritize cells by exposure and criticality.
2. Analyze bias by lifecycle stage: framing, sampling, measurement, annotation, preprocessing, splitting, and evaluation.
3. Report metrics per slice with confidence intervals based on effective sample sizes, and include worst-slice and gap statistics.
4. Measure coverage using group-aware cell counts, and compare field data against the dataset with a validated novelty measure.
5. Test for spurious attributes with metadata-only baselines, masking, counterfactual edits, and worst-group analysis.
6. Audit annotation quality per slice, and revise guidelines where agreement is lowest.
7. Evaluate cross-domain generalization with held-out sites, sensors, and seasons, and report the spread and worst case.
8. Compare training, validation, test, and field distributions using univariate indices, multivariate two-sample tests, and classifier tests, with diagnosis of what changed.
9. Use importance weighting only where overlap is adequate, and report the effective sample size of the weights.
10. Mitigate through targeted data, guideline fixes, training changes, redundant architecture, and domain restrictions, and verify each mitigation.
11. Implement runtime envelope monitors with defined thresholds, responses, and measured detection and false-alarm rates.
12. Monitor field drift, novelty, slice performance, and sampled-label performance, normalized by independent exposure.
13. State bias, coverage, and shift claims and defeaters explicitly in the assurance argument, and define update triggers.
14. Re-verify after any data change, adaptation, or retraining, including regression on previously validated slices and domains.

---

### Related Topics

- Operational Design Domain specification and monitoring
- Slice-based evaluation and worst-group performance analysis
- Fairness metrics and their trade-offs
- Shortcut learning and spurious correlation testing
- Covariate shift, label shift, and concept drift estimation
- Two-sample testing, MMD, and classifier-based shift detection
- Out-of-distribution detection and uncertainty estimation
- Domain generalization and domain adaptation
- Sequential change detection (CUSUM, SPRT) for field monitoring
- Coverage criteria and input-space modeling for ML
- Synthetic data validity and sim-to-real gap assessment
- Assurance cases with defeaters for data-driven components
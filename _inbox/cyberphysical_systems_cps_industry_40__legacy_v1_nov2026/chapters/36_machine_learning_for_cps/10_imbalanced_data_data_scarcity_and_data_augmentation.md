## Imbalanced Data, Data Scarcity, and Data Augmentation


### Overview

In Cyber-Physical Systems (CPS), meaning systems that tightly couple sensing, computation, networking, and physical actuation, the events a machine learning model most needs to recognize are the ones that happen least: bearing failures, process excursions, safety trips, cyber-attacks, and rare operating regimes. Three related data problems follow from this:

- **Class imbalance**: one or more classes (usually the faults) are far less frequent than the normal class.
- **Data scarcity**: the absolute number of labeled examples, labeled units, or covered operating conditions is too small to train or validate a model reliably.
- **Data augmentation**: techniques that enlarge or diversify the training set, either by transforming real data or by synthesizing new data from models and simulators.

These problems interact. A dataset can be large but contain only a handful of failures, in which case the effective sample size is the number of failure events, not the number of rows. Fixing one problem with the wrong tool can also create another: oversampling can leak information across validation folds, and augmentation can produce physically impossible signals that teach a model the wrong thing.

**Key Points**

- The number of **minority events** (and the number of independent units that produced them) bounds what a model can learn, not the total number of windows.
- Resampling, augmentation, and any fitted preprocessing must be applied **inside the training portion only**. Validation and test data must keep the real, untouched distribution.
- In CPS, augmentation must respect physics: a transformation is valid only if it preserves the label and produces signals the real system could plausibly generate.
- Start with the cheapest, safest tools (class weights, threshold selection, appropriate metrics), and add resampling, augmentation, or synthetic data only when evaluation shows they help.
- Calibrated probabilities and operating thresholds must be re-established on untouched validation data after any rebalancing.

### Why These Problems Are Structural in CPS

| Source | Mechanism | Consequence |
| --- | --- | --- |
| Rare failures | Well-maintained assets rarely fail, and safety systems intervene before failure | Fault prevalence is often well below 1% of windows |
| Run-to-failure is expensive or unsafe | Operators avoid letting equipment fail, and destructive testing is costly | Few or no complete degradation trajectories |
| Many failure modes | Each mode (bearing, misalignment, imbalance, lubrication, electrical) is individually rare | Long-tailed multi-class distribution with tiny classes |
| Few units | A plant may have tens of machines, not thousands | Few independent samples of unit-to-unit variability |
| Label cost and delay | Labels come from technician inspection, maintenance logs, or post-mortems | Labeled data is scarce, late, and noisy |
| Operating-condition coverage | Loads, speeds, temperatures, and recipes vary | Rare conditions are under-represented even among "normal" data |
| Overlapping windows | Sliding windows with stride smaller than window length are near-duplicates | The effective number of independent samples is far below the row count |
| Safety and privacy constraints | Fault injection on live assets may be forbidden, and plants may not share data | Limited ability to collect or pool data |
| Simulation-to-reality gap | Simulators and digital twins generate abundant data that does not match reality | Synthetic data helps only if its fidelity is verified |

### Taxonomy of the Problem

#### Types of Imbalance

- **Between-class imbalance**: the ratio of majority to minority samples is large.
- **Within-class imbalance (small disjuncts)**: a class consists of several sub-populations (fault severities, operating regimes), some of them tiny. A classifier can achieve good class-level recall while missing a whole sub-population.
- **Per-unit imbalance**: faults occur on only some machines. Some units contribute no positive samples at all.
- **Temporal imbalance**: faults cluster late in a unit's life or in specific seasons.
- **Imbalance combined with label noise**: mislabeled minority samples are disproportionately harmful, since each one is a large fraction of a small class.
- **Imbalance combined with overlap**: when classes overlap heavily in feature space (an early-stage fault looks like normal variation), imbalance is much harder to handle than when classes are separable.

The **imbalance ratio** is

$$\text{IR} = \frac{N_{\text{majority}}}{N_{\text{minority}}}$$

and the prevalence of the minority class is $\pi = N_{\text{minority}} / N$.

#### Types of Scarcity

| Type | Description | Typical remedy family |
| --- | --- | --- |
| Few samples overall | Small $N$ in every class | Simpler models, regularization, augmentation, transfer |
| Few labels, many unlabeled samples | Plenty of raw sensor data, little annotation | Semi-supervised, self-supervised, active learning, weak supervision |
| Few positive events | Failures are rare | Cost-sensitive learning, anomaly detection, simulation, fault injection |
| Few units | Little unit-to-unit variability observed | Transfer, domain adaptation, domain randomization, group-aware validation |
| Few operating conditions | Narrow coverage | Simulation, design of experiments, targeted data collection |
| No labeled faults | Only normal data exists | One-class and anomaly detection, physics-based injection |

**Example**

A wind-farm gearbox dataset has 40 turbines, each logging 10-minute SCADA aggregates for three years. That is about 6 million rows, but only 12 gearbox failures. The imbalance ratio at the row level is enormous, yet the more important number is 12 failure events from at most 12 distinct turbines. Any model trained on this data has seen only 12 independent examples of the failure process, so unit-level generalization, not row-level accuracy, is the central uncertainty.

### Effective Sample Size and Sample Complexity

Several quantities can be much smaller than the number of rows:

- **Independent events**: count failures or anomalous episodes, not anomalous windows. A single 6-hour fault episode sliced into 1-second windows yields thousands of positive rows but is still one event.
- **Independent segments**: with window length $W$ and stride $S < W$, consecutive windows overlap. As a rough heuristic, the number of nearly independent segments is on the order of $N \cdot S / W$ (an approximation, which ignores longer-range autocorrelation).
- **Independent units**: samples from the same machine share hidden conditions (mounting, calibration, wear history).

A common rule of thumb for logistic-regression-style models is to have at least about 10 events per candidate predictor variable. It is a heuristic, not a guarantee, and it counts events, not rows.

**Learning curves** show whether more data would help. Plot validation performance against training-set size (grouped by unit). An empirical form often used to extrapolate is a power law,

$$\varepsilon(n) \approx a\,n^{-b} + c$$

where $c$ is an error floor. This form is a convenient empirical description rather than a theorem, and extrapolation beyond the observed range is uncertain. If the validation curve has flattened, more data of the same kind is unlikely to help, and the remedy is better features, different sensors, or a different model. If the curve is still rising, collecting or synthesizing data is worthwhile.

### Evaluating Under Imbalance

Resampling and augmentation can only be judged with metrics that remain meaningful when the positive class is rare. A short refresher on the relevant quantities:

- **Precision** $= \dfrac{TP}{TP+FP}$ and **recall** $= \dfrac{TP}{TP+FN}$, computed at a chosen decision threshold.
- **Precision-Recall AUC** (average precision) summarizes precision across thresholds. Its chance-level value equals the prevalence $\pi$, unlike ROC-AUC whose chance level is 0.5.
- **Matthews Correlation Coefficient (MCC)** uses all four confusion-matrix cells and stays informative under imbalance.
- **Recall at a false-alarm budget** (for example, recall when at most one false alarm per machine per week is allowed) maps directly onto operations.
- **Per-class recall and macro-averaged F1** expose failure on rare classes in multi-class problems.

Precision depends on the class prior $\pi$:

$$\text{Precision} = \frac{\text{TPR}\cdot \pi}{\text{TPR}\cdot \pi + \text{FPR}\cdot(1-\pi)}$$

so a model evaluated on a rebalanced (artificially enriched) test set will report much higher precision than it will achieve in the field. Evaluate on data with the **natural prevalence**, or convert results to the deployment prevalence using this relation.

**Key Points**

- Never evaluate on resampled or augmented data. Evaluate on real data with the original class distribution.
- Accuracy and ROC-AUC alone can look excellent for a useless detector when positives are rare.
- Use group-aware, time-aware cross-validation so that windows from one machine or one overlapping time range do not appear on both sides of a split.

### The Cardinal Rule: Resample Inside the Training Fold

Every step that learns from data (scalers, imputers, resamplers, augmenters, feature selectors, generative models) must be fitted on the training portion of each split only. If oversampling is applied before cross-validation, synthetic copies or interpolations of a minority sample can land in the training fold while the sample they were derived from lands in the validation fold. The validation set then contains near-duplicates of training data, and the reported performance is inflated.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 720 350" width="720" height="350" role="img" aria-labelledby="fold-title">
<title id="fold-title">Resampling Inside Each Cross-Validation Fold (svg_diagram)</title>
<rect x="0" y="0" width="720" height="350" fill="#ffffff" />
<text x="360" y="28" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="16" font-weight="bold" fill="#222222">Resampling Inside Each CV Fold (svg_diagram)</text>
<rect x="250" y="45" width="220" height="40" fill="#DDE8F5" stroke="#222222" />
<text x="360" y="70" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="13" fill="#222222">Full dataset (grouped by unit)</text>
<line x1="360" y1="85" x2="360" y2="108" stroke="#222222" stroke-width="1.5" marker-end="url(#arrow)" />
<rect x="250" y="110" width="220" height="40" fill="#DDE8F5" stroke="#222222" />
<text x="360" y="135" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="13" fill="#222222">Group-aware split (each fold)</text>
<line x1="300" y1="150" x2="190" y2="183" stroke="#222222" stroke-width="1.5" marker-end="url(#arrow)" />
<line x1="420" y1="150" x2="535" y2="183" stroke="#222222" stroke-width="1.5" marker-end="url(#arrow)" />
<rect x="40" y="185" width="300" height="40" fill="#CFE3F7" stroke="#2F5D8A" stroke-width="2" />
<text x="190" y="210" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="13" fill="#222222">Training portion</text>
<line x1="190" y1="225" x2="190" y2="243" stroke="#222222" stroke-width="1.5" marker-end="url(#arrow)" />
<rect x="40" y="245" width="300" height="75" fill="#CFE3F7" stroke="#2F5D8A" stroke-width="2" />
<text x="190" y="270" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#222222">Fit scaler and imputer, resample, augment,</text>
<text x="190" y="290" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#222222">fit model, tune class weights</text>
<text x="190" y="308" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#222222">and decision threshold (inner validation)</text>
<rect x="390" y="185" width="290" height="40" fill="#FBE3C8" stroke="#B8651B" stroke-width="2" />
<text x="535" y="210" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="13" fill="#222222">Validation / test portion</text>
<line x1="535" y1="225" x2="535" y2="243" stroke="#222222" stroke-width="1.5" marker-end="url(#arrow)" />
<rect x="390" y="245" width="290" height="75" fill="#FBE3C8" stroke="#B8651B" stroke-width="2" />
<text x="535" y="272" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#222222">Apply fitted transforms only</text>
<text x="535" y="292" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#222222">No resampling, no augmentation:</text>
<text x="535" y="310" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#222222">real data, natural class prevalence</text>
<line x1="340" y1="282" x2="388" y2="282" stroke="#222222" stroke-width="1.5" marker-end="url(#arrow)" />
</svg>

The imbalanced-learn library provides a pipeline class that applies samplers only while fitting and skips them at prediction time, which makes this pattern easy to follow:

```python
import numpy as np
from imblearn.over_sampling import SMOTE
from imblearn.pipeline import Pipeline as ImbPipeline
from imblearn.under_sampling import RandomUnderSampler
from sklearn.datasets import make_classification
from sklearn.ensemble import RandomForestClassifier
from sklearn.metrics import make_scorer, matthews_corrcoef
from sklearn.model_selection import StratifiedGroupKFold, cross_validate
from sklearn.pipeline import Pipeline
from sklearn.preprocessing import StandardScaler

# Illustrative data: ~1.5% positives, 40 "machines" of 200 windows each.
X, y = make_classification(n_samples=8000, n_features=20, n_informative=6,
                           weights=[0.985, 0.015], class_sep=1.0, flip_y=0.01,
                           random_state=0)
groups = np.repeat(np.arange(40), 200)

def rf(**kw):
    return RandomForestClassifier(n_estimators=200, random_state=0, n_jobs=-1, **kw)

candidates = {
    "baseline": Pipeline([("sc", StandardScaler()), ("clf", rf())]),
    "class_weight": Pipeline([("sc", StandardScaler()),
                              ("clf", rf(class_weight="balanced_subsample"))]),
    "smote": ImbPipeline([("sc", StandardScaler()),
                          ("smote", SMOTE(sampling_strategy=0.2, k_neighbors=3, random_state=0)),
                          ("clf", rf())]),
    "undersample": ImbPipeline([("sc", StandardScaler()),
                                ("rus", RandomUnderSampler(sampling_strategy=0.2, random_state=0)),
                                ("clf", rf())]),
}

cv = StratifiedGroupKFold(n_splits=5, shuffle=True, random_state=0)
scoring = {"pr_auc": "average_precision", "mcc": make_scorer(matthews_corrcoef)}

for name, model in candidates.items():
    res = cross_validate(model, X, y, groups=groups, cv=cv, scoring=scoring)
    print(f"{name:>13}: " + ", ".join(
        f"{k}={res[f'test_{k}'].mean():.3f}±{res[f'test_{k}'].std():.3f}" for k in scoring))
```

**Output**

The script prints one line per strategy with mean and standard deviation of PR-AUC and MCC across folds. Which strategy wins depends on the data, the model, and the random seed. It is common to find that class weights or threshold selection perform comparably to resampling, and that the spread across folds is large relative to the differences between strategies. Behavior may vary by library version. In imbalanced-learn, a float `sampling_strategy` for binary problems is the desired ratio of minority to majority samples after resampling.

### Data-Level Methods: Resampling

#### Random Resampling

- **Random oversampling** duplicates minority samples. It is simple, but duplicates make models memorize specific examples and overfit.
- **Random undersampling** discards majority samples. It is fast and effective when the majority class is highly redundant, but it throws away information and increases variance.
- **Hybrid** schemes undersample moderately and oversample moderately, to avoid the extremes of either.

#### SMOTE and Variants

The Synthetic Minority Over-sampling Technique (SMOTE) creates new minority samples by interpolating between a minority sample $x_i$ and one of its $k$ nearest minority-class neighbors $x_{nn}$:

$$x_{\text{new}} = x_i + \lambda\,(x_{nn} - x_i), \qquad \lambda \sim \mathcal{U}(0,1)$$

| Method | Idea | Notes |
| --- | --- | --- |
| SMOTE | Interpolate between minority neighbors | Assumes the line between two minority points lies in minority territory |
| Borderline-SMOTE | Oversample only minority samples near the class boundary | Focuses on hard cases, sensitive to noise |
| ADASYN | Generate more samples where minority density is low | Can amplify noisy outliers |
| SMOTE-NC | Handles mixed numeric and categorical features | Categorical values chosen by neighbor majority |
| SVM-SMOTE, KMeans-SMOTE | Use an SVM boundary or clustering to guide generation | Extra hyperparameters |

**Caveats specific to CPS data**

- SMOTE operates on feature vectors. Apply it to **engineered features** (RMS, kurtosis, spectral band energies) rather than raw waveforms. Interpolating two raw waveforms produces a superposition, not a plausible signal (peaks from two different phase alignments average into smeared shapes).
- Interpolation assumes the feature space is locally convex for the minority class. This fails when a class has several disjoint modes (different fault severities or operating regimes) and the nearest neighbor lies in a different mode.
- SMOTE ignores temporal structure. Consecutive windows are near-duplicates, so the "nearest minority neighbors" of a window are often its own adjacent windows, which yields synthetic samples that are almost identical to existing ones and adds little diversity.
- With label noise, SMOTE replicates the noise: a mislabeled minority sample spawns a cloud of mislabeled synthetic neighbors.
- SMOTE needs at least $k+1$ minority samples in each training fold. Set `k_neighbors` below the smallest per-fold minority count.

#### Cleaning and Undersampling Heuristics

- **Tomek links**: pairs of nearest-neighbor samples from opposite classes. Removing the majority member of each pair sharpens the boundary.
- **Edited Nearest Neighbours (ENN)**: removes samples whose label disagrees with most of their neighbors, which reduces overlap and noise.
- **NearMiss** and **cluster centroids**: select or synthesize informative majority representatives.
- **SMOTE + Tomek** and **SMOTE + ENN**: oversample, then clean the resulting overlap.

#### Hard-Negative Selection for CPS

Not all normal data is equally informative. Most normal windows come from steady-state operation and are trivially easy. False alarms in practice come from **transients** (start-up, shutdown, load changes, product changeovers, maintenance interventions). When undersampling the normal class, preserve these regimes deliberately (stratify undersampling by operating mode), instead of drawing normal windows uniformly at random.

For sequence models that consume long contexts, undersample whole **episodes or time blocks** instead of individual windows, so that temporal context stays intact.

### Algorithm-Level Methods

These leave the data unchanged and modify the learning objective, the decision rule, or the ensemble.

#### Class Weights and Cost-Sensitive Learning

Weighted cross-entropy multiplies each class's loss by a weight $w_c$:

$$\ell = -\sum_{c=1}^{K} w_c\, y_c \log \hat p_c$$

A common heuristic (used by scikit-learn's `"balanced"` option) is $w_c = \dfrac{N}{K\,N_c}$, which weights each class inversely to its frequency. Weights can instead be set from the operational cost matrix. For a binary problem with costs $c_{FN}$ and $c_{FP}$, the cost-minimizing decision on calibrated probabilities is to predict a fault when

$$\hat p(x) > t^{*} = \frac{c_{FP}}{c_{FP}+c_{FN}}$$

Class weights change the effective prior seen by the model, so predicted probabilities are no longer calibrated to the real prevalence. Recalibrate on untouched validation data.

#### Focal Loss

Focal loss down-weights well-classified (easy) examples so training focuses on hard ones. With $p_t$ the model's probability for the true class:

$$\text{FL}(p_t) = -\alpha_t\,(1-p_t)^{\gamma}\,\log(p_t)$$

Larger $\gamma$ suppresses easy examples more strongly. The $\alpha_t$ term provides class weighting. Focal loss was introduced for dense object detection, and its benefit on tabular or sensor-window problems is dataset-dependent, so validate it against plain class weights.

```python
import numpy as np
import torch
import torch.nn as nn
import torch.nn.functional as F

class BinaryFocalLoss(nn.Module):
    """Binary focal loss on logits. alpha weights the positive class, gamma focuses on hard examples."""
    def __init__(self, gamma: float = 2.0, alpha: float = 0.25):
        super().__init__()
        self.gamma, self.alpha = gamma, alpha

    def forward(self, logits: torch.Tensor, targets: torch.Tensor) -> torch.Tensor:
        targets = targets.float()
        bce = F.binary_cross_entropy_with_logits(logits, targets, reduction="none")
        p = torch.sigmoid(logits)
        p_t = p * targets + (1 - p) * (1 - targets)
        alpha_t = self.alpha * targets + (1 - self.alpha) * (1 - targets)
        return (alpha_t * (1 - p_t) ** self.gamma * bce).mean()
```

Tune `alpha` and `gamma` on validation data. The best `alpha` for a rare positive class is not necessarily the default.

#### Class-Balanced Loss and Logit Adjustment

For long-tailed multi-class problems (many failure modes), inverse frequency over-corrects when classes have few, redundant samples. The **effective number of samples** accounts for overlap between samples:

$$E_n = \frac{1-\beta^{\,n}}{1-\beta}, \qquad w_c \propto \frac{1}{E_{n_c}}$$

where $n_c$ is the number of samples of class $c$ and $\beta \in [0,1)$ is a hyperparameter (values close to 1 give weights approaching inverse frequency).

```python
import numpy as np

def class_balanced_weights(counts, beta=0.999):
    counts = np.asarray(counts, dtype=float)
    effective = (1.0 - beta ** counts) / (1.0 - beta)
    w = 1.0 / effective
    return w / w.sum() * len(counts)          # normalized so weights average to 1
```

**Logit adjustment** shifts the logits by the log class priors $\pi_c$, either at training time (logit-adjusted loss) or at inference time (post-hoc):

$$\ell_{\text{LA}}(y, f(x)) = -\log \frac{e^{\,f_y(x) + \tau \log \pi_y}}{\sum_{c} e^{\,f_c(x) + \tau \log \pi_c}}$$

With $\tau = 1$ this targets balanced error (average per-class recall). It leaves the data untouched and is easy to add to a softmax classifier.

#### Threshold Moving

For any scoring model, the decision threshold can be moved away from 0.5 to match costs or a false-alarm budget. This is often competitive with resampling, because it addresses the same prior mismatch without modifying training. Choose the threshold on validation data only:

```python
import numpy as np

def cost_optimal_threshold(y_true, scores, c_fn, c_fp, n_candidates=501):
    y_true, scores = np.asarray(y_true), np.asarray(scores)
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

#### Balanced Ensembles

- **Balanced Random Forest**: each tree is grown on a bootstrap sample that is balanced by undersampling the majority class.
- **EasyEnsemble**: trains several learners (often boosted trees) on different balanced subsets of the majority class and aggregates them, which recovers information that a single undersampling discards.
- **RUSBoost, SMOTEBoost**: combine boosting with undersampling or SMOTE in each round.

### Correcting Probabilities After Rebalancing

Training on rebalanced data shifts the model's implied class prior. If the class-conditional distributions $P(x\mid y)$ are unchanged (true for random undersampling and class weighting, approximately true for SMOTE), the posterior can be corrected with the prior-shift relation:

$$\frac{p}{1-p} = \frac{\hat p_s}{1-\hat p_s}\cdot\frac{\pi/(1-\pi)}{\pi_s/(1-\pi_s)}$$

where $\hat p_s$ is the probability from the model trained on the rebalanced data, $\pi_s$ is the minority prevalence in the rebalanced training set, and $\pi$ is the true deployment prevalence.

For undersampling that keeps a fraction $\beta$ of the negative samples and all positives, this reduces to

$$p = \frac{\beta\,\hat p_s}{\beta\,\hat p_s - \hat p_s + 1}$$

```python
def correct_undersampling_prob(p_s, beta):
    """Map a probability from a model trained with negatives kept at rate beta to the original prior."""
    return beta * p_s / (beta * p_s - p_s + 1.0)
```

**Example**

A dataset has 100,000 windows with 200 faults, so $\pi = 0.002$ and $\text{IR} = 99{,}800/200 = 499$. Negatives are undersampled to a 4:1 ratio, keeping 800 negatives, so $\beta = 800/99{,}800 \approx 0.0080$. A model trained on the rebalanced data outputs $\hat p_s = 0.5$ for some window. The corrected probability is

$$p = \frac{0.0080 \times 0.5}{0.0080 \times 0.5 - 0.5 + 1} \approx 0.0080$$

so that window is roughly an 0.8% fault risk in the real population, not 50%. A raw output of 0.5 from a rebalanced model should never be read as a 50% failure probability.

For SMOTE and other methods that change $P(x\mid y)$, the correction is only approximate. The more robust approach is to fit a calibrator (Platt scaling or isotonic regression) on a held-out set that retains the natural class distribution.

### Strategies for Data Scarcity

#### Choosing Among Approaches

```mermaid
flowchart TD
    A["Profile data: imbalance ratio, positives per unit, label quality, number of units"] --> B{"Any labeled faults at all?"}
    B -- "No" --> C["Anomaly detection on normal data, synthetic fault injection for sanity checks only"]
    B -- "Yes, very few" --> D["Physics-based simulation or fault injection, transfer learning, few-shot, active learning"]
    B -- "Yes, tens to hundreds" --> E{"Does imbalance dominate the problem?"}
    E -- "Yes" --> F["Class weights or cost-sensitive loss first, then threshold moving, then resampling if needed"]
    E -- "No, data volume is the limit" --> G["Label-preserving augmentation, semi-supervised or self-supervised pretraining"]
    D --> H["Combine with class weights and augmentation"]
    F --> I["Validate with group-aware CV, resampling inside training folds only"]
    G --> I
    H --> I
    C --> J["Evaluate on real labeled events as they arrive"]
    I --> K["Report PR-AUC, recall at false-alarm budget, calibration, per-unit results"]
```

#### Modeling Choices for Small Data

- **Prefer simpler, regularized models** when positive events number in the tens: logistic regression, shallow trees, regularized gradient boosting, or small physics-informed models. Deep models trained from scratch on a few hundred windows tend to overfit.
- **Engineer physics-informed features** that compress the signal into low-dimensional quantities with known meaning (envelope spectrum energy at bearing defect frequencies, order-tracked harmonics, motor-current signature components, thermal residuals). Fewer, more informative features reduce the amount of data needed.
- **Hybrid (gray-box) models** combine a first-principles model with a learned residual. The physics model captures the bulk of the behavior and the learned part only needs to explain the discrepancy, which is a smaller learning problem.
- **Regularize**: weight decay, dropout, early stopping, limited tree depth, and monotonic constraints when the direction of an effect is physically known.
- **Bayesian and probabilistic approaches** make the model's uncertainty explicit when data is scarce, so that high uncertainty can be routed to a human or a safe fallback.

#### Transfer Learning and Domain Adaptation

Transfer learning reuses knowledge from a related source (another machine, a simulator, a public dataset) for a target with little data.

- **Pretrain then fine-tune**: train on abundant source data, then fine-tune on scarce target data. Freeze early layers and fine-tune the head first, since early layers usually capture generic signal features.
- **Domain adaptation**: reduce the mismatch between source and target distributions, for example with domain-adversarial training, feature alignment (such as correlation or MMD alignment), or normalization statistics re-estimated per target unit.
- **Few-shot learning and meta-learning**: methods such as prototypical networks or model-agnostic meta-learning learn from many small tasks (units, fault types) so that a new unit or fault type can be handled from a few labeled samples.
- **Per-unit normalization**: standardizing each machine's signals with its own healthy-baseline statistics removes much of the unit-to-unit offset, which often improves cross-unit transfer cheaply.

Transfer can hurt (negative transfer) when source and target differ fundamentally. Always compare against a model trained on the target data alone, with group-aware validation on target units.

#### Semi-Supervised and Self-Supervised Learning

Raw sensor data is abundant even when labels are not.

- **Self-supervised pretraining** learns representations from unlabeled streams using pretext tasks: masked-segment reconstruction, contrastive learning between augmented views of the same window, or next-step prediction. The pretrained encoder is then fine-tuned with the few labels available.
- **Self-training (pseudo-labeling)**: train on labeled data, predict on unlabeled data, add high-confidence predictions as labels, and repeat. The risk is **confirmation bias**: early errors get reinforced. Use conservative confidence thresholds and validate only on real held-out labels.
- **Consistency regularization**: penalize prediction changes between augmented versions of the same unlabeled window.
- **Positive-Unlabeled (PU) learning**: applies when only some faults are labeled and the "unlabeled" pool contains hidden faults as well as normal data. Treating all unlabeled data as negative biases the classifier, and PU methods correct for this.

#### Active Learning and Weak Supervision

- **Active learning** selects which unlabeled samples a human should label next, to maximize information per label. Common criteria are predictive uncertainty (smallest margin, highest entropy), disagreement among an ensemble (query-by-committee), and diversity. In CPS, a labeling "query" costs technician or engineer time, so the budget is explicit.
- **Weak supervision** combines noisy, programmatic labeling sources (rule thresholds, maintenance work orders, alarm logs, simulation outputs) into probabilistic labels. Quality depends on timestamp alignment between work orders and sensor data, and on the fraction of events that were never logged.
- **Label-error detection** (for example, flagging samples whose given label is inconsistent with out-of-fold predictions) is valuable when the minority class is small, because each wrong label has outsized influence.

#### Anomaly Detection as a Response to Scarcity

If faults are too rare or too varied to learn directly, model the **normal** behavior and flag deviations: reconstruction-based autoencoders, one-class SVMs, isolation forests, density estimators, or residuals of a forecasting model. This needs no fault labels for training, but a small number of labeled faults is still needed to choose thresholds and estimate real performance. Unsupervised detectors also cannot distinguish a harmful anomaly from a benign novel operating condition on their own.

#### Collecting More and Better Data

- **Seeded-fault experiments** on test rigs introduce known defects under controlled conditions.
- **Accelerated life testing** compresses degradation time with elevated stress, though the failure mechanism may differ from normal service.
- **Design of experiments** covers the operating envelope systematically instead of waiting for rare conditions to occur.
- **Federated learning** trains a shared model across sites without moving raw data, useful when plants cannot share data. Heterogeneous sites introduce their own distribution-shift problems.
- **Data sharing and public benchmarks** supplement local data, subject to domain-shift checks.

### Data Augmentation for Sensor Time Series

Data augmentation creates new training samples from existing ones, with the goal of teaching the model invariances it should have and widening coverage of plausible variation.

#### What Makes an Augmentation Valid

A valid augmentation satisfies two requirements:

1. **Label preservation**: the transformed sample must still belong to the same class (or have an appropriately transformed label).
2. **Physical plausibility**: the result should be a signal the real system and sensors could produce.

These depend on the application. Scaling a vibration signal's amplitude is harmless if the classifier is meant to be insensitive to sensor gain, but harmful if amplitude encodes fault severity. Time-warping a signal shifts its frequency content, which is harmless for a pattern the model should detect at any speed, but destroys the relationship between shaft speed and fault frequency that rotating-machinery diagnostics rely on.

#### Catalog of Transformations

| Transformation | Simulates | Safe when | Risk |
| --- | --- | --- | --- |
| Jittering (additive Gaussian noise) | Sensor and electronic noise | Noise level is matched to the real noise floor | Masks low-amplitude incipient faults if the noise is too large |
| Scaling (random gain per channel) | Sensor sensitivity or calibration differences | Model should be gain-invariant | Corrupts amplitude-based severity cues |
| Magnitude warping (smooth, slowly varying gain) | Gain drift, load variation | Amplitude is not the discriminating feature | Same as scaling |
| Time warping (smooth speed variation) | Speed or process-rate variation | Class does not depend on absolute frequency | Shifts fault frequencies tied to shaft speed, breaks order relationships |
| Window slicing and resampling to fixed length | Partial observation of a pattern | Pattern is scale-tolerant | Stretches the spectrum, changes effective sampling rate |
| Time shift (translation) | Arbitrary start phase | Stationary or periodic signals | Wrap-around artifacts, breaks transient alignment with trigger events |
| Segment permutation | Reordering of sub-segments | Order within the window is irrelevant | Destroys temporal dynamics and causality |
| Channel dropout or sensor masking | Sensor failure, missing data | Deployment can see missing channels | Makes the task impossible if the dropped channel carries the only signal |
| Rotation, axis permutation (multi-axis sensors) | Sensor mounting orientation | Axes are interchangeable | Invalid if axes have distinct physical roles (for example, gravity direction) |
| Mixup (convex combination of samples and labels) | Regularization, smoother decision boundaries | Used as regularizer with soft labels | Mixed signals are not physical measurements |
| Frequency-domain masking, band perturbation | Narrow-band interference or sensor response differences | Class information is not confined to the masked band | Can delete the fault band |
| DTW-based averaging, guided warping | Realistic within-class variability | Class has consistent shape | Computationally expensive, needs sufficient samples |

**Key Points**

- Apply **the same time transformation to all coupled channels** in a multi-sensor window, so that cross-channel phase and timing relationships (for example, between current and vibration, or between inlet and outlet pressure) are preserved. Independent noise per channel is appropriate (sensor noise is independent), but independent time warps are not.
- Always apply augmentation **after** the split and only to training data.
- Treat augmentation strength as a hyperparameter tuned on validation data, and verify with an ablation that each transformation helps.

#### Implementation Sketch

```python
import numpy as np
from scipy.interpolate import CubicSpline

def _rng(rng):
    return rng if rng is not None else np.random.default_rng()

def jitter(x, sigma=0.05, rng=None):
    """Add independent Gaussian noise per channel, scaled to each channel's standard deviation. x: (T, C)."""
    rng = _rng(rng)
    return x + rng.normal(0.0, 1.0, size=x.shape) * (sigma * x.std(axis=0, keepdims=True))

def scaling(x, sigma=0.1, rng=None):
    """Random per-channel gain around 1."""
    rng = _rng(rng)
    return x * rng.normal(1.0, sigma, size=(1, x.shape[1]))

def _smooth_curve(T, n_knots, sigma, rng):
    knot_x = np.linspace(0, T - 1, n_knots + 2)
    knot_y = rng.normal(1.0, sigma, size=n_knots + 2)
    return CubicSpline(knot_x, knot_y)(np.arange(T))

def magnitude_warp(x, sigma=0.2, n_knots=4, shared=True, rng=None):
    """Smooth time-varying gain. shared=True applies one curve to all channels (preserves cross-channel ratios)."""
    rng = _rng(rng)
    T, C = x.shape
    curves = np.column_stack([_smooth_curve(T, n_knots, sigma, rng)
                              for _ in range(1 if shared else C)])
    return x * curves

def time_warp(x, sigma=0.2, n_knots=4, rng=None):
    """Smooth speed variation. One warp is shared by all channels, so cross-channel timing is preserved."""
    rng = _rng(rng)
    T, C = x.shape
    speed = np.clip(_smooth_curve(T, n_knots, sigma, rng), 0.1, None)
    warped_t = np.cumsum(speed)
    warped_t = (warped_t - warped_t[0]) / (warped_t[-1] - warped_t[0]) * (T - 1)
    t = np.arange(T)
    return np.column_stack([np.interp(t, warped_t, x[:, c]) for c in range(C)])

def window_slice(x, ratio=0.9, rng=None):
    """Crop a random contiguous portion and resample it back to length T (alters frequency content)."""
    rng = _rng(rng)
    T, C = x.shape
    L = max(2, int(T * ratio))
    start = rng.integers(0, T - L + 1)
    seg = x[start:start + L]
    src = np.linspace(0, L - 1, T)
    return np.column_stack([np.interp(src, np.arange(L), seg[:, c]) for c in range(C)])

def channel_dropout(x, p=0.1, rng=None):
    """Zero out random channels (assumes standardized data, where 0 is the channel mean)."""
    rng = _rng(rng)
    out = x.copy()
    mask = rng.random(x.shape[1]) < p
    out[:, mask] = 0.0
    return out

def mixup(x1, y1, x2, y2, alpha=0.2, rng=None):
    """Convex combination of two samples and their (one-hot or soft) labels."""
    rng = _rng(rng)
    lam = rng.beta(alpha, alpha)
    return lam * x1 + (1 - lam) * x2, lam * y1 + (1 - lam) * y2
```

#### On-the-Fly Augmentation with Balanced Sampling

Augmenting inside the data loader generates fresh variants every epoch, avoids storing augmented copies, and ensures the validation loader never sees an augmenter.

```python
import numpy as np
import torch
from torch.utils.data import DataLoader, Dataset, WeightedRandomSampler

class WindowDataset(Dataset):
    def __init__(self, X, y, augment=None):
        self.X = np.asarray(X, dtype=np.float32)       # (N, T, C)
        self.y = torch.as_tensor(y, dtype=torch.float32)
        self.augment = augment

    def __len__(self):
        return len(self.y)

    def __getitem__(self, i):
        x = self.X[i]
        if self.augment is not None:
            x = self.augment(x)
        return torch.from_numpy(np.ascontiguousarray(x, dtype=np.float32)), self.y[i]

def make_augment(p=0.5):
    rng = np.random.default_rng()     # unseeded: avoids identical streams across DataLoader workers
    ops = [jitter, scaling, magnitude_warp, time_warp]
    def augment(x):
        for op in ops:
            if rng.random() < p:
                x = op(x)
        return x
    return augment

# X_train, y_train are the training portion only (already split by unit and/or time).
class_counts = np.bincount(y_train.astype(int))
sample_weights = (1.0 / class_counts)[y_train.astype(int)]
sampler = WeightedRandomSampler(torch.as_tensor(sample_weights, dtype=torch.double),
                                num_samples=len(y_train), replacement=True)

train_loader = DataLoader(WindowDataset(X_train, y_train, augment=make_augment()),
                          batch_size=64, sampler=sampler)
val_loader = DataLoader(WindowDataset(X_val, y_val, augment=None), batch_size=256)
```

The balanced sampler draws minority samples more often per epoch, and the augmenter makes each repetition different, which mitigates the memorization that plain random oversampling causes. Unseeded generators trade exact reproducibility for independence across worker processes. For reproducible runs, derive per-worker seeds explicitly.

### Physics-Based and Simulation-Based Synthetic Data

When real faults are scarce, domain knowledge can generate fault data.

#### Fault Injection into Real Healthy Signals

A defect on a rolling-element bearing produces periodic impulses at a characteristic frequency, each exciting a structural resonance that decays. The fault frequency is a multiple (an "order") of shaft speed that depends on bearing geometry. This can be superimposed on healthy recordings:

```python
import numpy as np

def inject_bearing_fault(x, fs, shaft_hz, fault_order=3.58, amp=1.0,
                         decay=800.0, resonance_hz=3000.0, slip=0.01, rng=None):
    """Add a periodic impulse train, filtered by a damped resonance, to a 1-D healthy signal.

    fault_order is illustrative: the true order depends on the bearing geometry.
    Requires fs > 2 * resonance_hz. 'amp' acts as a severity parameter.
    """
    rng = np.random.default_rng() if rng is None else rng
    T = len(x)
    period = 1.0 / (fault_order * shaft_hz)
    impulses = np.zeros(T)
    pos = rng.random() * period
    while pos < (T - 1) / fs:
        impulses[int(pos * fs)] += amp
        pos += period * (1.0 + rng.normal(0.0, slip))      # random slip of the rolling elements
    tau = np.arange(int(0.01 * fs)) / fs
    impulse_response = np.exp(-decay * tau) * np.sin(2 * np.pi * resonance_hz * tau)
    return x + np.convolve(impulses, impulse_response, mode="full")[:T]
```

Using real healthy signals as the carrier preserves realistic noise, speed fluctuations, and background vibration. The fault parameters (order, resonance, decay, amplitude) should be randomized within physically justified ranges and the label can carry a severity attribute.

#### Simulators and Digital Twins

High-fidelity simulation (finite-element, multi-body dynamics, circuit, or process simulators) can generate fault scenarios that would be unsafe or impractical to produce physically.

- **Domain randomization** varies simulator parameters (masses, friction, stiffness, delays, sensor bias, noise) over wide ranges so that reality falls inside the training distribution rather than being a single, possibly wrong, point.
- **Sim-to-real adaptation**: combine simulated data with a small amount of real data, using fine-tuning, domain adaptation, or residual models that learn the simulator's error.
- **Verify fidelity** by comparing simulated and real signals in the domains that matter for the task (power spectral density, envelope spectrum, amplitude distributions, event timing) before using the simulated data for training.

A model trained and tested only on simulation says little about performance on hardware, so the final test set must be real.

#### Synthetic Anomalies for Detector Development

Injecting artificial anomalies (spikes, level shifts, gradual drifts, variance changes, stuck-at values, dropouts, frequency changes) into normal data is useful for debugging detectors and checking sensitivity. It is **not** a substitute for real anomalies when estimating field performance: synthetic anomalies are usually easier to detect than real, subtle degradation, and detectors can overfit to the injection style.

### Generative Models for Synthetic Data

Generative models learn the distribution of the real data and sample new examples.

| Model family | Idea | CPS considerations |
| --- | --- | --- |
| Variational autoencoders (VAE) | Learn a latent space, decode samples | Stable training, smoother and sometimes blurry outputs |
| Generative adversarial networks (GAN), including time-series variants such as TimeGAN and recurrent conditional GANs | Generator and discriminator compete | Mode collapse risk, training instability, needs substantial data |
| Diffusion models | Learn to denoise from noise to data | Strong sample quality in many domains, more compute at generation time |
| Conditional generators | Generate samples for a specified class or severity | Needed to target the minority class specifically |

**Limits to keep in mind**

- A generative model must be trained on real data, and the scarce minority class is exactly where data is lacking. A generator trained on a few dozen fault samples mostly memorizes or distorts them.
- Reported benefits of synthetic time series for classification are dataset-dependent, so each use needs its own validation. The expected gain is largest when the real data already covers the major modes and the generator interpolates among them.
- Generators can reproduce training samples nearly verbatim, which matters for confidentiality of proprietary operating data.
- Nothing forces generated signals to obey physical laws (conservation, bounded rates of change, cross-channel relationships). Check constraints explicitly.
- The generator must be trained on the **training fold only**. Training it on all data before splitting leaks validation information into the training set.

### Evaluating Augmentation and Synthetic Data

#### Utility: Does It Help on Real Data?

The decisive test is performance on **real, held-out, naturally distributed data**.

- **Ablation**: compare the baseline against the baseline plus each augmentation, using identical group-aware splits and the same seeds, then report the paired differences with uncertainty (for example, across folds or units).
- **Learning-curve comparison**: plot performance against the amount of real training data, with and without augmentation. Augmentation typically helps most in the small-data regime, and the benefit shrinks as real data grows.
- **Train on Synthetic, Test on Real (TSTR)**: train only on synthetic data and test on real data. Compare with **Train on Real, Test on Real (TRTS-style baseline)**. A large gap indicates that the synthetic data misses properties that matter.

```python
def tstr_gap(model_factory, X_syn, y_syn, X_real_train, y_real_train, X_real_test, y_real_test, metric):
    """Compare synthetic-only training with real-only training, both evaluated on real test data."""
    m_syn = model_factory().fit(X_syn, y_syn)
    m_real = model_factory().fit(X_real_train, y_real_train)
    s_syn = metric(y_real_test, m_syn.predict_proba(X_real_test)[:, 1])
    s_real = metric(y_real_test, m_real.predict_proba(X_real_test)[:, 1])
    return {"tstr": s_syn, "real_only": s_real, "gap": s_real - s_syn}
```

#### Fidelity, Diversity, and Plausibility

| Check | Method |
| --- | --- |
| Distributional fidelity | Compare marginal distributions, autocorrelation functions, and power spectral densities of real and synthetic samples |
| Discriminative score | Train a classifier to separate real from synthetic. Accuracy near 50% means they are hard to distinguish |
| Diversity | Check that samples are not near-duplicates of each other or of training samples (nearest-neighbor distances) |
| Physical constraints | Test bounds, rate limits, conservation relations, cross-channel relationships, and known invariants |
| Label consistency | Verify that a model trained on real data classifies synthetic samples into the intended class |
| Memorization | Measure the distance from each synthetic sample to its nearest real training sample |

High fidelity does not by itself prove usefulness, and good TSTR does not prove physical validity. Use the checks together.

### Putting It Together: A Recommended Workflow

1. **Characterize the data**: imbalance ratio, number of independent events and units, label quality, windowing overlap, operating-regime coverage.
2. **Fix the evaluation first**: group-aware and time-aware splits, natural-prevalence test data, and metrics that suit imbalance (PR-AUC, MCC, recall at a false-alarm budget, per-unit results).
3. **Establish baselines**: a majority-class model, the existing rule-based alarm, and a simple model with no rebalancing.
4. **Apply the cheapest interventions first**: class weights or cost-sensitive loss, then threshold selection on validation data.
5. **Add data-level methods if needed**: undersampling with regime stratification, or SMOTE on engineered features, always inside the training fold.
6. **Add augmentation**: choose label-preserving, physically plausible transformations, tune their strength, and ablate each.
7. **Address scarcity structurally**: transfer learning, self-supervised pretraining, active learning, physics-informed features, and simulation, with real-data validation.
8. **Recalibrate**: fit a calibrator on untouched validation data and select the operating threshold from costs or a false-alarm budget.
9. **Test robustness**: evaluate on unseen units and later time periods, under noise, drift, and missing sensors.
10. **Monitor after deployment**: track prevalence, score distributions, and alarm rates, and plan for label collection from confirmed events to refresh the model.

### Common Pitfalls

| Pitfall | Symptom | Remedy |
| --- | --- | --- |
| Oversampling or augmenting before the split | Inflated validation scores that collapse in the field | Use pipelines. Resample and augment only within training folds |
| Evaluating on a rebalanced test set | Precision and calibration look unrealistically good | Evaluate on natural-prevalence data |
| Treating rebalanced-model probabilities as true risk | A "50% fault probability" for windows that are rarely faulty | Prior-shift correction, followed by recalibration on real validation data |
| SMOTE on raw waveforms | Unphysical blended signals | Apply on engineered features, or use physics-based generation |
| Row-level random splits with overlapping windows | Near-duplicate windows on both sides of the split | Group and time-aware splits with a gap |
| Counting windows instead of events | Overconfidence about data sufficiency | Count independent events and units |
| Amplitude or frequency augmentation on severity- or order-dependent tasks | Accuracy drops or the model learns wrong cues | Choose invariances from physics, then ablate |
| Independent time warps on coupled channels | Cross-channel timing destroyed | One shared warp across channels |
| Simulation-only validation | Strong sim results, poor hardware results | Hold out real data for the final test |
| Generative model trained on all data | Leakage, memorized samples | Train generators on training folds only, and test for memorization |
| Pseudo-labeling without safeguards | Confirmation bias, drifting decision boundary | Conservative thresholds, real held-out labels for validation |
| Ignoring label noise in the minority class | Rebalancing amplifies mislabeled samples | Label-error detection, cleaning methods, robust losses |
| Unit-level imbalance ignored | Folds with no positives, undefined metrics | Stratified group splits, report per-unit results |

**Conclusion**

Imbalance and scarcity are the normal condition of CPS data, not an exception. The most reliable approach is to fix evaluation first (natural prevalence, group-aware and time-aware splits, imbalance-appropriate metrics), then apply interventions in order of cost and risk: cost-sensitive objectives and threshold selection, then resampling, then augmentation, then transfer, semi-supervised, and simulation-based methods. Every learned transformation must stay inside the training fold, every augmentation must be justified by physics and verified by ablation on real data, and every rebalanced model must be recalibrated before its probabilities or thresholds are used operationally.

**Related Topics**

- Anomaly detection and novelty detection for rarely labeled faults
- Positive-unlabeled learning and weak supervision for maintenance logs
- Self-supervised and contrastive representation learning for sensor time series
- Transfer learning and domain adaptation across machines and plants
- Few-shot and meta-learning for new fault types
- Active learning with human-in-the-loop labeling budgets
- Physics-informed machine learning and gray-box modeling
- Digital twins, simulation-based data generation, and sim-to-real transfer
- Generative models for time series: GANs, VAEs, and diffusion models
- Probability calibration and cost-sensitive decision making
- Concept drift detection and continual learning for evolving processes
- Federated learning for multi-site industrial data
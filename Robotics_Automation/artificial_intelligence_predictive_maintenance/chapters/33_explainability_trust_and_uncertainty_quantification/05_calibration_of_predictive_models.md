## Calibration of Predictive Models

### Overview

Calibration refers to the degree to which a model's predicted probabilities or confidence scores match the true empirical frequency of outcomes. A well-calibrated fault classifier that outputs "80% probability of bearing failure within 48 hours" should, across many such predictions, be correct approximately 80% of the time. Calibration is distinct from discriminative performance (accuracy, AUC, F1): a model can perfectly rank-order which assets are more likely to fail while still being badly miscalibrated in its absolute probability outputs — for example, systematically outputting 95% confidence when the true rate is 60%. In predictive maintenance, calibration is what allows raw model scores to be used directly as inputs to cost-based decision rules (e.g., "schedule maintenance only when failure probability exceeds 70%").

### Key Points

- Modern deep neural networks are frequently overconfident; Guo et al. (2017) demonstrated that increased network depth and width, while improving accuracy, often worsen calibration.
- Calibration error is measured empirically, by binning predictions and comparing predicted confidence to observed accuracy within each bin.
- Calibration can be assessed and corrected as a post-hoc step, without altering the underlying model's architecture or retraining it from scratch — this makes calibration one of the lowest-cost interventions available for improving trustworthiness of an already-deployed model.
- [Inference] Practically, calibration issues are often first noticed in production not through statistical audits but through maintenance teams observing that "the model's high-confidence alerts turn out wrong too often," making calibration monitoring a valuable early-warning signal for model drift.
- Calibration must be evaluated on data the calibration procedure itself was not fit to, using a held-out calibration or validation set, distinct from both training and final test data.

### Reliability Diagrams

The standard visual diagnostic for calibration bins predictions by confidence level and plots the observed accuracy (or empirical event frequency) within each bin against the average predicted confidence in that bin. A perfectly calibrated model produces points lying exactly on the diagonal $y = x$.

```mermaid
flowchart TD
    A[Collect predictions and true outcomes on held-out set] --> B[Sort predictions into confidence bins, e.g. 0-10%, 10-20%, ...]
    B --> C[Compute average predicted confidence per bin]
    B --> D[Compute observed accuracy/frequency per bin]
    C --> E[Plot confidence vs accuracy]
    D --> E
    E --> F{Points lie on diagonal?}
    F -->|Yes| G[Model is well-calibrated]
    F -->|Below diagonal| H[Overconfident: predicted confidence exceeds actual accuracy]
    F -->|Above diagonal| I[Underconfident: predicted confidence understates actual accuracy]
```

### Illustration: Reliability Diagram (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 400 400">
<text x="200" y="20" text-anchor="middle" font-size="14" font-weight="bold" font-family="sans-serif">Reliability Diagram (svg_diagram)</text>
<line x1="50" y1="350" x2="370" y2="350" stroke="#333" stroke-width="1" />
<line x1="50" y1="350" x2="50" y2="30" stroke="#333" stroke-width="1" />
<text x="210" y="380" text-anchor="middle" font-size="12" font-family="sans-serif">predicted confidence</text>
<text x="20" y="190" text-anchor="middle" font-size="12" font-family="sans-serif" transform="rotate(-90 20 190)">observed accuracy</text>
<line x1="50" y1="350" x2="370" y2="30" stroke="#94a3b8" stroke-width="1.5" stroke-dasharray="5,4" />
<text x="330" y="50" font-size="10" font-family="sans-serif" fill="#64748b">perfect calibration</text>

<polyline points="82,340 114,300 146,275 178,255 210,245 242,250 274,240 306,225 338,200" fill="none" stroke="`#dc2626`" stroke-width="2.5" />

<circle cx="82" cy="340" r="4" fill="`#dc2626`" />

<circle cx="146" cy="275" r="4" fill="`#dc2626`" />

<circle cx="210" cy="245" r="4" fill="`#dc2626`" />

<circle cx="274" cy="240" r="4" fill="`#dc2626`" />

<circle cx="338" cy="200" r="4" fill="`#dc2626`" />

<text x="338" y="190" text-anchor="end" font-size="10" font-family="sans-serif" fill="`#dc2626`">model (overconfident)</text>

</svg>

### Quantitative Calibration Metrics

**Expected Calibration Error (ECE)**

Partitions predictions into $B$ equal-width confidence bins and computes the weighted average absolute gap between confidence and accuracy:

$$ECE = \sum_{b=1}^{B} \frac{|B_b|}{n} \left| \text{acc}(B_b) - \text{conf}(B_b) \right|$$

where $n$ is the total number of predictions, $|B_b|$ is the number of samples in bin $b$, $\text{acc}(B_b)$ is the observed accuracy in that bin, and $\text{conf}(B_b)$ is the mean predicted confidence in that bin.

**Maximum Calibration Error (MCE)**

Reports the worst-case bin gap rather than the weighted average, relevant when the cost of miscalibration in the highest-confidence bins (where maintenance decisions are most often automated) is disproportionately high:

$$MCE = \max_{b \in \{1,\dots,B\}} \left| \text{acc}(B_b) - \text{conf}(B_b) \right|$$

**Brier Score**

A proper scoring rule combining calibration and discrimination into a single value, computed as mean squared error between predicted probability and binary outcome:

$$Brier = \frac{1}{n}\sum_{i=1}^{n} (\hat{p}_i - y_i)^2$$

```python
import numpy as np

def expected_calibration_error(confidences, predictions, labels, n_bins=10):
    bin_boundaries = np.linspace(0, 1, n_bins + 1)
    ece = 0.0
    n = len(labels)
    for i in range(n_bins):
        lo, hi = bin_boundaries[i], bin_boundaries[i + 1]
        in_bin = (confidences > lo) & (confidences <= hi)
        bin_size = in_bin.sum()
        if bin_size == 0:
            continue
        acc_in_bin = (predictions[in_bin] == labels[in_bin]).mean()
        conf_in_bin = confidences[in_bin].mean()
        ece += (bin_size / n) * abs(acc_in_bin - conf_in_bin)
    return ece
```

### Calibration Correction Methods

**1. Temperature Scaling**

The simplest and most widely used post-hoc calibration method for neural network classifiers (Guo et al., 2017). A single scalar temperature $T$ is learned on a held-out validation set and applied to the logits $z$ before the softmax:

$$\hat{p}_i = \text{softmax}(z_i / T)$$

$T > 1$ softens (reduces confidence of) an overconfident model; $T < 1$ sharpens it. Critically, temperature scaling does not change the model's argmax predictions or ranking (and therefore does not affect accuracy or AUC) — it only rescales confidence magnitudes.

```python
import torch
import torch.nn as nn
import torch.optim as optim

class TemperatureScaler(nn.Module):
    def __init__(self):
        super().__init__()
        self.temperature = nn.Parameter(torch.ones(1) * 1.5)

    def forward(self, logits):
        return logits / self.temperature

def fit_temperature(logits_val, labels_val, model_scaler, max_iter=50):
    optimizer = optim.LBFGS([model_scaler.temperature], lr=0.01, max_iter=max_iter)
    nll_criterion = nn.CrossEntropyLoss()

    def closure():
        optimizer.zero_grad()
        loss = nll_criterion(model_scaler(logits_val), labels_val)
        loss.backward()
        return loss

    optimizer.step(closure)
    return model_scaler.temperature.item()
```

**2. Platt Scaling**

Fits a logistic regression on top of the model's raw output score $f(x)$ to produce calibrated probabilities:

$$\hat{p}(x) = \frac{1}{1 + \exp(A \cdot f(x) + B)}$$

where $A$ and $B$ are fit via maximum likelihood on a held-out calibration set. Originally developed for SVM outputs, it generalizes to any binary classifier producing an uncalibrated score.

**3. Isotonic Regression**

A non-parametric method that fits a monotonically increasing step function mapping raw scores to calibrated probabilities, without assuming a sigmoid or any fixed functional form:

```python
from sklearn.isotonic import IsotonicRegression

iso_reg = IsotonicRegression(out_of_bounds="clip")
iso_reg.fit(raw_scores_calibration, true_labels_calibration)
calibrated_probs = iso_reg.predict(raw_scores_test)
```

[Inference] Isotonic regression is more flexible than Platt scaling and can correct non-sigmoidal miscalibration patterns, but it is more prone to overfitting on small calibration sets since it has many more effective degrees of freedom.

**4. Conformal Calibration**

Provides a formal, distribution-free coverage guarantee (rather than pointwise probability correction), as covered under uncertainty quantification methods; often applied downstream of, or as an alternative to, the above probability-recalibration techniques when a hard guarantee is required rather than an improved-but-unguaranteed probability estimate.

### Method Comparison

| Method | Functional Form | Preserves Ranking/AUC | Data Efficiency | Risk of Overfitting |
| --- | --- | --- | --- | --- |
| Temperature Scaling | Single scalar $T$ | Yes | High (1 parameter) | Very low |
| Platt Scaling | Sigmoid (2 params) | Yes (monotonic) | High | Low |
| Isotonic Regression | Arbitrary monotonic step function | Yes (monotonic) | Moderate | Moderate-high on small sets |
| Conformal Calibration | Distribution-free interval | N/A (interval, not point prob.) | Moderate | Low (theoretical guarantee) |

### Calibration in Practice: Predictive Maintenance Pipeline

```mermaid
flowchart TD
    A[Train fault classifier / RUL model] --> B[Hold out calibration set, separate from test set]
    B --> C[Generate raw predictions on calibration set]
    C --> D[Fit calibration method: temperature scaling, Platt, or isotonic]
    D --> E[Apply calibration mapping to production inference outputs]
    E --> F[Monitor ECE / Brier score on rolling production window]
    F --> G{Calibration drifting over time?}
    G -->|Yes| H[Re-fit calibration on recent data: operating conditions may have shifted]
    G -->|No| I[Continue using current calibration mapping]
```

### Domain-Specific Considerations for Predictive Maintenance

- **Class imbalance**: failure events are typically rare relative to normal operation, so calibration must be assessed with attention to the minority (failure) class specifically; overall accuracy-weighted calibration metrics can mask poor calibration on the rare, high-stakes class.
- **Non-stationarity**: sensor degradation patterns, seasonal load changes, and equipment aging mean a calibration mapping fit once at deployment time can decay; scheduled recalibration against a rolling recent-data window is standard practice.
- **Multi-horizon RUL calibration**: for regression-based RUL, calibration is assessed via prediction interval coverage (e.g., checking that the 80% interval covers the true RUL 80% of the time) rather than classification-style reliability diagrams; this connects directly to conformal prediction and quantile regression methods.
- **Cost-sensitive thresholds**: once probabilities are calibrated, maintenance teams can set decision thresholds directly from cost-benefit analysis (cost of false alarm vs. cost of missed failure) with confidence that the threshold's real-world hit rate will match the probability the model reports.

### Limitations and Caveats

- Post-hoc calibration methods correct the aggregate calibration curve on the calibration set's data distribution; they do not fix miscalibration caused by genuine distribution shift between calibration data and future production data.
- Temperature scaling, being a single global parameter, cannot correct calibration errors that vary non-uniformly across different confidence ranges or subpopulations of assets; isotonic regression or per-group calibration may be required in such cases.
- [Inference] Calibration metrics like ECE are themselves sensitive to binning strategy (number and boundaries of bins), so reported ECE values are not always directly comparable across studies using different binning schemes.
- A model can be well-calibrated in aggregate while still being poorly calibrated for specific subgroups (e.g., specific machine types or operating regimes) — a phenomenon relevant to fairness-in-ML literature and worth checking via subgroup-stratified reliability diagrams.

**Related Topics**

- Uncertainty Quantification Methods (Bayesian, Ensemble, Conformal Approaches)
- Conformal Prediction Theory and Exchangeability Assumptions
- Cost-Sensitive Decision Thresholds for Maintenance Alerting
- Concept Drift and Model Recalibration Strategies
- Proper Scoring Rules: Brier Score and Log Loss
- Class Imbalance Handling in Rare Failure Event Prediction
- Quantile Regression for Remaining Useful Life Estimation
## Precision Recall and ROC Analysis for Fault Detection

### Overview

Precision-Recall (PR) and Receiver Operating Characteristic (ROC) curves are threshold-independent evaluation tools that characterize a fault detection model's performance across the full range of possible classification thresholds, rather than at a single fixed operating point. This is central to predictive maintenance, where the choice of decision threshold directly determines the operational tradeoff between missed faults and false alarms, and that tradeoff should be tuned to the deployment's specific cost structure rather than left at a default of 0.5.

### From Scores to Curves

Most fault detection classifiers output a continuous score or probability $\hat{p}(x)$ rather than a hard label directly. A threshold $\tau$ converts this score into a binary decision:

$$\hat{y} = \begin{cases} \text{fault}, & \hat{p}(x) \geq \tau \\ \text{healthy}, & \hat{p}(x) < \tau \end{cases}$$

Sweeping $\tau$ across its full range (typically 0 to 1) generates a sequence of confusion matrices, from which both ROC and PR curves are constructed point by point.

### ROC Curve

#### Construction

The ROC curve plots True Positive Rate (Recall/Sensitivity) against False Positive Rate at every threshold:

$$\text{TPR} = \frac{TP}{TP + FN}, \qquad \text{FPR} = \frac{FP}{FP + TN}$$

- At $\tau = 1$ (maximally strict), no samples are flagged as fault: TPR = FPR = 0 (bottom-left corner).
- At $\tau = 0$ (maximally lenient), all samples are flagged as fault: TPR = FPR = 1 (top-right corner).
- The diagonal line from (0,0) to (1,1) represents random-guessing performance; a useful classifier's ROC curve bows toward the top-left corner (high TPR at low FPR).

#### AUC-ROC

The Area Under the ROC Curve summarizes overall ranking quality into a single scalar, interpretable as the probability that a randomly chosen positive (fault) sample receives a higher score than a randomly chosen negative (healthy) sample:

$$\text{AUC-ROC} = P(\hat{p}(x_{\text{fault}}) > \hat{p}(x_{\text{healthy}}))$$

**Key Points**

- AUC-ROC = 0.5 indicates no better than random discrimination; AUC-ROC = 1.0 indicates perfect separation between fault and healthy score distributions.
- AUC-ROC is **threshold-independent** and **insensitive to changes in class balance in a specific sense**: because FPR's denominator ($FP + TN$) is normalized by the total negative count, the curve shape is invariant to the absolute number of negative samples — but this exact property becomes a liability under severe imbalance (see Limitations below).
- Widely used as a general-purpose ranking-quality metric, but in PdM fault detection its face-value interpretation requires caution given typical class imbalance.

#### Limitations Under Class Imbalance

With a large majority of healthy samples, a substantial *absolute* number of false positives translates into a small *relative* FPR, since $TN$ dominates the denominator. This means AUC-ROC can report a deceptively strong score (e.g., 0.95+) even when precision on the fault class is poor — an important reason ROC analysis is typically paired with, or substituted by, PR analysis in imbalanced PdM fault detection.

### Precision-Recall Curve

#### Construction

The PR curve plots Precision against Recall at every threshold:

$$\text{Precision} = \frac{TP}{TP + FP}, \qquad \text{Recall} = \frac{TP}{TP + FN}$$

- At high thresholds (strict), precision tends to be high (few, confident positive predictions) but recall is low (many faults missed).
- At low thresholds (lenient), recall tends to be high (most faults caught) but precision drops (many false alarms).
- Unlike ROC, the PR curve's baseline (random-classifier performance) is the positive class prevalence $\frac{P}{P+N}$, not a fixed 0.5 diagonal — meaning the baseline itself shifts with the degree of class imbalance, which is precisely why PR curves are directly informative about imbalance-specific performance.

#### PR-AUC / Average Precision

$$\text{AP} = \sum_{n} (R_n - R_{n-1}) \cdot P_n$$

computed as the weighted sum of precisions achieved at each recall level, weighted by the increase in recall from the previous threshold — a standard step-function approximation of the area under the PR curve.

**Key Points**

- PR-AUC does not incorporate true negatives in its formulation, making it directly sensitive to how well the model performs specifically on the minority (fault) class — the property that makes it generally more informative than ROC-AUC under severe imbalance.
- A model that performs well on PR-AUC but only mediocre on ROC-AUC (or vice versa) is diagnostically informative: strong PR-AUC with weaker ROC-AUC often indicates the model is genuinely good at the imbalance-sensitive task of precisely ranking rare faults, even if its overall negative-class ranking is less clean [Inference — the precise diagnostic interpretation depends on the specific imbalance ratio and score distribution].

### ROC vs. PR: Side-by-Side

| Aspect | ROC Curve | PR Curve |
| --- | --- | --- |
| Axes | TPR vs. FPR | Precision vs. Recall |
| Involves True Negatives? | Yes (in FPR) | No |
| Baseline (random classifier) | Diagonal (0,0)–(1,1) | Horizontal line at positive-class prevalence |
| Robust under severe imbalance? | Can be misleading | Generally more informative |
| Best suited for | Balanced or moderately imbalanced data, general ranking quality | Severely imbalanced fault/rare-event detection |
| Common scalar summary | AUC-ROC | PR-AUC / Average Precision |

### Choosing an Operating Threshold

Neither curve alone selects a deployment threshold — that requires overlaying the model's operating point onto the curve using the deployment's cost structure:

- **Youden's J statistic** (ROC-based): Selects $\tau$ maximizing $J = \text{TPR} - \text{FPR}$, geometrically the point on the ROC curve farthest above the diagonal. A reasonable general-purpose default when false positive and false negative costs are roughly comparable, which is often not the case in PdM.
- **$F_\beta$-maximizing threshold** (PR-based): Selects $\tau$ maximizing $F_\beta$-score at a chosen $\beta$ reflecting the relative cost of missed faults vs. false alarms (see Evaluation Metrics for Imbalanced Fault Data for the $F_\beta$ formulation).
- **Cost-minimizing threshold**: Directly selects $\tau$ minimizing $C_{FN} \cdot FN(\tau) + C_{FP} \cdot FP(\tau)$ given an explicit cost matrix — the most operationally grounded approach when maintenance and downtime costs are quantifiable, and generally preferred over Youden's J in PdM given the typical asymmetry between missed-fault and false-alarm costs.

### Mermaid: Threshold Sweep to Curve Construction

```mermaid
flowchart TD
    A[Model outputs continuous fault score] --> B[Sweep threshold tau from 0 to 1]
    B --> C[Compute confusion matrix at each tau]
    C --> D[TPR, FPR pairs]
    C --> E[Precision, Recall pairs]
    D --> F[Plot ROC Curve]
    E --> G[Plot PR Curve]
    F --> H[Compute AUC-ROC]
    G --> I[Compute PR-AUC / Average Precision]
    H --> J{Select operating threshold}
    I --> J
    J --> K[Cost-minimizing or F-beta-maximizing tau]
```

### Example

```python
from sklearn.metrics import (
    roc_curve, auc, precision_recall_curve, average_precision_score
)
import numpy as np

# y_true: binary fault labels (1=fault, 0=healthy); y_scores: predicted fault probability
fpr, tpr, roc_thresholds = roc_curve(y_true, y_scores)
roc_auc = auc(fpr, tpr)

precision, recall, pr_thresholds = precision_recall_curve(y_true, y_scores)
pr_auc = average_precision_score(y_true, y_scores)

print(f"AUC-ROC: {roc_auc:.4f}")
print(f"PR-AUC (Average Precision): {pr_auc:.4f}")

# Youden's J statistic for ROC-based threshold selection
j_scores = tpr - fpr
best_roc_idx = np.argmax(j_scores)
best_threshold_roc = roc_thresholds[best_roc_idx]
print(f"Youden-optimal threshold: {best_threshold_roc:.4f}")

# Cost-minimizing threshold: assume missing a fault costs 10x a false alarm
C_FN, C_FP = 10, 1
costs = []
for tau in np.linspace(0.01, 0.99, 99):
    y_pred = (y_scores >= tau).astype(int)
    fn = np.sum((y_true == 1) & (y_pred == 0))
    fp = np.sum((y_true == 0) & (y_pred == 1))
    costs.append(C_FN * fn + C_FP * fp)
best_threshold_cost = np.linspace(0.01, 0.99, 99)[np.argmin(costs)]
print(f"Cost-minimizing threshold: {best_threshold_cost:.4f}")
```

### Comparing Multiple Models

When comparing candidate fault-detection models (e.g., Random Forest vs. gradient boosted tree vs. neural network), overlaying multiple ROC and PR curves on the same axes is standard practice. Under severe imbalance, a model with a lower AUC-ROC can still be preferable if it has meaningfully higher PR-AUC, since the latter more directly reflects fault-detection quality at realistic operating thresholds — a case where relying on ROC-AUC alone as the model-selection criterion would lead to the wrong choice.

### Common Pitfalls

- Selecting a model based solely on AUC-ROC in a severely imbalanced fault detection context, which can favor a model with worse practical fault-detection precision due to ROC-AUC's insensitivity to the absolute false positive count.
- Reporting AUC-ROC or PR-AUC without also reporting metrics at the actual deployed operating threshold — the area-under-curve summarizes performance across all thresholds, but only one threshold is used in production, and performance at that specific point can differ meaningfully from the aggregate curve summary.
- Using Youden's J statistic as the default threshold-selection rule without considering whether false negative and false positive costs are actually comparable — in most PdM contexts they are not, making a cost-based threshold more appropriate.
- Comparing PR curves across datasets or test splits with different class balance without accounting for the shifted baseline, since the PR curve's random-classifier reference line moves with positive-class prevalence, unlike the fixed ROC diagonal.

**Related Topics**

- Evaluation Metrics for Imbalanced Fault Data
- Cost-Sensitive Learning for Predictive Maintenance
- Evaluation Metrics for RUL Prediction
- Anomaly Detection Thresholding Strategies
- Calibration of Probabilistic Classifiers
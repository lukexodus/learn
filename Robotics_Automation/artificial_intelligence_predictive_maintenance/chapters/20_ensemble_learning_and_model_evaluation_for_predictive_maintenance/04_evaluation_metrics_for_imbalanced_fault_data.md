## Evaluation Metrics for Imbalanced Fault Data

### Overview

Predictive maintenance fault classification datasets are inherently imbalanced: healthy operation dominates the data, while fault events—especially specific fault subtypes—are rare by nature (equipment is designed and maintained to fail infrequently). A classifier that simply predicts "healthy" for every sample can achieve high accuracy while providing zero practical value, since it never detects the failures the system exists to catch. Evaluating models on imbalanced fault data requires metrics that remain informative when the positive (fault) class is rare, and that reflect the asymmetric cost of missed detections versus false alarms.

### Why Accuracy Fails

**Key Points**

- **Accuracy paradox**: With a 99:1 healthy-to-fault ratio, a trivial always-predict-healthy classifier achieves 99% accuracy while having 0% fault detection capability—accuracy is dominated by the majority class and is largely uninformative about minority-class (fault) performance.
- Standard accuracy weighs every misclassification equally, but in PdM a missed fault (false negative) typically carries far higher cost—unplanned downtime, safety risk, cascading damage—than a false alarm (false positive), which mainly costs an unnecessary inspection.

### Confusion Matrix Foundation

All imbalance-aware metrics derive from the confusion matrix components, with the fault/failure class conventionally treated as "positive":

|  | Predicted Fault | Predicted Healthy |
| --- | --- | --- |
| **Actual Fault** | True Positive (TP) | False Negative (FN) |
| **Actual Healthy** | False Positive (FP) | True Negative (TN) |

- **False Negative (FN)** — a missed fault — is typically the most costly error type in PdM, directly corresponding to an undetected failure risk.
- **False Positive (FP)** — a false alarm — incurs unnecessary inspection/maintenance cost but is generally less severe than a missed fault.

### Precision, Recall, and F-Scores

$$\text{Precision} = \frac{TP}{TP + FP}, \qquad \text{Recall (Sensitivity)} = \frac{TP}{TP + FN}$$

- **Precision**: Of all instances flagged as faulty, what fraction are truly faulty. Low precision means frequent false alarms, eroding maintenance crew trust in the system ("alarm fatigue").
- **Recall**: Of all actual faults, what fraction were correctly detected. Low recall means faults are slipping through undetected—typically the more operationally dangerous failure mode in safety-critical PdM applications.
- **F1-Score**: Harmonic mean of precision and recall, useful as a single balanced metric when both error types matter comparably.

$$F_1 = 2 \cdot \frac{\text{Precision} \cdot \text{Recall}}{\text{Precision} + \text{Recall}}$$

- **$F_\beta$-Score**: Generalizes F1 with a weighting parameter $\beta$ that emphasizes recall over precision (or vice versa) according to the application's cost asymmetry.

$$F_\beta = (1 + \beta^2) \cdot \frac{\text{Precision} \cdot \text{Recall}}{\beta^2 \cdot \text{Precision} + \text{Recall}}$$

Using $\beta > 1$ (e.g., $F_2$) weights recall more heavily than precision, appropriate for PdM contexts where missing a fault is substantially costlier than a false alarm; $\beta < 1$ (e.g., $F_{0.5}$) weights precision more heavily, appropriate when false alarms carry high inspection/downtime costs relative to the risk of a missed fault.

### Multi-Class and Multi-Label Averaging

Fault classification is frequently multi-class (e.g., healthy, inner-race fault, outer-race fault, ball-defect fault), requiring an averaging strategy to reduce per-class precision/recall/F1 to a single summary number:

- **Macro-averaging**: Computes the metric independently for each class and takes the unweighted mean. Treats all classes equally regardless of their frequency—appropriate when rare fault subtypes matter just as much as common ones, which is typically the case in PdM since a rare fault type is not necessarily a less severe one.
- **Micro-averaging**: Aggregates TP, FP, FN counts across all classes before computing the metric. Dominated by the performance on frequent classes, which can mask poor performance on rare fault types.
- **Weighted averaging**: Averages per-class metrics weighted by class support (frequency). Falls between macro and micro but still allows majority-class performance to dominate the reported number.

For PdM fault classification, **macro-averaged F1 or F2** is generally preferred over micro-averaged or accuracy-based summaries, since rare fault types are exactly the classes most at risk of being under-detected and most important not to obscure in an aggregate metric [Inference — the appropriate averaging scheme is ultimately a judgment call tied to the specific cost structure of the deployment].

### Threshold-Independent Metrics

#### ROC-AUC (Receiver Operating Characteristic)

Plots True Positive Rate (Recall) against False Positive Rate across all classification thresholds, with AUC summarizing overall ranking quality independent of any single threshold choice.

$$\text{FPR} = \frac{FP}{FP + TN}$$

**Limitation for imbalanced data**: ROC-AUC can appear misleadingly high under severe imbalance, because the False Positive Rate denominator ($FP + TN$) is dominated by the large number of true negatives (healthy samples), making even a substantial absolute number of false positives look small in relative terms.

#### Precision-Recall AUC (PR-AUC)

Plots Precision against Recall across thresholds. Because it does not involve the true-negative count in its formulation, PR-AUC is generally considered more informative than ROC-AUC under severe class imbalance, as it directly reflects how well the model performs specifically on the minority (fault) class.

- **Average Precision (AP)**: A common scalar summary of the PR curve, computed as a weighted mean of precision achieved at each recall threshold.

### Matthews Correlation Coefficient (MCC)

A single balanced measure incorporating all four confusion matrix quadrants (TP, TN, FP, FN), which remains informative even under severe class imbalance and for multi-class problems (via a generalized multi-class formulation).

$$\text{MCC} = \frac{TP \cdot TN - FP \cdot FN}{\sqrt{(TP+FP)(TP+FN)(TN+FP)(TN+FN)}}$$

MCC ranges from $-1$ (total disagreement) to $+1$ (perfect prediction), with $0$ representing performance no better than random guessing. It is often cited in the imbalanced-classification literature as one of the more robust single-number summaries compared to F1 or accuracy, since it accounts for all four confusion matrix cells symmetrically rather than emphasizing the positive class alone.

### Cost-Sensitive Evaluation

Beyond standard metrics, PdM deployments frequently define an explicit cost matrix reflecting real operational costs:

$$\text{Total Cost} = C_{FN} \cdot FN + C_{FP} \cdot FP$$

where $C_{FN}$ (cost of a missed fault — potential unplanned downtime, safety incident, secondary damage) is typically substantially larger than $C_{FP}$ (cost of a false alarm — unnecessary inspection). Selecting a classification threshold that minimizes total expected cost, rather than defaulting to the standard 0.5 probability threshold, is standard practice once such a cost matrix is defined.

### Comparison Table

| Metric | Sensitive to Imbalance? | Threshold-Dependent | Best Use Case |
| --- | --- | --- | --- |
| Accuracy | Yes (misleading) | Yes | Not recommended for imbalanced fault data |
| Precision | No (by construction) | Yes | Minimizing false alarms |
| Recall | No (by construction) | Yes | Minimizing missed faults |
| F1-Score | Partially | Yes | Balanced precision/recall tradeoff |
| $F_\beta$-Score | Partially | Yes | Custom cost-weighted tradeoff |
| Macro-F1 | Robust across classes | Yes | Multi-class, rare fault types matter equally |
| ROC-AUC | Can be misleading | No | General ranking quality (majority-safe contexts) |
| PR-AUC | Robust | No | Severe imbalance, minority class focus |
| MCC | Robust | Yes | Single balanced summary, all confusion cells |

### Mermaid: Metric Selection for Imbalanced PdM Classification

```mermaid
flowchart TD
    A[Fault classification task] --> B{Severe class imbalance?}
    B -->|No| C[Accuracy and standard F1 acceptable]
    B -->|Yes| D{Multi-class or binary?}
    D -->|Binary| E[Use PR-AUC, MCC, F-beta with domain cost weighting]
    D -->|Multi-class| F[Use Macro-F1, per-class Recall, multi-class MCC]
    E --> G{Explicit cost matrix available?}
    F --> G
    G -->|Yes| H[Optimize threshold for total expected cost]
    G -->|No| I[Report Recall-weighted F-beta, e.g. F2]
```

### Example

```python
from sklearn.metrics import (
    classification_report, matthews_corrcoef,
    precision_recall_curve, average_precision_score, fbeta_score
)
import numpy as np

# y_true, y_pred: fault class labels (0=healthy, 1=inner_race, 2=outer_race, 3=ball_defect)
print(classification_report(y_true, y_pred, target_names=["healthy", "inner_race", "outer_race", "ball_defect"]))

mcc = matthews_corrcoef(y_true, y_pred)
print(f"Multi-class MCC: {mcc:.4f}")

# Binary fault-vs-healthy view, recall-weighted F-beta (beta=2 favors recall)
y_true_binary = (y_true != 0).astype(int)
y_pred_binary = (y_pred != 0).astype(int)
f2 = fbeta_score(y_true_binary, y_pred_binary, beta=2)
print(f"F2-score (recall-weighted): {f2:.4f}")

# PR-AUC using predicted probabilities for the fault-positive class
y_scores = model.predict_proba(X_test)[:, 1]  # probability of "fault" class
ap = average_precision_score(y_true_binary, y_scores)
print(f"Average Precision (PR-AUC): {ap:.4f}")
```

### Common Pitfalls

- Reporting only overall accuracy on an imbalanced fault dataset — this is the single most common and most misleading error in PdM classification evaluation, since a high number can hide near-zero fault detection capability.
- Using ROC-AUC as the sole metric under severe imbalance, since it can present an overly optimistic picture of minority-class performance due to the large true-negative denominator in the false positive rate.
- Applying micro-averaging (or unweighted accuracy) in multi-class fault settings, which allows strong performance on common fault types to mask poor detection of rarer—but not necessarily less severe—fault subtypes.
- Defaulting to a 0.5 classification threshold without considering the real asymmetric cost of missed faults versus false alarms; the optimal decision threshold under a cost-sensitive framework is frequently well below 0.5 when $C_{FN} \gg C_{FP}$.
- Evaluating on a test set with the same class distribution as training without considering whether that distribution reflects the true deployment-time fault base rate, which is often lower still than what's available in curated benchmark datasets [Inference — deployment base rates for rare failure modes are typically difficult to estimate precisely and should be validated against field data where possible].

**Related Topics**

- Handling Class Imbalance: SMOTE, Class Weighting, and Resampling
- Bagging and Boosting Techniques
- Cross Validation Strategies for Time Series
- Cost-Sensitive Learning for Predictive Maintenance
- ROC and Precision-Recall Curve Analysis in Depth
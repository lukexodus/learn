## Handling Imbalanced Datasets

### Overview

Imbalanced datasets occur when the classes of interest are not represented in roughly equal proportions — and in predictive maintenance, this is not an edge case but the dominant reality: healthy operating periods vastly outnumber failure events, often by ratios of 100:1, 1000:1, or worse. Failing to explicitly address this imbalance is one of the most common causes of fault-detection models that perform impressively on paper but fail to detect the rare events they were built to catch.

### Key Points

- Class imbalance degrades naive classifiers by biasing them toward predicting the majority class, since doing so minimizes overall error even while providing zero value for the minority class of actual interest.
- Standard accuracy becomes a misleading, even actively deceptive, metric under significant imbalance — a classifier that always predicts "healthy" can achieve very high accuracy while catching no failures at all.
- Mitigation strategies fall into three broad categories: data-level (resampling), algorithm-level (cost-sensitive learning), and problem-reframing (anomaly detection instead of classification).
- The correct choice of technique depends on the degree of imbalance, the cost asymmetry between error types, and whether sufficient minority-class examples exist to learn from at all.

### Why Standard Classifiers Fail Under Imbalance

**Key Points**

- Most classifiers are trained to minimize an aggregate error metric across all training examples; when 99% of examples belong to one class, a model can achieve 99% training accuracy by ignoring the minority class entirely, since doing so incurs negligible additional loss.
- This failure mode is not a flaw specific to any one algorithm — it is a structural consequence of optimizing an unweighted aggregate loss function on skewed class frequencies, and applies across logistic regression, tree ensembles, and neural networks alike.
- The practical consequence in PdM is a model that appears validated by a high accuracy score yet has near-zero recall on the failure class — precisely the outcome the system was built to prevent.

### Data-Level Techniques: Resampling

**Key Points**

- **Random oversampling** duplicates existing minority-class examples to balance class frequencies, which is simple but risks overfitting to the specific duplicated examples since no new information is introduced.
- **Random undersampling** removes majority-class examples to balance frequencies, which is computationally cheaper but discards potentially useful healthy-operation data and can worsen variance if the majority class is undersampled too aggressively.
- **SMOTE (Synthetic Minority Over-sampling Technique)** generates synthetic minority-class examples by interpolating between existing minority examples and their nearest minority-class neighbors in feature space, rather than simply duplicating them — this is the most widely used oversampling technique specifically because it introduces genuinely new synthetic examples rather than exact duplicates.
- Resampling should always be applied only to the training fold, never before splitting data into train/validation/test — applying it before splitting leaks synthetic or duplicated information across the split boundary and inflates validation performance.

**Example**

```python
from imblearn.over_sampling import SMOTE
from sklearn.model_selection import train_test_split
from sklearn.ensemble import RandomForestClassifier
from sklearn.metrics import classification_report
import numpy as np

np.random.seed(0)
n_samples = 2000
X = np.random.randn(n_samples, 10)
# Severe imbalance: ~2% failure rate, typical of real PdM fault data
fault_signal = X[:, 0] * 2 + X[:, 1] * 1.5
y = (fault_signal > 4.5).astype(int)
print(f"Class distribution: {np.bincount(y)}")

X_train, X_test, y_train, y_test = train_test_split(X, y, test_size=0.3, random_state=0, stratify=y)

# Apply SMOTE only to the training set
smote = SMOTE(random_state=0, k_neighbors=5)
X_train_resampled, y_train_resampled = smote.fit_resample(X_train, y_train)
print(f"Resampled training distribution: {np.bincount(y_train_resampled)}")

clf = RandomForestClassifier(n_estimators=200, random_state=0)
clf.fit(X_train_resampled, y_train_resampled)
y_pred = clf.predict(X_test)
print(classification_report(y_test, y_pred))
```

### Algorithm-Level Techniques: Cost-Sensitive Learning

**Key Points**

- Rather than altering the data, cost-sensitive learning modifies the training objective to assign a higher misclassification penalty to the minority (failure) class, directly reflecting the real-world asymmetric cost of a missed failure versus a false alarm.
- Most standard classifier implementations expose a `class_weight` parameter (e.g., `class_weight='balanced'` in scikit-learn) that automatically weights each class inversely proportional to its frequency, without requiring any modification to the underlying dataset.
- This approach avoids the risk of overfitting associated with oversampling and the information loss associated with undersampling, since the original data distribution is preserved and only the loss function's weighting is adjusted.
- Custom cost matrices can encode more nuanced asymmetries than simple class weighting when the true operational costs of false positives versus false negatives are known (e.g., cost of an unnecessary inspection versus cost of an unplanned catastrophic failure).

**Example**

```python
from sklearn.linear_model import LogisticRegression
from sklearn.metrics import classification_report

# class_weight='balanced' reweights the loss inversely proportional to class frequency
clf_weighted = LogisticRegression(class_weight='balanced', max_iter=1000)
clf_weighted.fit(X_train, y_train)
y_pred_weighted = clf_weighted.predict(X_test)
print(classification_report(y_test, y_pred_weighted))

# Custom weighting reflecting a known cost asymmetry (failure costlier than false alarm)
custom_weights = {0: 1, 1: 15}  # class 1 (failure) weighted 15x more heavily
clf_custom = LogisticRegression(class_weight=custom_weights, max_iter=1000)
clf_custom.fit(X_train, y_train)
```

### Problem-Reframing: Anomaly Detection

**Key Points**

- When the minority class is extremely rare (e.g., failure rates below roughly 1%) or the failure modes are highly heterogeneous, resampling and cost-sensitive learning may still struggle due to a fundamental lack of representative minority examples to learn a decision boundary from.
- Reframing the problem as **unsupervised or semi-supervised anomaly detection** — modeling only the abundant "normal" class and flagging deviations — sidesteps the need for a learned decision boundary between classes entirely.
- This connects directly to the supervised-versus-unsupervised learning distinction: severe imbalance is one of the strongest practical signals that an anomaly-detection framing may outperform a classification framing for a given PdM problem.

### Evaluation Metrics Under Imbalance

**Key Points**

- **Precision, Recall, and F1-score** on the minority (failure) class are far more informative than overall accuracy, since they isolate performance specifically on the class of interest.
- **Precision-Recall AUC (PR-AUC)** is generally preferred over ROC-AUC under severe imbalance, because ROC-AUC can appear misleadingly high even for a poor classifier when the negative class vastly outnumbers the positive class — PR-AUC is more sensitive to this scenario since it directly incorporates precision.
- A **confusion matrix** broken down by class remains one of the most direct and interpretable diagnostic tools, making the count of false negatives (missed failures) — typically the most operationally costly error type — immediately visible.

### Comparison of Imbalance-Handling Strategies

| Strategy | Data Modified? | Risk | Best Suited For |
| --- | --- | --- | --- |
| Random Oversampling | Yes (duplication) | Overfitting to duplicated examples | Simple baseline, small imbalance ratios |
| Random Undersampling | Yes (removal) | Information loss from majority class | Very large datasets where majority class can be safely subsampled |
| SMOTE | Yes (synthetic generation) | Can generate unrealistic synthetic examples in sparse regions | Moderate imbalance with enough minority examples to interpolate between |
| Cost-Sensitive Learning | No | Requires reasonable cost/weight estimates | Preserving original data distribution, known cost asymmetry |
| Anomaly Detection Reframing | No (uses only majority class) | May not map cleanly to specific fault types | Extreme imbalance, rare and heterogeneous failure modes |

### Strategy Selection Workflow

```mermaid
flowchart TD
    A[Imbalanced PdM dataset detected] --> B{How severe is the imbalance?}
    B -->|Mild to moderate| C{Enough minority examples to interpolate?}
    B -->|Extreme, e.g., less than 1% failure rate| D[Consider anomaly detection reframing]
    C -->|Yes| E[SMOTE or other synthetic oversampling]
    C -->|No, very few examples| F[Cost-sensitive learning: class_weight]
    E --> G[Train classifier on resampled training set]
    F --> G
    D --> H[Train unsupervised/semi-supervised anomaly model on majority class]
    G --> I[Evaluate with Precision/Recall/F1/PR-AUC on minority class]
    H --> I
```

### Common Pitfalls

- Applying SMOTE or any resampling technique before splitting into train/test sets, causing synthetic or duplicated examples derived from test-set observations to leak into the training set.
- Reporting overall accuracy as the primary success metric for an imbalanced fault-detection model, obscuring poor recall on the failure class of actual interest.
- Using SMOTE on high-dimensional, sparse, or highly non-linear feature spaces where interpolation between minority examples can generate unrealistic synthetic points that do not correspond to physically plausible sensor readings.
- Defaulting to resampling techniques when the true issue is an insufficient absolute number of failure examples — resampling only recombines existing information and cannot manufacture genuinely new signal about failure modes the model has never observed.

**Next Steps**

- Anomaly and Novelty Detection Algorithms for Condition Monitoring
- Regression and Classification Fundamentals
- Model Evaluation Metrics for Imbalanced Classification (Precision, Recall, F1, PR-AUC)
- Cost-Sensitive Learning and Custom Loss Function Design
- Supervised versus Unsupervised Learning
- Feature Engineering for Vibration and Time-Series Sensor Data
- One-Class Classification Methods (One-Class SVM, Isolation Forest)
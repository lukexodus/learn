## Regression and Classification Fundamentals


### Overview

Regression and classification are the two core supervised learning task types, distinguished by the nature of the target variable: regression predicts a continuous numeric quantity, while classification predicts a discrete category. In predictive maintenance, this distinction maps to two of the most common deliverables of a PdM system: **Remaining Useful Life (RUL) estimation** (a regression problem) and **fault-type diagnosis** (a classification problem). A solid grasp of the underlying mechanics — loss functions, model families, and evaluation metrics — is prerequisite to building either reliably.

### Key Points

- **Regression** maps input features $X$ to a continuous output $y \in \mathbb{R}$, e.g., predicting hours until failure from vibration and temperature features.
- **Classification** maps input features $X$ to a discrete label $y \in \{1, \dots, K\}$, e.g., predicting whether a machine state is healthy, degrading, or in imminent failure.
- Both are instances of supervised learning and share common underlying model families (linear models, tree ensembles, neural networks), differing primarily in output layer/link function and loss function.
- Evaluation metrics are fundamentally different between the two tasks and must not be conflated: error magnitude metrics for regression, versus discrete correctness metrics for classification.

### Regression Fundamentals

**Key Points**

- The simplest form, **linear regression**, models the target as a linear combination of features: $\hat{y} = \beta_0 + \beta_1 x_1 + \dots + \beta_p x_p$, fitted by minimizing squared error.
- The standard loss function is **Mean Squared Error (MSE)**:

$$\text{MSE} = \frac{1}{n}\sum_{i=1}^{n}(y_i - \hat{y}_i)^2$$

- **Mean Absolute Error (MAE)** is an alternative loss/metric that is more robust to outliers than MSE, since it does not square (and thus amplify) large residuals.
- Non-linear regression (polynomial features, tree-based regressors, neural networks) is used when the true underlying relationship between features and the target is not well-approximated by a linear function — common in RUL estimation, where degradation is often non-linear near end-of-life.

**Example**

```python
from sklearn.ensemble import GradientBoostingRegressor
from sklearn.model_selection import train_test_split
from sklearn.metrics import mean_absolute_error, mean_squared_error, r2_score
import numpy as np

# Simulated RUL regression dataset: features from condition-monitoring sensors
np.random.seed(0)
n_samples = 800
X = np.random.rand(n_samples, 6) * 100  # e.g., vibration RMS, temp, current draw, etc.
true_rul = 500 - (X[:, 0] * 3 + X[:, 1] * 1.5 + np.random.normal(0, 20, n_samples))
true_rul = np.clip(true_rul, 0, None)

X_train, X_test, y_train, y_test = train_test_split(X, true_rul, test_size=0.25, random_state=0)

reg = GradientBoostingRegressor(n_estimators=300, max_depth=3, random_state=0)
reg.fit(X_train, y_train)

y_pred = reg.predict(X_test)
print(f"MAE: {mean_absolute_error(y_test, y_pred):.2f} hours")
print(f"RMSE: {np.sqrt(mean_squared_error(y_test, y_pred)):.2f} hours")
print(f"R²: {r2_score(y_test, y_pred):.3f}")
```

### Classification Fundamentals

**Key Points**

- **Logistic regression**, despite its name, is a classification model: it applies a sigmoid link function to a linear combination of features, producing a probability $P(y=1|x) = \frac{1}{1 + e^{-(\beta_0 + \beta^Tx)}}$.
- Classification generalizes to more than two classes (**multiclass classification**, e.g., healthy/bearing-wear/misalignment/imbalance) via extensions such as softmax regression or one-vs-rest strategies.
- The standard loss function is **cross-entropy (log loss)**, which penalizes confident incorrect predictions much more heavily than squared error would:

$$\text{Log Loss} = -\frac{1}{n}\sum_{i=1}^n \left[y_i \log(\hat{p}_i) + (1-y_i)\log(1-\hat{p}_i)\right]$$

- A classifier typically outputs a probability, which is then converted to a discrete label via a decision threshold (commonly 0.5, though this should be tuned based on the relative cost of false positives vs. false negatives — critical in PdM, where a missed failure is usually far more costly than a false alarm).

**Example**

```python
from sklearn.linear_model import LogisticRegression
from sklearn.model_selection import train_test_split
from sklearn.metrics import confusion_matrix, classification_report
import numpy as np

# Simulated binary classification: healthy (0) vs. fault onset (1)
np.random.seed(0)
n_samples = 1000
X = np.random.randn(n_samples, 8)
fault_signal = X[:, 0] * 1.2 + X[:, 1] * 0.8
y = (fault_signal + np.random.normal(0, 1, n_samples) > 1.5).astype(int)

X_train, X_test, y_train, y_test = train_test_split(X, y, test_size=0.25, random_state=0, stratify=y)

clf = LogisticRegression(class_weight='balanced')
clf.fit(X_train, y_train)

y_prob = clf.predict_proba(X_test)[:, 1]
y_pred = (y_prob > 0.5).astype(int)

print(confusion_matrix(y_test, y_pred))
print(classification_report(y_test, y_pred))
```

### Regression vs. Classification — Comparison

| Property | Regression | Classification |
| --- | --- | --- |
| Target type | Continuous ($y \in \mathbb{R}$) | Discrete ($y \in \{1,\dots,K\}$) |
| Typical PdM example | Remaining Useful Life (hours) | Fault type / healthy vs. failing |
| Standard loss | MSE, MAE, Huber loss | Cross-entropy (log loss) |
| Output layer (neural nets) | Linear (identity) activation | Sigmoid (binary) / Softmax (multiclass) |
| Core evaluation metrics | MAE, RMSE, R² | Accuracy, Precision, Recall, F1, ROC-AUC |

### Bias-Variance Tradeoff

**Key Points**

- Applies identically to both task types: model error decomposes into (squared) bias, variance, and irreducible noise.
- **High bias** (underfitting): the model is too simple to capture the true relationship (e.g., a linear model applied to strongly non-linear degradation curves), leading to poor performance on both training and test data.
- **High variance** (overfitting): the model fits training-set noise, performing well on training data but poorly on unseen data — a common risk with high-capacity models (deep trees, large neural networks) trained on limited PdM datasets, where labeled failure events are often scarce.
- Cross-validation is the standard tool for detecting and managing this tradeoff by estimating out-of-sample performance during model selection.

### Evaluation Metrics in Depth

**Key Points — Regression**

- **RMSE** penalizes large errors more heavily than MAE (due to squaring), making it more sensitive to occasional large misses — relevant if large RUL prediction errors carry disproportionate operational risk.
- **R² (coefficient of determination)** measures the proportion of target variance explained by the model, but can be misleading on its own for RUL tasks with a skewed target distribution; reporting it alongside MAE/RMSE in the original units is standard good practice.

**Key Points — Classification**

- **Accuracy** is misleading under class imbalance (the norm in fault detection, where healthy samples vastly outnumber fault samples) — a classifier that always predicts "healthy" can achieve high accuracy while being operationally useless.
- **Precision** = $\frac{TP}{TP+FP}$ answers "of predicted faults, how many were real?"; **Recall** = $\frac{TP}{TP+FN}$ answers "of actual faults, how many did we catch?" — in PdM, recall on the failure class is often prioritized, since missed failures (false negatives) are typically far costlier than false alarms.
- **F1-score** is the harmonic mean of precision and recall, useful as a single summary metric when both matter; **ROC-AUC** and **Precision-Recall AUC** summarize performance across all decision thresholds, with PR-AUC generally preferred over ROC-AUC under severe class imbalance.

### Model Selection Workflow

```mermaid
flowchart TD
    A[Define target variable] --> B{Continuous or discrete target?}
    B -->|Continuous: e.g. RUL in hours| C[Regression task]
    B -->|Discrete: e.g. fault type| D[Classification task]
    C --> E[Select loss: MSE / MAE / Huber]
    D --> F[Select loss: cross-entropy]
    E --> G[Train candidate models: linear, tree ensemble, neural net]
    F --> G
    G --> H[Cross-validate: assess bias-variance tradeoff]
    H --> I[Evaluate on held-out test set with task-appropriate metrics]
    I --> J[Select final model and decision threshold]
```

### Common Pitfalls

- Using classification accuracy as the primary metric on an imbalanced fault-detection dataset, masking poor recall on the rare but critical failure class.
- Applying MSE-based regression loss when the target distribution is heavily skewed (as RUL often is near end-of-life) without considering transformations (e.g., log-RUL) or alternative losses.
- Leaving the classification decision threshold at the default 0.5 without considering the asymmetric cost of false negatives (missed failures) versus false positives (unnecessary inspections) in a maintenance context.
- Selecting model complexity based solely on training-set performance, without cross-validation, risking undetected overfitting given the typically limited size of labeled PdM datasets.

**Next Steps**

- Cross-Validation Strategies for Time-Series and PdM Data
- Remaining Useful Life (RUL) Regression Model Architectures
- Precision-Recall Tradeoffs and Threshold Tuning for Fault Detection
- Tree-Based Ensemble Methods (Random Forest, Gradient Boosting, XGBoost)
- Neural Network Architectures for Regression and Classification
- Class Imbalance Techniques: SMOTE, Cost-Sensitive Learning, and Anomaly-Based Reframing
- Feature Engineering for Vibration and Time-Series Sensor Data
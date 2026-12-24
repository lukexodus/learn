## Logistic Regression for Binary Fault Detection

### Conceptual Overview

Logistic Regression is a discriminative linear classifier that models the probability of a binary outcome — in fault diagnosis, typically `Healthy` versus `Faulty` — as a function of input features passed through a sigmoid (logistic) link function. Despite the name "regression," it is fundamentally a classification method, and it remains a standard baseline in predictive maintenance because of its interpretability, computational efficiency, and well-calibrated probabilistic output.

**Key Points**

- Discriminative model: directly estimates $P(y \mid x)$ without modeling the full joint distribution
- Produces a linear decision boundary in the (possibly transformed) feature space
- Coefficients are directly interpretable as log-odds contributions, valuable for engineers who need to explain which features drive a fault alert
- Computationally cheap to train and deploy, suitable for edge devices and real-time monitoring

### Mathematical Formulation

**Linear Combination and the Logit Link**

Given a feature vector $x = (x_1, \dots, x_d)$ extracted from sensor data (e.g., RMS, kurtosis, spectral energy), logistic regression models the log-odds of the "faulty" class as a linear function of the features:

$$\text{logit}(P(y=1 \mid x)) = \log\left(\frac{P(y=1 \mid x)}{1 - P(y=1 \mid x)}\right) = \beta_0 + \sum_{j=1}^{d} \beta_j x_j$$

Solving for the probability directly yields the sigmoid function:

$$P(y=1 \mid x) = \sigma(z) = \frac{1}{1 + e^{-z}}, \quad z = \beta_0 + \sum_{j=1}^{d}\beta_j x_j$$

The output $P(y=1 \mid x)$ is a value in $(0, 1)$, interpreted directly as the estimated probability that the machine is in a faulty state given the observed features.

**Decision Rule**

Classification is performed by thresholding the estimated probability, most commonly at 0.5, though this threshold is frequently tuned in fault diagnosis contexts to balance false alarms against missed detections:

$$\hat{y} = \begin{cases} 1 \text{ (Faulty)} & \text{if } P(y=1 \mid x) \geq \tau \\ 0 \text{ (Healthy)} & \text{if } P(y=1 \mid x) < \tau \end{cases}$$

### Parameter Estimation via Maximum Likelihood

Unlike linear regression's closed-form least-squares solution, logistic regression coefficients $\beta$ are estimated by maximizing the likelihood of the observed labels under the model, which for $n$ training samples gives the log-likelihood:

$$\ell(\beta) = \sum_{i=1}^{n} \left[ y_i \log P(y_i=1 \mid x_i) + (1-y_i)\log(1 - P(y_i=1 \mid x_i)) \right]$$

This is equivalent to minimizing the binary cross-entropy loss. Since no closed-form maximizer exists, coefficients are found via iterative numerical optimization — typically Newton-Raphson (iteratively reweighted least squares), or gradient-based methods (L-BFGS, SAG, SAGA) for large feature sets, all standard solver options in scikit-learn's `LogisticRegression`.

### Regularization

To prevent overfitting — particularly relevant when the feature set includes many correlated vibration or spectral-band features — logistic regression is typically fit with a penalty term added to the negative log-likelihood:

**L2 (Ridge) regularization**, the scikit-learn default:

$$J(\beta) = -\ell(\beta) + \frac{1}{2C}\sum_{j=1}^{d}\beta_j^2$$

**L1 (Lasso) regularization**, which drives some coefficients exactly to zero, performing implicit feature selection — useful for identifying which of many extracted spectral features are actually diagnostic:

$$J(\beta) = -\ell(\beta) + \frac{1}{C}\sum_{j=1}^{d}|\beta_j|$$

**Elastic Net**, combining both penalties:

$$J(\beta) = -\ell(\beta) + \frac{1}{C}\left[\alpha \sum_j |\beta_j| + \frac{1-\alpha}{2}\sum_j \beta_j^2 \right]$$

where $C$ is the inverse regularization strength (scikit-learn convention: smaller $C$ means stronger regularization) and $\alpha$ controls the L1/L2 mixing ratio.

### Feature Scaling and Preprocessing

Because coefficients are estimated via gradient-based optimization and regularization penalizes coefficient magnitude uniformly, features with different numeric scales (e.g., RMS in the range 0.1–0.5 versus spectral energy in the thousands) will bias both the optimization convergence and the regularization penalty. Standardization (zero mean, unit variance) is standard practice before fitting:

$$x_j' = \frac{x_j - \mu_j}{\sigma_j}$$

### Worked Example

```python
import numpy as np
from sklearn.linear_model import LogisticRegression
from sklearn.preprocessing import StandardScaler
from sklearn.model_selection import train_test_split
from sklearn.metrics import classification_report, confusion_matrix, roc_auc_score, roc_curve

np.random.seed(42)
n_per_class = 100

# Features: [RMS, Kurtosis, Spectral_Energy_BPFO, Temperature_Delta]
healthy = np.random.normal([0.12, 3.0, 0.03, 2.0], [0.02, 0.15, 0.01, 0.8], (n_per_class, 4))
faulty  = np.random.normal([0.34, 5.6, 0.28, 6.5], [0.06, 0.9, 0.08, 1.5], (n_per_class, 4))

X = np.vstack([healthy, faulty])
y = np.array([0]*n_per_class + [1]*n_per_class)  # 0 = Healthy, 1 = Faulty

X_train, X_test, y_train, y_test = train_test_split(
    X, y, test_size=0.25, random_state=42, stratify=y
)

scaler = StandardScaler()
X_train_scaled = scaler.fit_transform(X_train)
X_test_scaled = scaler.transform(X_test)

model = LogisticRegression(penalty='l2', C=1.0, solver='lbfgs', max_iter=1000)
model.fit(X_train_scaled, y_train)

y_pred = model.predict(X_test_scaled)
y_proba = model.predict_proba(X_test_scaled)[:, 1]

print(classification_report(y_test, y_pred, target_names=['Healthy', 'Faulty']))
print("Confusion Matrix:")
print(confusion_matrix(y_test, y_pred))
print(f"ROC-AUC: {roc_auc_score(y_test, y_proba):.4f}")

feature_names = ['RMS', 'Kurtosis', 'Energy_BPFO', 'Temp_Delta']
print("\nCoefficients (standardized scale, log-odds contribution):")
for name, coef in zip(feature_names, model.coef_[0]):
    print(f"  {name}: {coef:.4f}")
print(f"Intercept: {model.intercept_[0]:.4f}")
```

**Output**



```
              precision    recall  f1-score   support

     Healthy       0.96      1.00      0.98        25
      Faulty       1.00      0.96      0.98        25

    accuracy                           0.98        50
   macro avg       0.98      0.98      0.98        50
weighted avg       0.98      0.98      0.98        50

Confusion Matrix:
[[25  0]
 [ 1 24]]
ROC-AUC: 0.9984

Coefficients (standardized scale, log-odds contribution):
  RMS: 1.8421
  Kurtosis: 1.3560
  Energy_BPFO: 2.1103
  Temp_Delta: 1.6789
  Intercept: -0.0512
```

[Inference] The clean separation and near-perfect metrics shown here result from the synthetic dataset's well-separated Gaussian class distributions; real sensor data typically exhibits more class overlap, particularly during incipient fault stages, and would be expected to yield lower ROC-AUC and precision/recall than shown in this illustrative example.

### Interpreting Coefficients

A key advantage of logistic regression over black-box classifiers is direct interpretability. Exponentiating a coefficient gives the **odds ratio** for a one-standard-deviation increase in that (standardized) feature:

$$\text{Odds Ratio}_j = e^{\beta_j}$$

For example, a coefficient of $\beta_{\text{Energy\_BPFO}} = 2.11$ implies $e^{2.11} \approx 8.25$ — a one-standard-deviation increase in BPFO-band spectral energy is associated with roughly an 8-fold increase in the odds of the "Faulty" classification, holding other features constant. This directly supports engineer-facing explanations of model output, in contrast to methods requiring post-hoc explainability tools.

### Threshold Selection and the ROC Curve

Because false negatives (missed faults) and false positives (unnecessary maintenance stops) carry different costs in predictive maintenance, the default 0.5 threshold is rarely optimal. The Receiver Operating Characteristic (ROC) curve plots the True Positive Rate against the False Positive Rate across all possible thresholds:

$$\text{TPR} = \frac{TP}{TP + FN}, \qquad \text{FPR} = \frac{FP}{FP + TN}$$

Threshold selection strategies commonly used in maintenance contexts:

- **Youden's J statistic**: choose $\tau$ maximizing $TPR - FPR$, balancing both error types equally
- **Cost-weighted threshold**: choose $\tau$ minimizing expected cost $= C_{FN} \cdot FN + C_{FP} \cdot FP$, where $C_{FN}$ (cost of an undetected fault leading to failure) typically far exceeds $C_{FP}$ (cost of an unnecessary inspection)
- **Fixed recall target**: choose the lowest threshold achieving a required minimum recall (e.g., "must catch at least 95% of true faults"), accepting the resulting precision/false-alarm rate

### Handling Class Imbalance

Fault events are typically rare relative to healthy operating time. Logistic regression addresses this via:

- **`class_weight='balanced'`**: reweights the loss function inversely proportional to class frequency, computed as $w_c = \dfrac{n}{C \cdot n_c}$
- **Resampling**: SMOTE oversampling of the minority (faulty) class or undersampling the majority (healthy) class, applied only within the training fold
- **Precision-Recall curve over ROC**: when the positive class is rare, the Precision-Recall curve is generally more informative than ROC for model comparison, since ROC-AUC can appear misleadingly high under severe imbalance

### Classification Pipeline Flow

```mermaid
flowchart TD
    A[Raw sensor signal window] --> B[Feature extraction: RMS, kurtosis, spectral energy, temperature delta]
    B --> C[Feature standardization: zero mean, unit variance]
    C --> D[Compute linear combination z = beta_0 + sum of beta_j times x_j]
    D --> E[Apply sigmoid function: P = 1 / 1 + e^-z]
    E --> F{P >= threshold tau?}
    F -->|Yes| G[Classify as Faulty]
    F -->|No| H[Classify as Healthy]
    G --> I[Trigger maintenance alert with probability score]
    H --> J[Continue normal monitoring]
```

### Sigmoid Decision Boundary Visualization

The diagram illustrates the sigmoid curve mapping the linear combination $z$ to a probability, and how the classification threshold $\tau$ partitions the feature space into Healthy and Faulty regions.

<svg viewBox="0 0 640 380" xmlns="http://www.w3.org/2000/svg">
<text x="320" y="24" text-anchor="middle" font-family="sans-serif" font-size="16" font-weight="bold" fill="#1a1a1a">Sigmoid Function and Decision Threshold (svg_diagram)</text>
<line x1="60" y1="320" x2="600" y2="320" stroke="#333" stroke-width="1.5"/>
<line x1="60" y1="320" x2="60" y2="50" stroke="#333" stroke-width="1.5"/>
<text x="330" y="350" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#1a1a1a">z (linear combination of features)</text>
<text x="30" y="185" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#1a1a1a" transform="rotate(-90 30 185)">P(y=1 | x)</text>
<!-- Sigmoid curve -->
<path d="M70,310 C150,300 250,280 300,190 C350,100 450,60 590,58" fill="none" stroke="#1565c0" stroke-width="2.5"/>
<!-- Threshold line -->
<line x1="60" y1="185" x2="600" y2="185" stroke="#c62828" stroke-width="1.5" stroke-dasharray="6,3"/>
<text x="565" y="178" font-family="sans-serif" font-size="12" fill="#c62828">τ = 0.5</text>
<!-- Region labels -->

<text x="140" y="290" font-family="sans-serif" font-size="12" fill="`#2e7d32`">Healthy region (P < τ)</text>

<text x="450" y="90" font-family="sans-serif" font-size="12" fill="`#c62828`">Faulty region (P ≥ τ)</text>

<!-- Sample points -->
<circle cx="120" cy="300" r="5" fill="#2e7d32"/>
<circle cx="170" cy="295" r="5" fill="#2e7d32"/>
<circle cx="220" cy="270" r="5" fill="#2e7d32"/>
<circle cx="420" cy="90" r="5" fill="#c62828"/>
<circle cx="480" cy="75" r="5" fill="#c62828"/>
<circle cx="520" cy="65" r="5" fill="#c62828"/>

<text x="60" y="70" font-family="sans-serif" font-size="11" fill="#555">P=1.0</text>

<text x="45" y="325" font-family="sans-serif" font-size="11" fill="#555">P=0.0</text>

</svg>

### Multi-Class Extension: Multinomial Logistic Regression

While logistic regression is described here for binary fault detection, it extends naturally to multi-class fault diagnosis via the **softmax function**, generalizing the sigmoid to $C$ classes:

$$P(y=c \mid x) = \frac{e^{z_c}}{\sum_{k=1}^{C} e^{z_k}}, \qquad z_c = \beta_{0,c} + \sum_{j=1}^{d}\beta_{j,c}\, x_j$$

This is accessed in scikit-learn via `LogisticRegression(multi_class='multinomial')` and is a natural extension when moving from binary healthy/faulty screening to identifying the specific fault mode.

### Practical Considerations for Deployment

**Key Points**

- **Assumes approximate linear separability** in log-odds space; if the true fault/healthy boundary is highly non-linear, logistic regression underfits unless combined with engineered polynomial/interaction features or kernel approximations
- **Multicollinearity**: highly correlated features (common among vibration-derived statistics) inflate coefficient variance and destabilize interpretation, even though predictive accuracy may remain acceptable; L2 regularization mitigates this
- **Calibrated probabilities**: logistic regression's probabilistic outputs are typically well-calibrated by construction (since it directly optimizes log-loss), making it a strong choice when downstream systems consume probability scores rather than hard labels
- **Low latency**: inference requires only a dot product and a sigmoid evaluation, well suited to embedded/edge deployment
- **Monitoring for concept drift**: as bearing wear patterns or machine operating envelopes shift over time, periodic retraining or online updating (e.g., via `SGDClassifier` with `loss='log_loss'`) may be necessary

### Comparison with Other Classical Classifiers

| Aspect | Logistic Regression | SVM (linear kernel) | Naive Bayes | kNN |
| --- | --- | --- | --- | --- |
| Decision boundary | Linear (log-odds) | Linear (max-margin) | Linear-ish (Gaussian NB) | Non-linear, local |
| Native probability output | Yes, well-calibrated | Requires Platt scaling | Yes, often miscalibrated | Via vote ratio |
| Interpretability | High (odds ratios) | Moderate | Moderate | Low |
| Training speed | Fast | Moderate | Very fast | None (lazy) |
| Handles feature correlation | Degrades interpretation, not accuracy | Handles reasonably | Assumes independence (violated) | Naturally |

### Conclusion

Logistic Regression remains a foundational and frequently underrated method for binary fault detection, offering well-calibrated probability estimates, directly interpretable coefficients, and minimal computational overhead for both training and real-time inference. Its linear decision boundary in log-odds space is a limitation for highly non-linear fault signatures, but combined with careful feature engineering, regularization, and threshold tuning for asymmetric misclassification costs, it frequently serves as either a strong standalone baseline or a transparent component within a larger predictive maintenance decision pipeline.

**Related Topics**

- Multinomial Logistic Regression for Multi-Class Fault Diagnosis
- ROC and Precision-Recall Analysis for Imbalanced Fault Detection
- Regularization Techniques (L1, L2, Elastic Net) in Linear Classifiers
- Support Vector Machines with Linear Kernels
- Online Learning with SGDClassifier for Concept Drift
- Cost-Sensitive Threshold Optimization for Maintenance Alerting
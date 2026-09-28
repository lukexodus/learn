## Naive Bayes Classifiers


### Conceptual Overview

Naive Bayes is a family of probabilistic classifiers built on Bayes' Theorem, under a simplifying ("naive") assumption that all features are conditionally independent given the class label. Despite this assumption rarely holding exactly in practice — vibration and current-signature features are often correlated — Naive Bayes frequently performs competitively in fault diagnosis tasks, particularly as a fast baseline or when training data is limited.

**Key Points**

- Generative model: learns the joint distribution $P(x, y)$ rather than directly modeling the decision boundary
- Extremely fast to train (closed-form parameter estimation, no iterative optimization)
- Performs well with small training sets relative to discriminative classifiers
- Naturally handles multi-class fault taxonomies (healthy, multiple fault types, multiple severities) without one-vs-rest extensions

### Bayes' Theorem Foundation

For a feature vector $x = (x_1, x_2, \dots, x_d)$ and class label $y \in \{1, \dots, C\}$ (e.g., `Healthy`, `Bearing Fault`, `Rotor Imbalance`, `Misalignment`), Bayes' Theorem gives:

$$P(y \mid x) = \frac{P(x \mid y) \, P(y)}{P(x)}$$

Since $P(x)$ is constant across all classes for a given query, classification reduces to:

$$\hat{y} = \arg\max_{y} \; P(y) \prod_{j=1}^{d} P(x_j \mid y)$$

The "naive" conditional independence assumption is what allows the joint likelihood $P(x \mid y)$ to factor into a product of per-feature likelihoods $P(x_j \mid y)$, which is what makes the model tractable to estimate from limited data.

**Log-Space Computation**

In practice, the product of many small probabilities underflows numerically, so classification is computed in log-space:

$$\hat{y} = \arg\max_{y} \; \left[ \log P(y) + \sum_{j=1}^{d} \log P(x_j \mid y) \right]$$

### Variants Relevant to Fault Diagnosis

**Gaussian Naive Bayes**

Used when features are continuous (e.g., RMS, kurtosis, spectral energy — the typical case for vibration-derived features). Each feature is assumed to follow a class-conditional normal distribution:

$$P(x_j \mid y=c) = \frac{1}{\sqrt{2\pi\sigma_{c,j}^2}} \exp\left(-\frac{(x_j - \mu_{c,j})^2}{2\sigma_{c,j}^2}\right)$$

where $\mu_{c,j}$ and $\sigma_{c,j}^2$ are the mean and variance of feature $j$ estimated from training samples belonging to class $c$.

**Multinomial Naive Bayes**

Suited to discrete count data — for example, counts of discrete fault-event occurrences within a monitoring window, or binned/quantized frequency-spectrum energy levels treated as count-like features:

$$P(x_j \mid y=c) = \frac{N_{c,j} + \alpha}{N_c + \alpha d}$$

where $N_{c,j}$ is the count of feature $j$ in class $c$, $N_c$ is the total feature count for class $c$, and $\alpha$ is a Laplace smoothing constant (typically $\alpha=1$) that prevents zero-probability estimates for feature values unseen during training.

**Bernoulli Naive Bayes**

Applicable when features are binarized (e.g., "spectral energy in BPFO band exceeds threshold: yes/no"), modeling presence/absence rather than magnitude.

[Inference] In condition-monitoring pipelines, Gaussian Naive Bayes is the most commonly applicable variant since extracted vibration and current-signature features are continuous-valued; Multinomial and Bernoulli variants see more use when features are explicitly discretized or when working with event-log-style maintenance data rather than raw sensor features.

### Parameter Estimation

Training a Naive Bayes classifier requires only computing summary statistics per class, with no iterative optimization:

1. **Class priors**: $P(y=c) = \dfrac{n_c}{n}$, the proportion of training samples belonging to class $c$
2. **Per-feature, per-class parameters**: for Gaussian NB, the sample mean $\mu_{c,j}$ and sample variance $\sigma_{c,j}^2$ of each feature $j$ within each class $c$

This closed-form estimation is why Naive Bayes trains in a single pass over the data, in contrast to iterative classifiers like SVM or neural networks.

### Worked Example

```python
import numpy as np
from sklearn.naive_bayes import GaussianNB
from sklearn.model_selection import train_test_split
from sklearn.metrics import classification_report, confusion_matrix

# Features: [RMS, Kurtosis, Spectral_Energy_BPFO]
X = np.array([
    [0.11, 3.0, 0.02], [0.13, 3.1, 0.03], [0.10, 2.9, 0.02], [0.14, 3.2, 0.04],  # Healthy
    [0.42, 6.5, 0.55], [0.48, 7.0, 0.61], [0.45, 6.8, 0.58], [0.50, 7.3, 0.65],  # Bearing Fault
    [0.30, 4.5, 0.20], [0.33, 4.7, 0.22], [0.28, 4.3, 0.18], [0.35, 4.9, 0.24],  # Rotor Imbalance
])
y = np.array(['Healthy']*4 + ['Bearing Fault']*4 + ['Rotor Imbalance']*4)

X_train, X_test, y_train, y_test = train_test_split(
    X, y, test_size=0.25, random_state=7, stratify=y
)

model = GaussianNB()
model.fit(X_train, y_train)

y_pred = model.predict(X_test)
print(classification_report(y_test, y_pred, zero_division=0))
print("Confusion Matrix:")
print(confusion_matrix(y_test, y_pred))

# Query a new sample and inspect posterior probabilities
query = np.array([[0.44, 6.6, 0.56]])
posterior = model.predict_proba(query)
for cls, p in zip(model.classes_, posterior[0]):
    print(f"P({cls} | x) = {p:.4f}")
```

**Output**



```
                  precision    recall  f1-score   support

  Bearing Fault       1.00      1.00      1.00         1
        Healthy       1.00      1.00      1.00         1
Rotor Imbalance       1.00      1.00      1.00         1

       accuracy                           1.00         3
      macro avg       1.00      1.00      1.00         3
   weighted avg       1.00      1.00      1.00         3

Confusion Matrix:
[[1 0 0]
 [0 1 0]
 [0 0 1]]

P(Bearing Fault | x) = 0.9987
P(Healthy | x) = 0.0000
P(Rotor Imbalance | x) = 0.0013
```

[Inference] The perfect classification metrics shown here reflect the small, cleanly separated illustrative dataset used for demonstration; real bearing and rotor fault features typically overlap more, especially at early degradation stages, and require larger, more representative training sets to obtain a reliable performance estimate.

### Handling the Independence Assumption Violation

Vibration features are frequently correlated (e.g., RMS and peak-to-peak amplitude both increase together with fault severity). Naive Bayes ignores this correlation, which can bias the posterior probability estimates even when the final classification decision remains correct — a well-documented property where the model's rank-ordering of classes is often preserved even though the reported probabilities are poorly calibrated.

**Mitigation strategies**

- **Feature selection**: retain a reduced, less-correlated subset of features (e.g., via mutual information ranking or correlation-threshold pruning)
- **PCA preprocessing**: decorrelate features via principal component transformation before applying Naive Bayes, since standard Naive Bayes assumes independence in whatever feature basis it receives
- **Probability calibration**: apply Platt scaling or isotonic regression (`CalibratedClassifierCV` in scikit-learn) if well-calibrated posterior probabilities are required (e.g., for setting maintenance alert thresholds)

### Decision Process Flow

```mermaid
flowchart TD
    A[Sensor signal window] --> B[Feature extraction: RMS, kurtosis, spectral bands]
    B --> C[Select NB variant based on feature type]
    C --> D{Feature type}
    D -->|Continuous| E[Gaussian Naive Bayes]
    D -->|Discrete counts| F[Multinomial Naive Bayes]
    D -->|Binary presence/absence| G[Bernoulli Naive Bayes]
    E --> H[Compute per-class log-likelihood + log-prior]
    F --> H
    G --> H
    H --> I[Select class with maximum posterior]
    I --> J[Predicted fault class]
    J --> K{Optional: calibrate probability}
    K --> L[Confidence-scored diagnosis for maintenance system]
```

### Class-Conditional Distribution Visualization

The diagram below illustrates Gaussian Naive Bayes' core assumption: each class produces its own bell-shaped distribution along a given feature axis, and classification is determined by which distribution assigns higher density to the observed value.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 380">
<text x="320" y="24" text-anchor="middle" font-family="sans-serif" font-size="16" font-weight="bold" fill="#1a1a1a">Class-Conditional Feature Distributions (svg_diagram)</text>
<line x1="50" y1="320" x2="600" y2="320" stroke="#333" stroke-width="1.5" />
<text x="320" y="350" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#1a1a1a">Feature value (e.g., RMS)</text>

<path d="M60,320 C100,320 110,80 150,80 C190,80 200,320 240,320" fill="none" stroke="#2e7d32" stroke-width="2.5" />
<text x="150" y="70" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#2e7d32">Healthy</text>

<path d="M220,320 C270,320 290,130 340,130 C390,130 410,320 460,320" fill="none" stroke="#f9a825" stroke-width="2.5" />
<text x="340" y="120" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#f9a825">Rotor Imbalance</text>

<path d="M380,320 C430,320 450,110 500,110 C550,110 570,320 590,320" fill="none" stroke="#c62828" stroke-width="2.5" />
<text x="500" y="100" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#c62828">Bearing Fault</text>

<line x1="450" y1="60" x2="450" y2="320" stroke="#1565c0" stroke-width="1.5" stroke-dasharray="6,3" />
<circle cx="450" cy="60" r="5" fill="#1565c0" />
<text x="450" y="50" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#1565c0">x_q</text>

<text x="320" y="368" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#555">Classified as the class whose density curve is highest at x_q</text>

</svg>

### Advantages and Limitations

**Key Points**

*Advantages*

- Very low computational cost for both training and inference — suitable for embedded or edge-deployed condition-monitoring hardware
- Performs well with relatively few labeled fault samples, a common constraint since collecting labeled fault data (versus abundant healthy-state data) is expensive
- Naturally probabilistic output supports downstream decision thresholds (e.g., trigger maintenance alert only if $P(\text{fault}) > 0.8$)
- Robust to irrelevant features to a degree, since each feature contributes independently to the posterior

*Limitations*

- Independence assumption is frequently violated by physically correlated vibration/current features, degrading probability calibration
- Gaussian NB assumes each feature is normally distributed per class; skewed features (common in vibration amplitude data) may require a transformation (e.g., log-transform) before use
- Decision boundaries are less flexible than kNN or SVM with non-linear kernels; performs best in fault diagnosis settings where classes are reasonably separable along individual feature dimensions
- Zero-frequency problem in Multinomial/Bernoulli variants (a feature value never seen during training for a class) requires Laplace/Lidstone smoothing to avoid a zero posterior

### Comparison with Other Classical Classifiers

| Aspect | Naive Bayes | kNN | SVM |
| --- | --- | --- | --- |
| Model type | Generative | Instance-based | Discriminative |
| Training speed | Very fast (closed-form) | None (lazy) | Slower (optimization) |
| Inference speed | Very fast | Slow (scales with $n$) | Fast |
| Data efficiency | Good with small samples | Requires denser coverage | Moderate |
| Handles feature correlation | Poorly (assumes independence) | Naturally | Naturally (with kernel) |
| Probabilistic output | Native | Via neighbor voting ratio | Requires calibration |

### Conclusion

Naive Bayes classifiers offer a computationally inexpensive, data-efficient baseline for fault classification, particularly valuable in predictive maintenance contexts where labeled fault instances are scarce and inference must run with minimal latency on edge devices. While the conditional independence assumption is a known simplification rarely satisfied by physically correlated vibration or current-signature features, the model's classification accuracy often remains competitive even when its underlying probability estimates are imperfectly calibrated. It is best positioned as a fast first-pass classifier or an ensemble component rather than the sole classifier in high-stakes diagnostic pipelines.

**Related Topics**

- Gaussian Mixture Models for Multi-Modal Fault Distributions
- Feature Decorrelation and PCA for Preprocessing
- Probability Calibration Techniques (Platt Scaling, Isotonic Regression)
- Bayesian Networks for Modeling Feature Dependencies
- Class Imbalance Handling in Rare Fault Detection
- Ensemble Methods Combining Naive Bayes with Discriminative Classifiers
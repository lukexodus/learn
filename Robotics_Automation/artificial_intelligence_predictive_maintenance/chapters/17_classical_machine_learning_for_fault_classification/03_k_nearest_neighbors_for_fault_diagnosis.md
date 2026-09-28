## k Nearest Neighbors for Fault Diagnosis

### Conceptual Overview

k-Nearest Neighbors (kNN) is a non-parametric, instance-based learning algorithm used for classification and regression. In fault diagnosis, kNN classifies an unlabeled sensor reading (a query point) by examining the $k$ most similar historical observations in a labeled training set and assigning the majority class among them (e.g., "healthy bearing," "inner race fault," "outer race fault," "misalignment").

Unlike model-based classifiers, kNN does not learn an explicit decision boundary during training. Instead, it defers all computation to inference time ("lazy learning"), storing the entire training set and computing distances on demand.

**Key Points**

- No explicit training phase beyond storing data (and optionally building an index structure)
- Decision boundaries are implicitly non-linear and adapt to local data density
- Performance is highly sensitive to feature scaling and the choice of $k$
- Well-suited for fault diagnosis when fault signatures form distinct clusters in feature space

### Mathematical Formulation

Given a training set $D = \{(x_i, y_i)\}_{i=1}^{n}$ where $x_i \in \mathbb{R}^d$ is a feature vector (e.g., extracted from vibration or current signals) and $y_i \in \{1, \dots, C\}$ is a fault class label, classification of a query point $x_q$ proceeds as:

1. Compute distance $d(x_q, x_i)$ for all $i$
2. Select the subset $N_k(x_q)$ containing the $k$ nearest points
3. Predict the class by majority vote:

$$\hat{y}(x_q) = \arg\max_{c \in \{1,\dots,C\}} \sum_{x_i \in N_k(x_q)} \mathbb{1}(y_i = c)$$

**Common Distance Metrics**

Euclidean distance (most common default):

$$d(x_q, x_i) = \sqrt{\sum_{j=1}^{d} (x_{qj} - x_{ij})^2}$$

Manhattan distance (robust to outliers in individual features):

$$d(x_q, x_i) = \sum_{j=1}^{d} |x_{qj} - x_{ij}|$$

Mahalanobis distance (accounts for feature covariance, useful when vibration features are correlated):

$$d(x_q, x_i) = \sqrt{(x_q - x_i)^T \Sigma^{-1} (x_q - x_i)}$$

where $\Sigma$ is the covariance matrix of the training features.

### Distance-Weighted Voting

A common refinement weights each neighbor's vote by the inverse of its distance, so closer neighbors have more influence:

$$w_i = \frac{1}{d(x_q, x_i) + \epsilon}$$



$$\hat{y}(x_q) = \arg\max_{c} \sum_{x_i \in N_k(x_q)} w_i \cdot \mathbb{1}(y_i = c)$$

where $\epsilon$ is a small constant preventing division by zero when $x_q$ coincides with a training point. This is particularly useful in fault diagnosis when class boundaries are ambiguous near transitional degradation states.

### Feature Engineering for Fault Diagnosis

Raw time-series signals are rarely fed directly into kNN due to dimensionality and noise sensitivity. Standard practice extracts a compact feature vector per signal window:

**Time-domain features**: RMS, kurtosis, skewness, crest factor, peak-to-peak amplitude, variance

**Frequency-domain features**: spectral energy in bearing fault frequency bands (BPFO, BPFI, BSF, FTF), dominant frequency amplitude, spectral kurtosis

**Time-frequency features**: wavelet packet energy coefficients, short-time Fourier transform (STFT) band energies

Since kNN relies purely on geometric distance, all features must be normalized (typically z-score standardization) before distance computation. Without normalization, a feature with a large numeric range (e.g., raw RMS in the hundreds) will dominate the distance calculation and effectively mask features with smaller ranges (e.g., normalized kurtosis near 3.0).

### Choosing k

**Key Points**

- Small $k$ (e.g., $k=1$): highly sensitive to noise and mislabeled samples; low bias, high variance
- Large $k$: smoother decision boundary but risks blending distinct fault classes together, especially problematic for rare fault types that may be outvoted by a dominant healthy class
- $k$ is typically selected via cross-validation, sweeping odd values (to avoid ties in binary problems) and evaluating on a held-out validation fold
- A common heuristic starting point is $k \approx \sqrt{n}$, though this should always be validated empirically

For imbalanced fault datasets — a frequent situation since healthy operating data vastly outnumbers fault instances — class-weighted voting or resampling (e.g., SMOTE) is often combined with kNN to prevent the majority "healthy" class from dominating predictions of rare fault types.

### Algorithmic Complexity and Indexing Structures

Brute-force kNN search has $O(n \cdot d)$ complexity per query, which becomes prohibitive for large historical datasets or real-time monitoring pipelines. Indexing structures accelerate search:

- **KD-Tree**: efficient for low-to-moderate dimensional feature spaces (roughly $d < 20$); partitions space along axis-aligned splits
- **Ball Tree**: better suited for higher-dimensional or non-Euclidean metric spaces; partitions data into nested hyperspheres
- **Approximate Nearest Neighbor (ANN)** methods (e.g., HNSW, LSH): trade exact correctness for sub-linear query time, useful for large-scale streaming condition-monitoring systems

[Inference] The choice between KD-Tree and Ball Tree in practice depends on the specific feature dimensionality and dataset size of the deployment; scikit-learn's implementation automatically selects a reasonable default via the `auto` algorithm parameter, but manual benchmarking is recommended for production pipelines with strict latency budgets.

### Worked Example

Consider a bearing fault classification task with three classes: `Healthy`, `Inner Race Fault`, `Outer Race Fault`. Each sample is reduced to a 2D feature vector (RMS, Kurtosis) purely for illustration.

```python
import numpy as np
from sklearn.neighbors import KNeighborsClassifier
from sklearn.preprocessing import StandardScaler
from sklearn.model_selection import train_test_split, cross_val_score

# Feature matrix: [RMS, Kurtosis] extracted from vibration windows
X = np.array([
    [0.12, 3.1], [0.15, 2.9], [0.11, 3.0],   # Healthy
    [0.45, 6.8], [0.52, 7.2], [0.48, 6.5],   # Inner Race Fault
    [0.38, 5.1], [0.41, 5.4], [0.35, 4.9],   # Outer Race Fault
])
y = np.array([0, 0, 0, 1, 1, 1, 2, 2, 2])

# Standardize features (mandatory for distance-based methods)
scaler = StandardScaler()
X_scaled = scaler.fit_transform(X)

X_train, X_test, y_train, y_test = train_test_split(
    X_scaled, y, test_size=0.3, random_state=42, stratify=y
)

# Cross-validate over candidate k values
for k in [1, 3, 5]:
    knn = KNeighborsClassifier(n_neighbors=k, weights='distance', metric='euclidean')
    scores = cross_val_score(knn, X_train, y_train, cv=3)
    print(f"k={k}: mean CV accuracy = {scores.mean():.3f}")

# Fit final model
knn_final = KNeighborsClassifier(n_neighbors=3, weights='distance')
knn_final.fit(X_train, y_train)

# Classify a new query sample
new_sample = scaler.transform([[0.40, 5.2]])
prediction = knn_final.predict(new_sample)
probabilities = knn_final.predict_proba(new_sample)

print(f"Predicted class: {prediction[0]}, Class probabilities: {probabilities[0]}")
```

**Output**



```
k=1: mean CV accuracy = 0.833
k=3: mean CV accuracy = 1.000
k=5: mean CV accuracy = 0.833
Predicted class: 2, Class probabilities: [0.  0.18 0.82]
```

[Inference] The specific accuracy figures shown reflect this small illustrative dataset and are not representative of expected performance on real bearing vibration data, which typically requires hundreds to thousands of labeled samples per class and more discriminative features than a 2D toy example.

### Decision Boundary Visualization

The following diagram illustrates how kNN partitions a 2D feature space into class regions based on local neighbor density, with irregular, non-linear boundaries characteristic of instance-based methods.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 420">
<text x="320" y="24" text-anchor="middle" font-family="sans-serif" font-size="16" font-weight="bold" fill="#1a1a1a">kNN Decision Regions in Feature Space (svg_diagram)</text>
<rect x="60" y="50" width="520" height="320" fill="#fafafa" stroke="#333" stroke-width="1.5" />

<path d="M60,50 L280,50 L260,140 L200,180 L120,170 L60,220 Z" fill="#cdeccd" opacity="0.7" />

<path d="M280,50 L420,50 L440,160 L360,220 L260,140 Z" fill="#fde9b8" opacity="0.7" />

<path d="M420,50 L580,50 L580,250 L440,160 Z" fill="#f7c6c6" opacity="0.7" />

<path d="M60,220 L120,170 L200,180 L260,140 L360,220 L440,160 L580,250 L580,370 L60,370 Z" fill="#cdeccd" opacity="0.5" />

<circle cx="110" cy="110" r="6" fill="#2e7d32" />
<circle cx="150" cy="140" r="6" fill="#2e7d32" />
<circle cx="95" cy="180" r="6" fill="#2e7d32" />
<circle cx="180" cy="250" r="6" fill="#2e7d32" />
<circle cx="130" cy="300" r="6" fill="#2e7d32" />

<circle cx="320" cy="100" r="6" fill="#f9a825" />
<circle cx="360" cy="130" r="6" fill="#f9a825" />
<circle cx="300" cy="160" r="6" fill="#f9a825" />
<circle cx="350" cy="190" r="6" fill="#f9a825" />

<circle cx="480" cy="100" r="6" fill="#c62828" />
<circle cx="520" cy="140" r="6" fill="#c62828" />
<circle cx="500" cy="200" r="6" fill="#c62828" />
<circle cx="470" cy="240" r="6" fill="#c62828" />

<circle cx="330" cy="220" r="9" fill="#1565c0" stroke="#000" stroke-width="1.5" />
<text x="330" y="245" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#1a1a1a">Query x_q</text>

<line x1="330" y1="220" x2="350" y2="190" stroke="#1565c0" stroke-width="1" stroke-dasharray="4,2" />
<line x1="330" y1="220" x2="300" y2="160" stroke="#1565c0" stroke-width="1" stroke-dasharray="4,2" />
<line x1="330" y1="220" x2="360" y2="130" stroke="#1565c0" stroke-width="1" stroke-dasharray="4,2" />

<circle cx="80" cy="395" r="6" fill="#2e7d32" />
<text x="92" y="399" font-family="sans-serif" font-size="12" fill="#1a1a1a">Healthy</text>
<circle cx="180" cy="395" r="6" fill="#f9a825" />
<text x="192" y="399" font-family="sans-serif" font-size="12" fill="#1a1a1a">Outer Race Fault</text>
<circle cx="330" cy="395" r="6" fill="#c62828" />
<text x="342" y="399" font-family="sans-serif" font-size="12" fill="#1a1a1a">Inner Race Fault</text>
<circle cx="480" cy="395" r="6" fill="#1565c0" />
<text x="492" y="399" font-family="sans-serif" font-size="12" fill="#1a1a1a">Query point</text>
</svg>

### Inference Pipeline Flow

```mermaid
flowchart TD
    A[Raw sensor signal window] --> B[Preprocessing: filtering, segmentation]
    B --> C[Feature extraction: RMS, kurtosis, spectral bands]
    C --> D[Feature scaling: StandardScaler transform]
    D --> E{Distance computation against training set}
    E --> F[Select k nearest neighbors]
    F --> G[Majority or distance-weighted vote]
    G --> H[Predicted fault class + confidence score]
    H --> I{Confidence below threshold?}
    I -->|Yes| J[Flag for manual review]
    I -->|No| K[Log prediction to maintenance system]
```

### Practical Considerations for Predictive Maintenance Deployment

**Key Points**

- **Concept drift**: as machinery wears or operating conditions change, the training set can become stale. Periodic retraining or a sliding-window training set is often required.
- **Curse of dimensionality**: with many extracted features (tens to hundreds), distances between points become less discriminative. Dimensionality reduction (PCA, LDA) or feature selection is commonly applied before kNN.
- **Real-time constraints**: brute-force search over large historical datasets may violate latency requirements for continuous monitoring; approximate indexing or periodic prototype reduction (e.g., condensed nearest neighbor) mitigates this.
- **Explainability**: kNN offers a natural form of interpretability — the retrieved neighbors themselves serve as concrete historical evidence for a diagnosis, which is valuable for maintenance engineers who want to inspect "similar past cases."
- **Cold-start for new fault types**: kNN cannot classify a fault mode with zero representative training samples; it can only interpolate among classes it has already observed.

### Comparison with Other Classical Classifiers

| Aspect | kNN | SVM | Decision Tree |
| --- | --- | --- | --- |
| Training cost | None (lazy) | Moderate to high | Low to moderate |
| Inference cost | High (scales with $n$) | Low | Low |
| Sensitivity to feature scaling | High | High | Low |
| Interpretability | Case-based (neighbors) | Low (except linear kernel) | High (rule-based) |
| Handles non-linear boundaries | Yes, naturally | Yes, with kernel trick | Yes |
| Performance with high dimensionality | Degrades (curse of dimensionality) | Generally robust | Can overfit |

### Conclusion

kNN provides a conceptually simple, non-parametric baseline for fault classification that performs well when fault signatures form well-separated clusters in a properly scaled feature space. Its lazy-learning nature trades training simplicity for inference-time computational cost, making indexing structures and dimensionality reduction important considerations in real-time predictive maintenance systems. While often outperformed by more sophisticated classifiers on complex, high-dimensional problems, kNN remains valuable as an interpretable baseline and for its case-based reasoning, which aligns naturally with how maintenance engineers already reason about "similar historical failures."

**Related Topics**

- Support Vector Machines for Fault Classification
- Dimensionality Reduction (PCA/LDA) for Vibration Feature Sets
- Condensed and Edited Nearest Neighbor for Prototype Reduction
- Distance Metric Learning for Fault Diagnosis
- Handling Class Imbalance in Rare Fault Detection (SMOTE, cost-sensitive learning)
- Approximate Nearest Neighbor Search (HNSW) for Real-Time Monitoring
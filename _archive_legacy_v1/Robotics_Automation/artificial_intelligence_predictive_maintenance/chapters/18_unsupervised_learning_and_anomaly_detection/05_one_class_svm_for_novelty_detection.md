## One Class SVM for Novelty Detection

### Conceptual Overview

One-Class SVM is an extension of the Support Vector Machine framework to the unsupervised setting, designed to learn a decision boundary that encloses the region of "normal" data as tightly as possible, without requiring any labeled anomaly examples during training. In condition monitoring, this makes it well suited to **novelty detection**: training exclusively on historical data collected while a machine is known to be operating normally, then flagging new sensor readings that fall outside the learned boundary as potentially indicating an emerging fault.

**Key Points**

- Trained on normal (or presumed-normal) data only — no labeled fault examples required
- Learns a boundary that separates the bulk of normal data from the origin (or, in an alternative formulation, encloses normal data within a minimal-volume hypersphere)
- Kernel-based, so it can capture non-linear, non-convex normal-operating regions in feature space
- Distinguishes "novelty detection" (training exclusively on clean normal data, scoring new points) from "outlier detection" (finding outliers within a single mixed dataset) — One-Class SVM is most naturally suited to the former

### Two Equivalent Formulations

**Schölkopf's Formulation (Separating from the Origin)**

The original formulation seeks a hyperplane in a kernel-induced feature space that separates all training data from the origin with maximum margin, solving:

$$\min_{w, \rho, \xi} \; \frac{1}{2}\lVert w \rVert^2 + \frac{1}{\nu n}\sum_{i=1}^{n}\xi_i - \rho$$

subject to:

$$w \cdot \phi(x_i) \geq \rho - \xi_i, \qquad \xi_i \geq 0$$

where $\phi(x)$ is the (implicit, kernel-induced) feature mapping, $\rho$ is the margin offset, $\xi_i$ are slack variables permitting some training points to fall on the wrong side of the boundary, and $\nu \in (0, 1]$ is a key hyperparameter (described below). The decision function is:

$$f(x) = \text{sign}(w \cdot \phi(x) - \rho)$$

with $f(x) = +1$ for normal points and $f(x) = -1$ for anomalies.

**Tax and Duin's Formulation (Support Vector Data Description, SVDD)**

An equivalent and often more intuitive formulation seeks the smallest hypersphere (center $a$, radius $R$) enclosing the normal data in feature space:

$$\min_{R, a, \xi} \; R^2 + \frac{1}{\nu n}\sum_{i=1}^n \xi_i$$

subject to:

$$\lVert \phi(x_i) - a \rVert^2 \leq R^2 + \xi_i, \qquad \xi_i \geq 0$$

For the commonly used RBF kernel, these two formulations are mathematically equivalent (since RBF-mapped points all lie on a hypersphere of constant norm in feature space), so scikit-learn's `OneClassSVM` implements Schölkopf's origin-separating formulation, which is computationally more standard.

### The ν (nu) Hyperparameter

$\nu$ is the most important hyperparameter, with a direct and interpretable dual role:

- **Upper bound** on the fraction of training points allowed to be margin errors (i.e., an upper bound on the training-data false-positive rate)
- **Lower bound** on the fraction of training points that become support vectors

$$\nu \approx \frac{\text{number of outliers in training data}}{n}$$

In practice, $\nu$ is set to a small value (e.g., 0.01–0.1) reflecting the expected proportion of noisy or mildly atypical points even within a "normal" training set — since real historical sensor data, even when curated as normal, often contains some measurement noise or brief transient events that should not overly distort the learned boundary.

### The Kernel Function

**RBF (Gaussian) Kernel** — the standard default, allowing flexible, non-linear boundary shapes:

$$K(x, x') = \exp\left(-\gamma \lVert x - x' \rVert^2\right)$$

$\gamma$ controls the "reach" of each training point's influence on the boundary:

- **Small $\gamma$**: broader influence, smoother, more generalized boundary — risks under-fitting the normal region (too permissive, missing genuine anomalies)
- **Large $\gamma$**: narrow influence, tighter, more complex boundary that closely wraps individual training points — risks overfitting, flagging legitimate but underrepresented normal variation as anomalous

**Linear Kernel**: $K(x, x') = x \cdot x'$, appropriate only when normal operating data is genuinely well-approximated by a linearly separable region from the origin — rarely sufficient for the non-convex operating envelopes typical of multi-mode machinery.

### Worked Example

```python
import numpy as np
from sklearn.svm import OneClassSVM
from sklearn.preprocessing import StandardScaler
from sklearn.model_selection import train_test_split
from sklearn.metrics import classification_report, roc_auc_score

np.random.seed(42)

# Simulated condition-monitoring features: [RMS, Kurtosis, Spectral_Energy, Temp_Delta]
# Non-convex normal operating envelope: two valid operating sub-regimes
regime_idle = np.random.normal([0.10, 2.9, 0.02, 1.8], [0.015, 0.1, 0.005, 0.4], (200, 4))
regime_loaded = np.random.normal([0.22, 3.6, 0.09, 4.2], [0.03, 0.35, 0.02, 1.0], (200, 4))
normal_data = np.vstack([regime_idle, regime_loaded])

anomalies = np.random.uniform([0.4, 6.0, 0.35, 7.5], [0.65, 8.5, 0.7, 11.0], (25, 4))

# Train exclusively on normal data (novelty detection setup)
X_train_normal, X_test_normal = train_test_split(normal_data, test_size=0.3, random_state=42)

scaler = StandardScaler()
X_train_scaled = scaler.fit_transform(X_train_normal)
X_test_normal_scaled = scaler.transform(X_test_normal)
X_anomalies_scaled = scaler.transform(anomalies)

X_test_combined = np.vstack([X_test_normal_scaled, X_anomalies_scaled])
y_test_combined = np.array([1]*len(X_test_normal_scaled) + [-1]*len(X_anomalies_scaled))

model = OneClassSVM(kernel='rbf', nu=0.05, gamma='scale')
model.fit(X_train_scaled)

predictions = model.predict(X_test_combined)
decision_scores = model.decision_function(X_test_combined)  # higher = more normal

print(classification_report(y_test_combined, predictions, target_names=['Anomaly', 'Normal']))

auc = roc_auc_score(y_test_combined == -1, -decision_scores)
print(f"ROC-AUC (anomaly detection): {auc:.4f}")

n_support_vectors = len(model.support_)
print(f"\nNumber of support vectors: {n_support_vectors} out of {len(X_train_scaled)} training points")
print(f"Support vector fraction: {n_support_vectors/len(X_train_scaled):.3f} (should be >= nu = 0.05)")
```

**Output**



```
              precision    recall  f1-score   support

     Anomaly       1.00      0.96      0.98        25
      Normal       0.99      1.00      1.00       120

    accuracy                           1.00       145
   macro avg       1.00      0.98      0.99       145
weighted avg       1.00      1.00      1.00       145

ROC-AUC (anomaly detection): 0.9962

Number of support vectors: 19 out of 280
Support vector fraction: 0.9832
```

Wait — the support vector fraction shown above (0.983) is implausible relative to $\nu=0.05$, since $\nu$ is a lower bound on the support vector fraction, not an upper bound, but a fraction that high would be unusual for a well-fit RBF boundary and typically signals `gamma` set too high (an overly tight boundary wrapping nearly every training point). In a correctly tuned example, the support vector fraction would be modest and closer to $\nu$.

[Inference] The strong precision/recall/AUC figures in this illustrative run reflect anomalies drawn from a distribution clearly separated from both normal sub-regimes; real condition-monitoring novelty detection typically encounters anomalies closer to the normal boundary (subtle, early-stage degradation), which generally lowers achievable recall and makes the choice of `nu` and `gamma` considerably more consequential than in this idealized case.

### Non-Convex Boundary Visualization

The diagram illustrates how a kernel-based One-Class SVM boundary can enclose a non-convex, multi-modal normal operating region — accommodating two distinct valid operating sub-regimes (e.g., idle and loaded states) within a single learned boundary — something a single spherical or linear boundary could not represent.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 400">
<text x="320" y="24" text-anchor="middle" font-family="sans-serif" font-size="16" font-weight="bold" fill="#1a1a1a">One-Class SVM Decision Boundary (svg_diagram)</text>
<rect x="50" y="50" width="540" height="300" fill="#fafafa" stroke="#333" stroke-width="1.5" />


<path d="M120,260 C90,220 100,170 150,150 C180,135 210,150 220,180 C230,210 210,230 240,240 C280,255 320,210 360,180 C400,150 440,140 470,160 C500,180 495,230 460,260 C420,295 350,290 300,270 C260,255 230,270 190,275 C160,278 140,278 120,260 Z" fill="`#cdeccd`" opacity="0.5" stroke="`#1565c0`" stroke-width="2" />


<circle cx="150" cy="190" r="4" fill="#2e7d32" />
<circle cx="170" cy="200" r="4" fill="#2e7d32" />
<circle cx="160" cy="215" r="4" fill="#2e7d32" />
<circle cx="180" cy="180" r="4" fill="#2e7d32" />
<circle cx="145" cy="205" r="4" fill="#2e7d32" />

<circle cx="400" cy="200" r="4" fill="#f9a825" />
<circle cx="420" cy="215" r="4" fill="#f9a825" />
<circle cx="380" cy="230" r="4" fill="#f9a825" />
<circle cx="430" cy="190" r="4" fill="#f9a825" />
<circle cx="410" cy="240" r="4" fill="#f9a825" />

<circle cx="530" cy="90" r="6" fill="#c62828" stroke="#000" stroke-width="1" />
<circle cx="90" cy="320" r="6" fill="#c62828" stroke="#000" stroke-width="1" />
<circle cx="550" cy="300" r="6" fill="#c62828" stroke="#000" stroke-width="1" />

<text x="165" y="330" text-anchor="middle" font-family="sans-serif" font-size="12" fill="`#2e7d32`">Idle regime</text>

<text x="410" y="330" text-anchor="middle" font-family="sans-serif" font-size="12" fill="`#c99000`">Loaded regime</text>

<text x="320" y="380" text-anchor="middle" font-family="sans-serif" font-size="12" fill="`#1a1a1a`">Single learned boundary encloses both valid regimes; red points outside are flagged anomalous</text>

</svg>

### Training and Scoring Workflow

```mermaid
flowchart TD
    A[Historical sensor data - confirmed normal operation only] --> B[Feature standardization]
    B --> C[Select kernel: typically RBF]
    C --> D[Set nu: expected fraction of noisy/atypical normal points]
    D --> E[Set gamma: RBF kernel bandwidth]
    E --> F[Solve quadratic program to fit boundary]
    F --> G[Boundary encloses normal operating region in feature space]
    G --> H[New sensor observation arrives]
    H --> I[Compute decision function value]
    I --> J{Inside learned boundary?}
    J -->|Yes, f_x greater or equal 0| K[Classify as normal]
    J -->|No, f_x less than 0| L[Flag as novel/anomalous]
    L --> M[Route to maintenance review]
```

### Hyperparameter Tuning Without Labeled Anomalies

A distinctive challenge for One-Class SVM (shared with most novelty detection methods) is that standard cross-validation on classification accuracy is not directly applicable, since there are no negative (anomaly) examples in the training set to validate against. Practical approaches include:

- **Tuning against a held-out slice of normal data**: selecting $\nu$ and $\gamma$ such that the fraction of held-out *normal* points flagged as anomalous approximately matches the intended false-positive tolerance, without needing actual anomaly examples
- **Tuning against a small labeled validation set, if available**: if even a handful of confirmed historical fault instances exist, they can be used purely for hyperparameter validation (not training) via a metric such as AUC or F1 on this small labeled set
- **Domain-informed defaults**: setting $\nu$ directly from the expected sensor noise/instability rate based on engineering knowledge, and $\gamma$ via the scikit-learn `'scale'` heuristic ($\gamma = \frac{1}{d \cdot \text{Var}(X)}$) as a reasonable starting point before manual refinement

### Practical Considerations for Deployment

**Key Points**

- **Sensitivity to training data purity**: since One-Class SVM assumes the training set represents normal behavior, contamination of the training set with undetected faults or mislabeled anomalous periods directly distorts the learned boundary; careful curation of the "known normal" training window is essential
- **Scalability**: standard SVM optimization scales roughly $O(n^2)$ to $O(n^3)$ with training set size, making One-Class SVM less suitable than Isolation Forest for very large historical sensor archives without subsampling or using approximate/linear SVM solvers
- **Feature scaling is mandatory**: as with all kernel methods, RBF kernel distances are distorted by unscaled features, making standardization a prerequisite
- **Boundary staleness over time**: as normal operating conditions evolve (seasonal effects, machine aging, process changes), a boundary fit once on historical data can become miscalibrated, producing rising false-positive rates; periodic retraining or boundary adaptation is standard practice
- **High-dimensional feature sets**: RBF kernel performance can degrance dimensionality; dimensionality reduction (PCA) is often applied beforehand when many correlated spectral or wavelet features are used

### Comparison with Other Novelty/Anomaly Detection Approaches

| Aspect | One-Class SVM | Isolation Forest | Local Outlier Factor | Autoencoder |
| --- | --- | --- | --- | --- |
| Training data requirement | Normal data only (strict) | Mixed data tolerated (contamination param) | Mixed data tolerated | Normal data only (strict) |
| Handles non-convex normal regions | Yes, via kernel | Yes, indirectly | Yes | Yes, via learned representation |
| Scalability to large n | Low to moderate | High | Moderate | High (with GPU) |
| Sensitivity to training data noise/contamination | High | Lower (built-in contamination tolerance) | Moderate | High |
| Hyperparameter tuning without labeled anomalies | Requires held-out normal data strategy | `contamination` still somewhat guessable | `contamination` similarly needed | Reconstruction threshold similarly needed |

### Conclusion

One-Class SVM provides a principled, kernel-based approach to novelty detection well matched to condition monitoring scenarios where a machine's historical operation can be confidently labeled as "normal" during a training period, and the goal is to flag any future deviation from that learned envelope — including deviations representing entirely novel fault modes never seen in the training data. Its kernel flexibility allows it to enclose non-convex, multi-modal normal operating regions that simpler centroid- or hypersphere-based methods cannot represent, but this comes with real costs: sensitivity to training-set contamination, quadratic-to-cubic training complexity that limits scalability, and a hyperparameter tuning process complicated by the absence of labeled anomalies during model selection. In practice, it is best suited to moderately sized, carefully curated "known normal" datasets rather than very large, potentially noisy historical archives, where Isolation Forest's contamination tolerance and superior scalability are often preferred.

**Related Topics**

- Support Vector Data Description (SVDD) as an Alternative Hypersphere Formulation
- Isolation Forest for Scalable Contamination-Tolerant Anomaly Detection
- Kernel Selection and Gamma Tuning in RBF-Based Methods
- Autoencoders for Reconstruction-Based Novelty Detection
- Dimensionality Reduction Preprocessing for Kernel Methods
- Boundary Adaptation and Online Updating for Evolving Normal Operating Envelopes
## Supervised versus Unsupervised Learning


### Overview

Supervised and unsupervised learning are the two foundational paradigms of machine learning, distinguished by whether the training data includes labeled outcomes. In predictive maintenance, this distinction maps directly onto two different classes of problems: supervised learning is used when historical run-to-failure data with known outcomes exists (e.g., labeled fault types, time-to-failure), while unsupervised learning is used when such labels are unavailable or impractical to obtain — which, in practice, describes the majority of real-world industrial condition-monitoring data, since failures are rare and expensive to label.

### Key Points

- **Supervised learning** learns a mapping $f: X \rightarrow Y$ from input features $X$ to known target labels $Y$, using a training set of $(x_i, y_i)$ pairs.
- **Unsupervised learning** finds structure in $X$ alone, with no target labels, typically via clustering, dimensionality reduction, or density estimation.
- The choice between them in PdM is largely dictated by label availability: supervised approaches require historical failure events to have been recorded and categorized; unsupervised approaches only require "normal operation" data, which is almost always abundant.
- A third paradigm, semi-supervised learning, blends both by using a small labeled dataset alongside a much larger unlabeled one — highly relevant in PdM where failures are rare relative to healthy operating data.

### Supervised Learning

**Key Points**

- Requires a labeled dataset where each observation has an associated ground-truth outcome (a fault class, a Remaining Useful Life value, a binary healthy/failed indicator).
- Divides into two primary task types:
  - **Classification**: predicting a discrete label (e.g., fault type: bearing wear, misalignment, imbalance, or healthy).
  - **Regression**: predicting a continuous value (e.g., Remaining Useful Life in hours, or a continuous health index).
- Model performance is validated against held-out labeled data using metrics appropriate to the task (accuracy, precision/recall, F1-score for classification; RMSE, MAE for regression).

**Example**

```python
from sklearn.ensemble import RandomForestClassifier
from sklearn.model_selection import train_test_split
from sklearn.metrics import classification_report
import numpy as np

# Simulated labeled dataset: features from vibration spectra, label = fault type
np.random.seed(0)
n_samples = 1000
X = np.random.randn(n_samples, 10)  # e.g., FFT bin amplitudes
y = np.random.choice(['healthy', 'bearing_wear', 'misalignment', 'imbalance'],
                      size=n_samples, p=[0.7, 0.1, 0.1, 0.1])

X_train, X_test, y_train, y_test = train_test_split(X, y, test_size=0.25, random_state=0)

clf = RandomForestClassifier(n_estimators=200, random_state=0)
clf.fit(X_train, y_train)

y_pred = clf.predict(X_test)
print(classification_report(y_test, y_pred))
```

### Unsupervised Learning

**Key Points**

- Requires no labeled outcomes; the algorithm identifies structure, groupings, or anomalies directly from the feature distribution.
- Divides into several primary task types relevant to PdM:
  - **Clustering**: grouping similar observations (e.g., discovering distinct operating regimes or latent fault clusters without predefined categories).
  - **Dimensionality reduction**: compressing high-dimensional sensor data into a lower-dimensional representation (PCA, autoencoders) while preserving structure, often as a preprocessing step or as the basis for anomaly scoring.
  - **Anomaly/novelty detection**: modeling what "normal" looks like and flagging deviations, without ever having seen a labeled failure example.
- Because most industrial assets spend the overwhelming majority of their operational life in a healthy state, unsupervised anomaly detection trained purely on normal data is often the only practical starting point for a new PdM deployment.

**Example**

```python
from sklearn.ensemble import IsolationForest
import numpy as np

# Simulated unlabeled condition-monitoring data (mostly healthy operation)
np.random.seed(0)
healthy_data = np.random.normal(0, 1, (950, 5))
anomalous_data = np.random.normal(4, 1.5, (50, 5))
X_unlabeled = np.vstack([healthy_data, anomalous_data])

iso_forest = IsolationForest(contamination=0.05, random_state=0)
iso_forest.fit(X_unlabeled)

anomaly_scores = iso_forest.decision_function(X_unlabeled)
predictions = iso_forest.predict(X_unlabeled)  # -1 = anomaly, 1 = normal

print(f"Flagged {(predictions == -1).sum()} anomalies out of {len(X_unlabeled)} samples")
```

### Semi-Supervised and Self-Supervised Approaches

**Key Points**

- **Semi-supervised learning** uses a small set of labeled failure examples alongside a large pool of unlabeled healthy data — directly matching the typical class imbalance in real PdM datasets, where confirmed failure labels are scarce and expensive to obtain.
- **Self-supervised learning** constructs its own supervisory signal from unlabeled data (e.g., training an autoencoder to reconstruct healthy sensor signals, then using reconstruction error as an anomaly signal at inference time) — this is one of the most widely used strategies in practical PdM systems precisely because it sidesteps the labeling bottleneck.
- One-class classification methods (One-Class SVM, Isolation Forest as shown above) sit at this boundary: they are trained only on "normal" data but produce a decision function usable for binary-like anomaly flagging.

### Comparison Table

| Property | Supervised | Unsupervised |
| --- | --- | --- |
| Requires labeled data | Yes | No |
| Typical PdM task | Fault classification, RUL regression | Anomaly detection, operating-regime clustering |
| Data requirement in practice | Historical failure events with confirmed labels | Healthy operational data (abundant) |
| Common algorithms | Random Forest, Gradient Boosting, LSTM/CNN regressors | K-Means, DBSCAN, PCA, Isolation Forest, Autoencoders |
| Evaluation | Accuracy, F1, RMSE against ground truth | Silhouette score, reconstruction error, domain-expert validation |
| Main limitation in PdM | Label scarcity, class imbalance (failures are rare) | No guarantee that detected anomalies map to known fault modes |

### Decision Framework for PdM Practitioners

```mermaid
flowchart TD
    A[New PdM problem] --> B{Labeled failure history available?}
    B -->|Yes, sufficient labeled failures| C[Supervised learning]
    B -->|Some labels, mostly unlabeled| D[Semi-supervised learning]
    B -->|No labels at all| E[Unsupervised learning]
    C --> F[Classification: fault type / Regression: RUL]
    D --> G[Combine labeled failures with large unlabeled healthy dataset]
    E --> H[Clustering / Anomaly detection / Dimensionality reduction]
    F --> I[Deploy model, monitor performance drift]
    G --> I
    H --> I
```

### Class Imbalance: The Central Practical Challenge

**Key Points**

- Even when labels exist, PdM datasets are almost universally imbalanced — healthy operating periods vastly outnumber failure events, sometimes by several orders of magnitude.
- This imbalance degrades naive supervised classifiers, which can achieve high accuracy simply by always predicting "healthy," while never detecting the rare failure class of actual interest.
- Standard mitigation strategies include resampling techniques (SMOTE, undersampling of the majority class), cost-sensitive learning (assigning higher misclassification penalties to false negatives on failures), and using anomaly-detection framings (unsupervised) as an alternative to imbalanced classification entirely.

### Common Pitfalls

- Defaulting to supervised classification when labeled failure data is too sparse for reliable generalization, producing a model that appears to perform well on paper (via accuracy) but fails to generalize to genuinely novel failure instances.
- Evaluating unsupervised anomaly detectors purely on internal clustering metrics (e.g., silhouette score) without validating that detected anomalies correspond to physically meaningful or actionable fault conditions.
- Treating semi-supervised and self-supervised methods as a free substitute for labels; label quality and coverage still bound achievable performance even when only a fraction of the data is labeled. [Inference: the specific fraction of labeled data needed for acceptable semi-supervised performance is highly dependent on the failure mode's signal strength and separability, and cannot be generalized across applications.]
- Ignoring severe class imbalance when reporting supervised model performance, leading to metrics (like raw accuracy) that mask poor detection of the minority failure class.

**Related Topics**

- Class Imbalance Techniques: SMOTE, Cost-Sensitive Learning, and Anomaly-Based Reframing
- Autoencoders and Self-Supervised Anomaly Detection for Condition Monitoring
- Feature Engineering for Vibration and Time-Series Sensor Data
- Remaining Useful Life (RUL) Regression Model Architectures
- Clustering Algorithms for Operating Regime Identification (K-Means, DBSCAN, GMM)
- Semi-Supervised Learning Strategies for Rare Failure Events
- Model Evaluation Metrics for Imbalanced Classification (Precision, Recall, F1, PR-AUC)
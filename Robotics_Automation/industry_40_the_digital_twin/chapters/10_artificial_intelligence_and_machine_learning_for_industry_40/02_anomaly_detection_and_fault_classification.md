## Anomaly Detection and Fault Classification


### Overview

Anomaly detection identifies data points or patterns that deviate from expected normal behavior, while fault classification assigns a specific category or root cause to a detected deviation. In industrial settings these are typically sequential stages: anomaly detection casts a wide net to catch any deviation, and fault classification narrows the result to an actionable diagnosis, since operators generally need to know not just that something is wrong but what specifically is wrong.

```mermaid
flowchart LR
    A[Live Sensor Stream] --> B[Anomaly Detection
Is this deviating from normal?]
    B -->|Anomaly Flagged| C[Fault Classification
What specific fault is this?]
    B -->|Normal| D[Continue Monitoring]
    C --> E[Actionable Alert/Work Order]
```

### Anomaly Detection Approaches

| Approach | Method | Label Requirement | Typical Use |
| --- | --- | --- | --- |
| Statistical thresholding | Control limits, z-score, deadband | None | Simple single-variable monitoring |
| Distance/density-based | k-nearest neighbors, DBSCAN, local outlier factor | None (unsupervised) | Multivariate deviation detection |
| Isolation-based | Isolation forest | None (unsupervised) | High-dimensional anomaly scoring |
| Reconstruction-based | Autoencoders, PCA reconstruction error | None (unsupervised, trained on normal data) | Complex nonlinear sensor relationships |
| Forecasting-based | Compare live value against a forecast model's prediction interval | None (self-supervised on historical data) | Time-series deviation from expected trend |
| Supervised classification | Trained directly on labeled fault/no-fault data | Requires labeled faults | When historical fault labels exist |

### Statistical Process Control Approach

**Key Points**

- Control charts (Shewhart charts, CUSUM, EWMA) establish statistically derived control limits from historical in-control process data
- A point outside the control limits, or a run of points showing a non-random pattern, is flagged as an out-of-control signal warranting investigation
- Well-suited to single-variable or low-dimensional monitoring with a well-established process baseline

**Example**

Shewhart control limits based on the process mean and standard deviation:

$$UCL = \bar{x} + 3\sigma, \quad LCL = \bar{x} - 3\sigma$$

```python
import numpy as np

baseline = historical_df['value']
mean, std = baseline.mean(), baseline.std()
ucl, lcl = mean + 3*std, mean - 3*std

live_df['out_of_control'] = ~live_df['value'].between(lcl, ucl)
```

### Reconstruction-Based Anomaly Detection (Autoencoders)

**Key Points**

- An autoencoder is trained to compress and reconstruct normal-operation sensor data through a bottleneck layer
- When fed anomalous data the model has not learned to represent well, reconstruction error rises sharply, serving as the anomaly signal
- Effective for high-dimensional, nonlinear multivariate sensor relationships that simple statistical thresholds cannot capture

**Example**

```python
import tensorflow as tf
from tensorflow.keras import layers

input_dim = X_train.shape[1]
encoding_dim = 8

autoencoder = tf.keras.Sequential([
    layers.Input(shape=(input_dim,)),
    layers.Dense(16, activation='relu'),
    layers.Dense(encoding_dim, activation='relu'),
    layers.Dense(16, activation='relu'),
    layers.Dense(input_dim, activation='linear')
])
autoencoder.compile(optimizer='adam', loss='mse')
autoencoder.fit(X_train_normal, X_train_normal, epochs=50, batch_size=32)

reconstructed = autoencoder.predict(X_test)
reconstruction_error = np.mean(np.square(X_test - reconstructed), axis=1)
anomaly_flag = reconstruction_error > threshold
```

The reconstruction error threshold is typically set empirically from the error distribution observed on validation data assumed to be normal (e.g., a high percentile of that distribution), and this threshold generally requires periodic re-validation as process conditions drift over time.

```mermaid
flowchart LR
    A[Input: Multivariate
Sensor Vector] --> B[Encoder]
    B --> C[Compressed
Latent Representation]
    C --> D[Decoder]
    D --> E[Reconstructed Output]
    A --> F{Compare}
    E --> F
    F --> G[Reconstruction Error]
    G --> H{Error > Threshold?}
    H -->|Yes| I[Flag Anomaly]
    H -->|No| J[Normal]
```

### Fault Classification

**Key Points**

- Once an anomaly is flagged, fault classification assigns the deviation to a specific, named fault category (e.g., bearing wear, misalignment, imbalance, cavitation)
- Requires labeled historical fault data mapping sensor signatures to confirmed root causes — a supervised learning problem
- Feature engineering commonly draws on domain-specific signal processing: frequency-domain features (FFT peaks at characteristic fault frequencies) are especially informative for rotating equipment
- Multi-class classification models output a probability distribution across known fault categories, allowing ranked diagnostic hypotheses rather than a single binary flag

**Example**

Bearing fault frequencies are physically derived from geometry and rotational speed, making frequency-domain features highly diagnostic:

$$BPFO = \frac{N}{2} f_r \left(1 - \frac{d}{D}\cos\phi\right)$$

where $BPFO$ is the ball pass frequency outer race, $N$ is the number of rolling elements, $f_r$ is the shaft rotational frequency, $d$ is ball diameter, $D$ is pitch diameter, and $\phi$ is the contact angle. A spectral peak at this computed frequency in the vibration signal is a strong diagnostic indicator of an outer-race bearing fault specifically, distinguishing it from other fault types with different characteristic frequencies.

```python
from sklearn.ensemble import RandomForestClassifier

# frequency-domain features extracted from vibration FFT
X = features_df[['bpfo_amplitude', 'bpfi_amplitude', 'bsf_amplitude',
                  'ftf_amplitude', 'overall_rms']]
y = labels_df['fault_type']  # e.g., 'outer_race', 'inner_race', 'ball', 'healthy'

clf = RandomForestClassifier(n_estimators=300, max_depth=10)
clf.fit(X_train, y_train)

fault_probabilities = clf.predict_proba(X_test)
```

### Full Pipeline: Detection to Classification

```mermaid
flowchart TD
    A[Raw Sensor Signal] --> B[Signal Preprocessing
Filtering, FFT]
    B --> C[Feature Extraction
Time and Frequency Domain]
    C --> D[Anomaly Detection Model
Unsupervised]
    D -->|Anomaly| E[Fault Classification Model
Supervised]
    D -->|Normal| F[Continue Monitoring]
    E --> G[Fault Type + Confidence]
    G --> H[Maintenance Work Order/Alert]
    G --> I[Digital Twin State Update]
```

### Handling Class Imbalance in Fault Classification

**Key Points**

- Industrial fault datasets are typically severely imbalanced — healthy operation vastly outnumbers labeled fault instances
- Common mitigation techniques: oversampling the minority class (SMOTE), undersampling the majority class, class-weighted loss functions, and anomaly-detection-first pipelines that reduce the classification problem to a much smaller, pre-filtered candidate set
- Evaluation metrics must account for imbalance: accuracy alone is misleading on imbalanced data, so precision, recall, F1-score, and precision-recall curves are generally preferred over raw accuracy for fault classification tasks

**Example**

```python
from imblearn.over_sampling import SMOTE
from sklearn.metrics import classification_report

smote = SMOTE(random_state=42)
X_resampled, y_resampled = smote.fit_resample(X_train, y_train)

clf.fit(X_resampled, y_resampled)
print(classification_report(y_test, clf.predict(X_test)))
```

### Evaluation Considerations

| Metric | Relevance to Fault Detection |
| --- | --- |
| Precision | Cost of false alarms (unnecessary maintenance dispatch) |
| Recall | Cost of missed faults (unplanned downtime/safety risk) |
| F1-score | Balance between the two when both error types carry meaningful cost |
| False alarm rate | Direct operational cost metric for maintenance teams |
| Detection lead time | How far in advance of failure the fault is flagged, relevant to maintenance planning windows |

The relative weighting of precision versus recall is generally a business/safety decision rather than a purely technical one: missing a safety-critical fault is typically weighted far more heavily than an unnecessary inspection, which is often reflected by tuning the classification threshold to favor recall over precision in high-consequence applications. [Inference: exact threshold trade-offs are application-specific and are typically set in consultation with process and safety engineers rather than derived automatically from the model.]

### Relationship to the Digital Twin

A digital twin frequently hosts both stages as live services consuming its state stream: anomaly detection continuously scores the twin's current state against learned normal baselines, and upon a flagged anomaly, fault classification models run against the same feature set to produce a ranked diagnostic hypothesis, which is then written back into the twin's state as an annotated fault condition rather than a raw numeric deviation. This closes the loop from raw signal to actionable diagnostic context within a single platform.

### Common Pitfalls

- Deploying a fault classifier trained only on a narrow set of historically observed fault types, leaving it unable to recognize novel fault modes (a gap that unsupervised anomaly detection is better suited to cover)
- Evaluating fault classification models on accuracy alone despite severe class imbalance, masking poor minority-class (fault) recall
- Setting reconstruction-error or statistical thresholds once and never revisiting them as the underlying process or equipment condition drifts over time
- Skipping domain-informed feature engineering (e.g., characteristic fault frequencies) in favor of raw time-domain features alone, reducing classification discriminative power for rotating equipment faults

**Related Topics**

- Frequency-domain signal processing and characteristic fault frequencies
- Autoencoder architectures for industrial anomaly detection
- SMOTE and class imbalance handling techniques
- Precision-recall trade-offs in safety-critical fault detection
- Digital twin state annotation with diagnostic outputs
- Statistical process control and control chart methods
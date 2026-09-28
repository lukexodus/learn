## Feature Scaling and Normalization

### Overview

Feature scaling and normalization refer to a set of preprocessing techniques that transform numeric features onto a common, comparable scale before model training. Many machine learning algorithms are sensitive to the relative magnitude of input features, and predictive maintenance datasets routinely combine features with wildly different natural scales in the same model — vibration RMS in mm/s, temperature in °C, current draw in Amps, and pressure in kPa — making scaling a near-universal prerequisite step in the PdM feature pipeline.

### Key Points

- **Scaling** (or **normalization**, terms often used interchangeably though with some technical distinctions) rescales feature values into a defined range or distribution without changing the underlying relationships between observations.
- The two most common techniques are **Min-Max scaling** (rescaling to a fixed range, typically [0,1]) and **Standardization/Z-score scaling** (rescaling to zero mean and unit variance).
- Distance-based algorithms (k-NN, k-Means, SVM), gradient-descent-optimized models (neural networks, logistic regression), and regularized linear models (Ridge, Lasso) all require scaled features to function correctly or efficiently.
- Tree-based models (Decision Trees, Random Forest, Gradient Boosting) are a notable exception: they split on feature thresholds independently per feature and are invariant to monotonic scaling, so scaling is not required for them.
- Scaling parameters must be fit only on training data and then applied to validation/test data — fitting on the full dataset is a common and consequential data leakage error.

### Min-Max Scaling

**Key Points**

- Rescales each feature linearly to a fixed target range, typically $[0, 1]$:

$$x' = \frac{x - x_{\min}}{x_{\max} - x_{\min}}$$

- Preserves the original distribution's shape (including skewness) but compresses all values into a bounded range.
- Highly sensitive to outliers: a single extreme value in the training data compresses the rest of the distribution into a narrow sub-range of $[0,1]$, which is a significant risk in raw sensor data prone to occasional spikes or glitches.
- Commonly preferred when a bounded input range is specifically required, such as for certain neural network activation functions or when features represent naturally bounded quantities (e.g., percentages, normalized health indices).

### Standardization (Z-Score Scaling)

**Key Points**

- Rescales each feature to have zero mean and unit variance:

$$x' = \frac{x - \mu}{\sigma}$$

where $\mu$ and $\sigma$ are the feature's mean and standard deviation, estimated from the training set.

- Does not bound values to a fixed range; instead, the resulting distribution retains its original shape but is centered and scaled.
- Generally more robust to outliers than Min-Max scaling, though still influenced by them through the mean and standard deviation estimates.
- The standard default choice for algorithms assuming approximately Normally distributed features (many linear models, PCA, LDA) and for gradient-descent-based optimization, since it tends to produce a more favorable, better-conditioned optimization landscape.

**Example**

```python
from sklearn.preprocessing import MinMaxScaler, StandardScaler, RobustScaler
from sklearn.model_selection import train_test_split
import numpy as np

np.random.seed(0)
# Simulated PdM features on very different natural scales
n_samples = 300
vibration_rms = np.random.normal(2.0, 0.4, n_samples)        # mm/s
temperature = np.random.normal(65, 8, n_samples)              # degrees C
current_draw = np.random.normal(12.5, 1.2, n_samples)         # Amps
current_draw[5] = 45.0  # inject an outlier/sensor glitch

X = np.column_stack([vibration_rms, temperature, current_draw])
X_train, X_test = train_test_split(X, test_size=0.3, random_state=0)

# CRITICAL: fit scaler on training data only, then transform both sets
standard_scaler = StandardScaler().fit(X_train)
X_train_std = standard_scaler.transform(X_train)
X_test_std = standard_scaler.transform(X_test)

minmax_scaler = MinMaxScaler().fit(X_train)
X_train_mm = minmax_scaler.transform(X_train)

robust_scaler = RobustScaler().fit(X_train)  # median/IQR-based, resistant to the outlier
X_train_robust = robust_scaler.transform(X_train)

print(f"Standardized feature means (~0): {X_train_std.mean(axis=0).round(3)}")
print(f"Min-Max feature range: [{X_train_mm.min():.2f}, {X_train_mm.max():.2f}]")
```

### Robust Scaling

**Key Points**

- Uses the median and Interquartile Range (IQR) instead of the mean and standard deviation:

$$x' = \frac{x - \text{median}(x)}{\text{IQR}(x)}$$

- Substantially more resistant to outliers than either Min-Max or standard Z-score scaling, since the median and IQR are themselves robust statistics.
- Particularly well-suited to raw industrial sensor data, which frequently contains occasional spikes, dropouts, or glitches that would otherwise distort mean- or range-based scaling parameters.

### Scaling Method Comparison

| Method | Formula Basis | Bounded Output | Outlier Sensitivity | Typical PdM Use |
| --- | --- | --- | --- | --- |
| Min-Max | min, max | Yes, e.g. [0,1] | High | Neural net inputs, bounded health indices |
| Standardization (Z-score) | mean, std dev | No | Moderate | Linear models, PCA, general default |
| Robust Scaling | median, IQR | No | Low | Raw sensor data with spikes/glitches |
| Log transform | — | No | Reduces right-skew impact | Highly skewed features (e.g., particle counts, defect counts) |

### Algorithm Sensitivity to Feature Scale

**Key Points**

- **Distance-based algorithms** (k-Nearest Neighbors, k-Means clustering, SVM with RBF kernel) compute distances directly from raw feature values; an unscaled feature with a naturally larger numeric range will dominate the distance calculation regardless of its actual predictive relevance.
- **Gradient-descent-optimized models** (neural networks, logistic regression via gradient descent) converge more reliably and efficiently on scaled features, since unscaled features with vastly different ranges produce an ill-conditioned, elongated loss surface that slows convergence.
- **Regularized linear models** (Ridge, Lasso) apply their penalty uniformly to coefficient magnitudes; without scaling, a feature's natural scale — not its true importance — determines how much its coefficient is penalized.
- **Tree-based models** (Decision Trees, Random Forest, Gradient Boosting/XGBoost) split on individual feature thresholds and are mathematically invariant to any monotonic transformation of a single feature, so scaling provides no benefit for these models specifically.

### Scaling and the Cross-Validation / Deployment Pipeline

**Key Points**

- Scaling parameters ($\mu$, $\sigma$, min, max, median, IQR) must be computed exclusively from the training fold within each cross-validation split, and only then applied to transform the corresponding validation fold — fitting the scaler on the combined dataset before splitting leaks information about the validation set's distribution into training.
- At deployment, the exact scaling parameters learned during training must be persisted and applied identically to new incoming sensor data; recomputing scaling parameters on new deployment data (rather than reusing the training-derived parameters) silently changes the meaning of the model's inputs and will degrade or invalidate predictions.
- Scikit-learn's `Pipeline` construct (chaining a scaler and a model together) is the standard mechanism to ensure this fit-on-train-only discipline is automatically respected across cross-validation folds.

**Example**

```python
from sklearn.pipeline import Pipeline
from sklearn.preprocessing import StandardScaler
from sklearn.linear_model import LogisticRegression
from sklearn.model_selection import cross_val_score

# Pipeline ensures the scaler is refit on each CV fold's training portion only
pipeline = Pipeline([
    ("scaler", StandardScaler()),
    ("classifier", LogisticRegression(class_weight="balanced")),
])

scores = cross_val_score(pipeline, X, (current_draw > 13.5).astype(int), cv=5, scoring="f1")
print(f"CV F1 scores: {scores.round(3)}")
```

### Preprocessing Decision Workflow

```mermaid
flowchart TD
    A[Raw multi-sensor features] --> B{Model family requires scaling?}
    B -->|Tree-based: RF, GBM, XGBoost| C[Scaling not required]
    B -->|Distance-based, gradient-based, or regularized linear| D{Outliers/glitches present?}
    D -->|Yes, significant outliers| E[Robust Scaling]
    D -->|No, clean distribution| F{Bounded range required?}
    F -->|Yes| G[Min-Max Scaling]
    F -->|No| H[Standardization]
    E --> I[Fit scaler on training fold only]
    G --> I
    H --> I
    I --> J[Apply identical transform to validation/test/deployment data]
```

### Common Pitfalls

- Fitting a scaler on the entire dataset (including validation or test data) before splitting, leaking test-set distributional information into the training process and inflating reported performance.
- Applying Min-Max scaling to raw sensor data containing occasional glitches or outliers without first addressing them, causing the bulk of legitimate readings to be compressed into a narrow sub-range.
- Neglecting to persist and reuse training-derived scaling parameters at deployment time, instead recomputing scaling statistics on new production data, which silently redefines the model's input space.
- Scaling features before tree-based models under the mistaken assumption that all ML algorithms require it, adding unnecessary preprocessing complexity with no benefit for that model family.

**Related Topics**

- Feature Engineering for Vibration and Time-Series Sensor Data
- Regularization Techniques
- Cross Validation and Model Selection
- Principal Component Analysis and Dimensionality Reduction
- Data Leakage Detection and Prevention in ML Pipelines
- Outlier Detection and Sensor Glitch Handling
- Handling Missing and Irregularly Sampled Sensor Data
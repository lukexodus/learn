## Support Vector Machines for Condition Monitoring

### Overview

Support Vector Machines (SVMs) are a margin-maximizing classification (and regression) method that remains one of the most consistently competitive classical algorithms for condition monitoring, particularly on the moderate-sized, high-dimensional, engineered feature sets typical of vibration- and acoustic-based fault diagnosis — the same feature families introduced under Feature Engineering for Multivariate Sensor Data and validated on benchmarks such as the Case Western Reserve Bearing Dataset. Unlike Decision Trees and Random Forests for Fault Classification, which partition the feature space through axis-aligned splits, SVMs find a decision boundary defined by maximizing the geometric margin between classes, giving them a distinct set of strengths (robustness in high-dimensional, small-sample regimes) and limitations (sensitivity to kernel/hyperparameter choice, weaker native multi-class support).

### Role in the Pipeline

```mermaid
flowchart LR
    A[Engineered Feature Vector per Window/Cut] --> B[Feature Scaling: Standardization Required]
    B --> C[SVM Classifier / One-Class SVM]
    C --> D[Predicted Fault Class or Anomaly Flag]
    D --> E[Maintenance Decision / Alarm Triggering]
```

### The Maximum-Margin Classifier

For linearly separable two-class data, an SVM finds the hyperplane $w^\top x + b = 0$ that maximizes the margin — the distance between the hyperplane and the nearest training points of either class (the support vectors) — by solving:

$$\min_{w, b} \frac{1}{2}\|w\|^2 \quad \text{subject to} \quad y_i(w^\top x_i + b) \geq 1 \ \forall i$$

where $y_i \in \{-1, +1\}$ are the class labels. Maximizing the margin (equivalently, minimizing $\|w\|$) is motivated by generalization theory: a wider margin between classes corresponds to a decision boundary less sensitive to small perturbations in the training data, a property particularly valuable given the noisy, overlapping feature distributions typical of vibration-derived fault features near class boundaries, as previously noted under Data Distribution Analysis for Sensor Streams.

```mermaid
flowchart TD
    A["Feature space with two classes (e.g. Normal vs Faulty)"] --> B["Candidate separating hyperplanes"]
    B --> C["Select hyperplane maximizing margin to nearest points of each class"]
    C --> D["Support vectors: points lying exactly on the margin boundary"]
    D --> E["Only support vectors determine the final decision boundary"]
```

### Soft-Margin SVM for Non-Separable Data

Real condition-monitoring feature sets are rarely perfectly linearly separable, given overlapping fault-severity distributions and measurement noise. The soft-margin formulation introduces slack variables $\xi_i \geq 0$ permitting margin violations, penalized by a regularization parameter $C$:

$$\min_{w, b, \xi} \frac{1}{2}\|w\|^2 + C\sum_{i=1}^{N} \xi_i \quad \text{subject to} \quad y_i(w^\top x_i + b) \geq 1 - \xi_i, \ \xi_i \geq 0$$

**Key Points**

- A large $C$ heavily penalizes margin violations, producing a narrower margin that fits training data more closely (higher variance, greater overfitting risk).
- A small $C$ tolerates more margin violations, producing a wider margin with greater tolerance for training-set misclassification (higher bias, better generalization on noisy data) — directly analogous to the regularization-strength trade-off ($\lambda$ in LASSO) introduced under Automated Feature Selection Methods.
- $C$ is a standard hyperparameter requiring cross-validated tuning, typically via grid or randomized search over a logarithmic range.

### The Kernel Trick for Nonlinear Decision Boundaries

Condition-monitoring fault classes frequently are not linearly separable in the raw engineered feature space (a fault-severity progression often traces a curved, non-linear boundary in feature space). The kernel trick implicitly maps input features into a higher-dimensional space where a linear separator corresponds to a nonlinear boundary in the original space, without ever explicitly computing the high-dimensional mapping, by replacing the dot product $x_i^\top x_j$ with a kernel function $\kappa(x_i, x_j)$:

```mermaid
flowchart TD
    A["Non-linearly separable data in original feature space"] --> B["Kernel function implicitly maps to higher-dimensional space"]
    B --> C["Linear separating hyperplane found in that higher-dimensional space"]
    C --> D["Corresponds to nonlinear decision boundary back in original feature space"]
```

**Linear kernel**: $\kappa(x_i, x_j) = x_i^\top x_j$ — appropriate when the engineered feature set already renders classes approximately linearly separable, or when the feature dimensionality is very high relative to sample count (common after extensive feature extraction via tools like tsfresh, introduced under Open Source Repositories for PdM Research).

**Polynomial kernel**: $\kappa(x_i, x_j) = (\gamma\, x_i^\top x_j + r)^d$ — captures polynomial-order feature interactions, with degree $d$ as an additional hyperparameter.

**Radial Basis Function (RBF/Gaussian) kernel**: $\kappa(x_i, x_j) = \exp(-\gamma \|x_i - x_j\|^2)$ — the most widely used kernel for condition-monitoring fault classification given its flexibility in capturing complex, non-linear class boundaries, directly analogous in mathematical form to the Kernel PCA transformation introduced under Dimensionality Reduction Techniques. The bandwidth parameter $\gamma$ controls the kernel's locality: a large $\gamma$ produces a highly localized, potentially overfit boundary; a small $\gamma$ produces a smoother, more globally-influenced boundary.

### Hyperparameter Tuning: C and Gamma Jointly

Because $C$ and $\gamma$ (for the RBF kernel) interact — a given decision boundary's effective complexity depends on both jointly — standard practice is a joint grid or randomized search across both parameters simultaneously, evaluated via cross-validation, rather than tuning each independently.

```mermaid
flowchart TD
    A["Grid of candidate (C, γ) pairs"] --> B["For each pair: k-fold cross-validation on training data"]
    B --> C["Select (C, γ) maximizing cross-validated balanced accuracy / F1"]
    C --> D["Refit final SVM on full training set with selected hyperparameters"]
```

As with any cross-validation performed on PdM data, this tuning-stage cross-validation must respect the same unit/load-condition-level grouping principle established under Identifying Data Leakage Risks in PdM Datasets and reiterated for the Case Western Reserve Bearing Dataset — a naive random k-fold split during hyperparameter search can select an overfit $(C, \gamma)$ pair that appears to generalize well only because of within-fold leakage.

### Multi-Class Extension

SVMs are natively binary classifiers; multi-class fault classification (e.g., the Case Western Reserve Bearing Dataset's ten-class fault scheme) requires a decomposition strategy:

**One-vs-Rest (OvR)**: trains $K$ binary SVMs, each separating one class from all others combined; the final prediction is the class whose classifier reports the highest decision-function confidence.

**One-vs-One (OvO)**: trains $\binom{K}{2}$ binary SVMs, one per class pair; the final prediction is determined by majority vote across all pairwise classifiers. OvO is the more common default in standard SVM implementations for moderate $K$, since each individual binary problem is smaller and often better separated than the corresponding one-vs-rest problem, though at the cost of training more individual models as $K$ grows.

```mermaid
flowchart TD
    A["10-class fault problem (e.g. CWRU scheme)"] --> B{"OvR or OvO decomposition?"}
    B -->|OvR| C["10 binary classifiers: each class vs. all others"]
    B -->|OvO| D["45 binary classifiers: every pairwise class combination"]
    C --> E["Predict: highest confidence among 10 classifiers"]
    D --> F["Predict: majority vote across 45 pairwise classifiers"]
```

### One-Class SVM for Anomaly/Novelty Detection

A distinct and particularly important condition-monitoring application is **One-Class SVM**, which learns a boundary enclosing only the "normal" (healthy) class using exclusively healthy-state training data, then flags any new observation falling outside that boundary as anomalous:

$$\min_{w, \rho, \xi} \frac{1}{2}\|w\|^2 - \rho + \frac{1}{\nu N}\sum_{i=1}^{N} \xi_i \quad \text{subject to} \quad w^\top \phi(x_i) \geq \rho - \xi_i$$

where $\nu \in (0,1]$ is a hyperparameter approximately controlling the fraction of training points allowed to fall outside the learned boundary (trading off boundary tightness against robustness to healthy-state noise). This directly parallels Support Vector Data Description (SVDD), briefly introduced under Health Indicator Construction as a data-driven Health Indicator method, and shares the same "train exclusively on healthy data, flag deviation at inference" principle as autoencoder-based anomaly scoring covered under Health Indicator Construction and Machine Sound and Acoustic Anomaly Datasets.

```mermaid
flowchart TD
    A["Healthy-state training data ONLY"] --> B["One-Class SVM learns minimal enclosing boundary"]
    B --> C["New observation at inference"]
    C --> D{"Falls within learned boundary?"}
    D -->|Yes| E[Flag as Normal]
    D -->|No| F[Flag as Anomalous]
```

### Feature Scaling: A Mandatory Preprocessing Step

Unlike Decision Trees and Random Forests for Fault Classification, which are invariant to monotonic feature rescaling since tree splits depend only on relative ordering within a feature, SVMs are highly sensitive to feature scale, since both the margin geometry and kernel distance computations (particularly for the RBF kernel) are directly affected by the relative magnitude of each feature dimension. Standardization (z-score normalization) fit exclusively on training data — following the same train-only-fit principle established under Identifying Data Leakage Risks in PdM Datasets and NASA CMAPSS Turbofan Degradation Dataset — is a mandatory, non-optional preprocessing step before SVM training, not merely a recommended one.

```mermaid
flowchart TD
    A["Raw engineered features, differing scales (e.g. RMS vs. spectral kurtosis)"] --> B{"Standardized before SVM training?"}
    B -->|No| C["Larger-magnitude features dominate margin/kernel distance arbitrarily"]
    B -->|Yes| D["All features contribute proportionally to decision boundary"]
```

### Worked Example: RBF-Kernel SVM for CWRU Multi-Class Fault Diagnosis

**Example**

Given the same ten-class Case Western Reserve Bearing Dataset feature set introduced under Decision Trees and Random Forests for Fault Classification:

1. Standardize all extracted time-domain and frequency-domain features using statistics computed exclusively from the training partition.
2. Perform a joint grid search over $(C, \gamma)$ using group-aware (load-condition-respecting) k-fold cross-validation on the training set, evaluating balanced accuracy at each grid point.
3. Train a One-vs-One RBF-kernel SVM ensemble using the selected hyperparameters on the full training set.
4. Evaluate on a held-out load condition, reporting balanced accuracy, per-class recall, and a confusion matrix to identify which fault-severity pairs (e.g., 0.007-inch vs. 0.014-inch inner race faults) are most frequently confused.
5. Compare cross-condition generalization performance directly against the random forest baseline established under Decision Trees and Random Forests for Fault Classification, using an identical train/test split for a fair comparison.

**Output**

A trained multi-class SVM fault classifier with reported cross-condition balanced accuracy and confusion-matrix diagnostics, positioned as a direct performance and robustness comparison point against the tree-ensemble baseline — informing which method's error characteristics (e.g., SVM's typically smoother decision boundaries versus a random forest's axis-aligned partitioning) better suit the specific fault-severity discrimination task at hand.

### Comparative Guidance: SVM vs. Random Forest for Fault Classification

| Property | SVM (RBF kernel) | Random Forest |
| --- | --- | --- |
| Feature scaling requirement | Mandatory | Not required |
| Performance in high-dimensional, small-sample regimes | Strong | Can overfit without careful tuning |
| Native multi-class support | Requires OvR/OvO decomposition | Native |
| Interpretability | Low (support vectors, no direct feature importance) | Moderate (feature importance available) |
| Hyperparameter sensitivity | High ($C$, $\gamma$ jointly) | Lower (fewer critical hyperparameters) |
| Native anomaly/novelty detection variant | Yes (One-Class SVM) | Requires adaptation (e.g., isolation forest) |
| Training scalability to very large datasets | Poor (quadratic-ish in sample count for standard solvers) | Better (parallelizable across trees) |

### Common Pitfalls

- **Applying an SVM to unscaled features**: given the RBF kernel's direct dependence on Euclidean distance, an unscaled feature set with one dominant-magnitude feature (e.g., raw RMS in physical units alongside a unitless kurtosis value) will produce a decision boundary that is effectively determined by that one feature alone, regardless of the other features' true discriminative value.
- **Tuning $C$ and $\gamma$ independently rather than jointly**: because the two parameters interact in determining effective model complexity, independent tuning can miss the true jointly-optimal region and settle on a suboptimal or overfit combination.
- **Ignoring class imbalance in SVM training**: as with tree-based methods, imbalanced fault classes bias the margin toward the majority class unless class weighting (available in most standard SVM implementations as a `class_weight` parameter) is applied; this is the SVM-specific instance of the imbalance handling introduced under Decision Trees and Random Forests for Fault Classification.
- **Performing hyperparameter cross-validation without unit/condition-level grouping**: as with any PdM cross-validation, a naive random k-fold split during $(C, \gamma)$ search can select hyperparameters that overfit to within-unit or within-condition leakage rather than genuinely generalizing, per the principle established under Identifying Data Leakage Risks in PdM Datasets.

**Related Topics**

- Decision Trees and Random Forests for Fault Classification
- Health Indicator Construction (SVDD and autoencoder-based anomaly scoring parallels)
- Dimensionality Reduction Techniques (Kernel PCA)
- Identifying Data Leakage Risks in PdM Datasets
- Case Western Reserve Bearing Dataset
- Gradient Boosting Methods (XGBoost, LightGBM) for Fault Classification
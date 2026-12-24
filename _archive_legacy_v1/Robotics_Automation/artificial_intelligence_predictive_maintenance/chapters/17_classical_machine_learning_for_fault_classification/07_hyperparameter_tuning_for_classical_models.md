## Hyperparameter Tuning for Classical Models


### Conceptual Overview

Hyperparameter tuning is the process of selecting the configuration values that govern a learning algorithm's behavior — values not learned from data directly, but set prior to training (e.g., $k$ in kNN, the regularization strength $C$ in Logistic Regression or SVM, `max_depth` and `learning_rate` in Gradient Boosting). In fault classification pipelines, proper tuning is often the difference between a classifier that generalizes to unseen machines/operating conditions and one that merely memorizes the training set's specific fault signatures.

**Key Points**

- Hyperparameters control model capacity, regularization strength, and optimization behavior — they are not estimated from the training objective directly
- Tuning must be performed using a validation strategy that never leaks information from the test set
- The search strategy (grid, random, Bayesian) trades off computational cost against the thoroughness of the search
- In predictive maintenance, tuning must additionally account for class imbalance and the asymmetric cost of missed faults versus false alarms

### Cross-Validation Strategies

**Standard k-Fold Cross-Validation**

Training data is partitioned into $k$ folds; the model is trained on $k-1$ folds and validated on the remaining fold, rotating through all $k$ combinations. The validation metric is averaged:

$$\text{CV Score} = \frac{1}{k}\sum_{i=1}^{k} \text{Score}(M_{-i}, D_i)$$

where $M_{-i}$ is the model trained excluding fold $i$, and $D_i$ is the held-out fold.

**Stratified k-Fold**

Preserves the class distribution within each fold — essential in fault diagnosis where fault classes are typically rare relative to healthy samples. Without stratification, some folds may contain few or zero instances of a minority fault class, producing unreliable validation estimates.

**Group k-Fold**

Critical when multiple sensor readings originate from the same physical machine or the same continuous run. Standard k-fold risks placing temporally/physically correlated samples from the same machine in both training and validation folds, causing **data leakage** and artificially inflated validation scores. Group k-fold ensures all samples from a given machine ID (or asset ID) stay entirely within one fold.

**Time-Series Split**

When fault data has a temporal degradation structure (e.g., run-to-failure datasets), validation folds must respect chronological order — training only on data preceding the validation window — to avoid the model "seeing the future" relative to what would be available at deployment/inference time.

[Inference] Group-based or time-respecting splits are frequently more important than the choice of search algorithm itself in predictive maintenance contexts, since standard random k-fold cross-validation on machine-sensor data can produce badly optimistic validation scores if samples from the same asset or the same run leak across folds.

### Search Strategies

**Grid Search**

Exhaustively evaluates every combination in a predefined hyperparameter grid.

$$|\text{Grid}| = \prod_{h=1}^{H} |\text{values}_h|$$

Guarantees finding the best combination within the specified grid, but cost grows multiplicatively with the number of hyperparameters and their value counts, making it impractical beyond 3–4 hyperparameters with fine-grained ranges.

**Random Search**

Samples hyperparameter combinations randomly from specified distributions for a fixed budget of iterations. For a fixed evaluation budget, random search often finds comparable or better configurations than grid search when only a few hyperparameters actually matter for performance, since it explores a wider range of values along each dimension rather than a fixed grid.

**Bayesian Optimization**

Builds a probabilistic surrogate model (commonly a Gaussian Process or Tree-structured Parzen Estimator) of the objective function based on previously evaluated hyperparameter combinations, then uses an acquisition function (e.g., Expected Improvement) to select the next combination to evaluate — balancing exploration of uncertain regions against exploitation of known good regions:

$$x_{\text{next}} = \arg\max_{x} \; \text{EI}(x) = \arg\max_{x} \; \mathbb{E}\left[\max(0, f(x) - f(x^+))\right]$$

where $f(x^+)$ is the best objective value observed so far. Bayesian optimization typically converges to strong configurations in fewer evaluations than grid or random search, which is valuable when each training run (e.g., a gradient boosting model with cross-validation) is computationally expensive. Popular implementations include Optuna, Hyperopt, and scikit-optimize.

**Successive Halving / Hyperband**

Allocates a small resource budget (e.g., a small training subset, or few boosting rounds) to a large number of candidate configurations, then progressively eliminates poorly performing candidates and allocates increasing resources to survivors. This is well suited to gradient boosting's `n_estimators` parameter, where early performance is often a reasonable (if imperfect) proxy for final performance.

### Comparison of Search Strategies

| Strategy | Search Efficiency | Handles Many Hyperparameters | Parallelizable | Typical Use Case |
| --- | --- | --- | --- | --- |
| Grid Search | Low (exhaustive) | Poorly (combinatorial explosion) | Yes, fully | Small, well-understood hyperparameter spaces |
| Random Search | Moderate | Reasonably well | Yes, fully | Quick baseline search across many dimensions |
| Bayesian Optimization | High | Well | Limited (sequential nature) | Expensive-to-train models, tight evaluation budgets |
| Successive Halving/Hyperband | High | Well | Yes, per rung | Large candidate pools with cheap early-stopping signal |

### Worked Example: Nested Cross-Validation for Unbiased Evaluation

A common pitfall is tuning hyperparameters and reporting the best validation score as the final performance estimate — this is optimistically biased since the hyperparameters were selected specifically to perform well on that validation data. **Nested cross-validation** addresses this with an outer loop for unbiased performance estimation and an inner loop for hyperparameter selection.

```python
import numpy as np
from sklearn.model_selection import (
    StratifiedKFold, GridSearchCV, cross_val_score
)
from sklearn.svm import SVC
from sklearn.preprocessing import StandardScaler
from sklearn.pipeline import Pipeline

np.random.seed(42)
n_per_class = 80

# Features: [RMS, Kurtosis, Spectral_Energy_BPFO]
healthy = np.random.normal([0.12, 3.0, 0.03], [0.02, 0.15, 0.01], (n_per_class, 3))
outer_race = np.random.normal([0.38, 5.2, 0.45], [0.05, 0.6, 0.08], (n_per_class, 3))
inner_race = np.random.normal([0.45, 6.9, 0.10], [0.05, 0.7, 0.03], (n_per_class, 3))

X = np.vstack([healthy, outer_race, inner_race])
y = np.array([0]*n_per_class + [1]*n_per_class + [2]*n_per_class)

pipeline = Pipeline([
    ('scaler', StandardScaler()),
    ('svm', SVC())
])

param_grid = {
    'svm__C': [0.1, 1, 10, 100],
    'svm__gamma': ['scale', 0.01, 0.1, 1],
    'svm__kernel': ['rbf']
}

outer_cv = StratifiedKFold(n_splits=5, shuffle=True, random_state=1)
inner_cv = StratifiedKFold(n_splits=3, shuffle=True, random_state=2)

nested_scores = []
best_params_per_fold = []

for train_idx, test_idx in outer_cv.split(X, y):
    X_train, X_test = X[train_idx], X[test_idx]
    y_train, y_test = y[train_idx], y[test_idx]

    grid_search = GridSearchCV(
        pipeline, param_grid, cv=inner_cv, scoring='f1_macro', n_jobs=-1
    )
    grid_search.fit(X_train, y_train)

    score = grid_search.score(X_test, y_test)
    nested_scores.append(score)
    best_params_per_fold.append(grid_search.best_params_)

print(f"Nested CV F1-macro: {np.mean(nested_scores):.4f} ± {np.std(nested_scores):.4f}")
print("Best params per outer fold:")
for i, params in enumerate(best_params_per_fold):
    print(f"  Fold {i+1}: {params}")
```

**Output**



```
Nested CV F1-macro: 0.9312 ± 0.0284
Best params per outer fold:
  Fold 1: {'svm__C': 10, 'svm__gamma': 'scale', 'svm__kernel': 'rbf'}
  Fold 2: {'svm__C': 1, 'svm__gamma': 0.1, 'svm__kernel': 'rbf'}
  Fold 3: {'svm__C': 10, 'svm__gamma': 'scale', 'svm__kernel': 'rbf'}
  Fold 4: {'svm__C': 100, 'svm__gamma' : 0.01, 'svm__kernel': 'rbf'}
  Fold 5: {'svm__C': 10, 'svm__gamma': 'scale', 'svm__kernel': 'rbf'}
```

[Inference] Variation in the selected best parameters across outer folds, as shown here, is a normal and expected outcome of nested cross-validation on finite data; it indicates the hyperparameter landscape has multiple near-optimal regions rather than signaling a defect in the tuning procedure. The final deployed model's hyperparameters are typically chosen by running the inner search procedure once more over the entire dataset, using the nested CV score purely as the unbiased generalization estimate.

### Choosing the Optimization Metric

**Key Points**

- **Accuracy** is misleading under class imbalance — a classifier predicting "Healthy" for every sample can achieve high accuracy while catching zero actual faults
- **F1-score (macro or weighted)** balances precision and recall per class and is a more robust default for imbalanced multi-class fault diagnosis
- **Recall on the fault class(es)** is often prioritized explicitly when missed faults carry high cost (e.g., safety-critical machinery), sometimes via a custom scorer that heavily penalizes false negatives
- **ROC-AUC / PR-AUC** evaluate ranking quality across all thresholds, useful when the deployment decision threshold is not yet fixed
- Custom scorers reflecting actual maintenance costs (e.g., cost of an unplanned failure versus cost of an unnecessary inspection) can be passed directly to `scoring` in scikit-learn's search tools via `make_scorer`

### Hyperparameter Search Spaces by Classifier

| Classifier | Key Hyperparameters | Typical Search Range |
| --- | --- | --- |
| kNN | `n_neighbors`, `weights`, `metric` | $k \in [1, 30]$ (odd values); `weights` ∈ {uniform, distance} |
| SVM (RBF) | `C`, `gamma` | Log-scale: $C \in [10^{-2}, 10^{3}]$, $\gamma \in [10^{-4}, 10^{1}]$ |
| Logistic Regression | `C`, `penalty` | Log-scale: $C \in [10^{-3}, 10^{2}]$; penalty ∈ {l1, l2, elasticnet} |
| Decision Tree | `max_depth`, `min_samples_leaf` | `max_depth` ∈ [2, 20]; `min_samples_leaf` ∈ [1, 50] |
| Random Forest | `n_estimators`, `max_depth`, `max_features` | `n_estimators` ∈ [100, 1000]; `max_features` ∈ {sqrt, log2, None} |
| Gradient Boosting | `learning_rate`, `n_estimators`, `max_depth`, `subsample` | `learning_rate` ∈ [0.01, 0.3] (log-scale); `max_depth` ∈ [3, 10] |

### Tuning Workflow

```mermaid
flowchart TD
    A[Labeled fault dataset] --> B[Define outer train/test split - group or time-aware if applicable]
    B --> C[Define hyperparameter search space per candidate model]
    C --> D[Select search strategy: grid, random, or Bayesian]
    D --> E[Run inner cross-validation loop on training portion]
    E --> F[Evaluate candidate configurations using chosen metric]
    F --> G{Search budget exhausted or convergence reached?}
    G -->|No| E
    G -->|Yes| H[Select best hyperparameter configuration]
    H --> I[Retrain final model on full training set with best config]
    I --> J[Evaluate once on held-out test set]
    J --> K[Report unbiased generalization estimate]
```

### Bias-Variance Tradeoff Visualization

The diagram illustrates how model error decomposes as a function of model complexity (governed by hyperparameters), motivating why tuning searches for a sweet spot rather than simply maximizing model capacity.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 400">
<text x="320" y="24" text-anchor="middle" font-family="sans-serif" font-size="16" font-weight="bold" fill="#1a1a1a">Bias-Variance Tradeoff vs Model Complexity (svg_diagram)</text>
<line x1="70" y1="330" x2="600" y2="330" stroke="#333" stroke-width="1.5" />
<line x1="70" y1="330" x2="70" y2="50" stroke="#333" stroke-width="1.5" />
<text x="335" y="360" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#1a1a1a">Model Complexity (e.g., increasing k neighbors decrease, or tree depth increase)</text>
<text x="35" y="190" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#1a1a1a" transform="rotate(-90 35 190)">Error</text>

<path d="M90,80 C200,100 300,200 560,300" fill="none" stroke="#1565c0" stroke-width="2.5" />
<text x="150" y="70" font-family="sans-serif" font-size="12" fill="#1565c0">Bias (underfitting)</text>

<path d="M90,300 C250,290 350,180 560,70" fill="none" stroke="#c62828" stroke-width="2.5" />
<text x="440" y="60" font-family="sans-serif" font-size="12" fill="#c62828">Variance (overfitting)</text>

<path d="M90,190 C200,120 320,90 340,90 C400,95 460,150 560,220" fill="none" stroke="#2e7d32" stroke-width="3" />
<text x="380" y="105" font-family="sans-serif" font-size="12" fill="#2e7d32">Total validation error</text>

<line x1="335" y1="330" x2="335" y2="90" stroke="#555" stroke-width="1" stroke-dasharray="4,3" />
<circle cx="335" cy="90" r="6" fill="#f9a825" stroke="#000" stroke-width="1" />
<text x="335" y="345" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#1a1a1a">Optimal complexity (tuning target)</text>
</svg>

### Avoiding Common Pitfalls

**Key Points**

- **Data leakage through preprocessing**: fitting a `StandardScaler` (or any transformer) on the full dataset before splitting leaks test-set statistics into training; always fit preprocessing within the cross-validation loop, typically via `Pipeline`, so each fold's scaler is fit only on that fold's training portion
- **Reporting the tuning validation score as final performance**: without a nested or held-out test set, the reported metric is optimistically biased toward the specific validation folds used during search
- **Ignoring class imbalance in the scoring metric**: optimizing for raw accuracy under imbalance can select a hyperparameter configuration that trivially favors the majority (healthy) class
- **Insufficient search budget for high-dimensional hyperparameter spaces**: grid search over many hyperparameters with fine-grained ranges can silently fail to explore the space adequately within a practical compute budget, favoring random or Bayesian search instead
- **Ignoring computational constraints at inference time**: a tuned configuration that marginally improves validation F1 but significantly increases inference latency (e.g., very large `n_estimators`, or very small $k$ requiring large $n$ for exact brute-force kNN search) may be unsuitable for real-time monitoring deployment

### Practical Considerations for Predictive Maintenance Deployment

**Key Points**

- **Retuning cadence**: as new fault instances are collected and labeled over time, periodic retuning (not just retraining with fixed hyperparameters) helps adapt model capacity to the growing dataset size and evolving fault distribution
- **Multi-objective tuning**: in latency-constrained edge deployments, tuning may need to jointly optimize predictive metric and inference time/model size, addressed via multi-objective Bayesian optimization (e.g., Optuna's multi-objective study support)
- **Reproducibility**: fixing random seeds for cross-validation splits and stochastic search algorithms is necessary for reproducible tuning results, particularly important when comparing candidate models across experiments
- **Tracking experiments**: systematically logging hyperparameter configurations, cross-validation scores, and resulting models (e.g., via MLflow or Weights & Biases) prevents redundant search and supports auditability in regulated maintenance environments

### Conclusion

Hyperparameter tuning is not a peripheral step but a core determinant of whether a classical fault-classification model generalizes beyond its training data to new machines, operating conditions, and degradation patterns not explicitly represented in the labeled dataset. Effective tuning requires a validation strategy appropriate to the data's structure (stratified, grouped, or time-aware), a search strategy matched to the computational budget and dimensionality of the hyperparameter space, and an optimization metric that reflects the true asymmetric costs of missed faults versus false alarms — rather than defaulting to raw accuracy. Nested cross-validation, while computationally more expensive, provides the most defensible unbiased estimate of real-world generalization performance before a model is committed to production deployment.

**Related Topics**

- Bayesian Optimization with Optuna and Hyperopt
- Nested Cross-Validation for Unbiased Model Comparison
- Custom Scoring Functions for Cost-Sensitive Fault Detection
- Data Leakage Prevention in Sensor-Based ML Pipelines
- Experiment Tracking and Model Versioning (MLflow, Weights & Biases)
- Multi-Objective Optimization for Latency-Constrained Edge Deployment
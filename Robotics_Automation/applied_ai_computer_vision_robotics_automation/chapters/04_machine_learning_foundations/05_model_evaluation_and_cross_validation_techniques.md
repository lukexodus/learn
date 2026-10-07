## Model Evaluation and Cross Validation Techniques


### Overview

Model evaluation determines whether a trained model will perform well on data it has not seen, which is the actual condition under which a deployed robotics model operates. A model's performance on its own training data is a poor and frequently misleading proxy for this, since sufficiently flexible models can fit training data extremely well while generalizing poorly. Cross-validation and related techniques provide a principled, data-efficient methodology for estimating generalization performance and for making model-selection decisions (choosing hyperparameters, comparing model classes) without requiring a separate, dedicated dataset for every decision. These techniques apply broadly across the regression, classification, and clustering methods covered elsewhere in this curriculum.

### Why Training Error Is an Insufficient Evaluation Metric

A model evaluated only on the data it was trained on will systematically appear to perform better than it actually will on new data, because the optimization process directly minimizes error on exactly that data.

```mermaid
flowchart LR
    A[Increasing model
    complexity/flexibility] --> B[Training error:
    monotonically decreases]
    A --> C[True generalization error:
    decreases, then increases
    past optimal complexity]
    B -.->|"gap = overfitting"| C
```

**Key Points**

- Training error decreases monotonically (or stays flat) as model complexity increases — a sufficiently flexible model can always fit training data arbitrarily well, including its noise — so training error alone provides no signal for when additional complexity stops helping and starts hurting generalization
- The gap between training error and true generalization error is the central quantity model evaluation techniques attempt to estimate, since this gap is not directly observable without held-out data the model never influenced during training or hyperparameter selection

### The Train/Validation/Test Split

The standard baseline evaluation methodology partitions available data into three disjoint sets, each serving a distinct role:

| Split | Role | Used for |
| --- | --- | --- |
| Training set | Fit model parameters | Gradient descent, normal equation, tree construction, etc. |
| Validation set | Select hyperparameters, compare model classes | Choosing regularization strength, network architecture, $K$ in K-Means |
| Test set | Final, unbiased performance estimate | Reported only once, after all model/hyperparameter decisions are finalized |

**Key Points**

- The test set must remain completely untouched by any decision made during model development — the moment test-set performance influences a modeling choice (even indirectly, by trying several models and picking the one that does best on the test set), it ceases to provide an unbiased estimate of generalization performance and effectively becomes a second validation set
- A common split ratio is roughly 60/20/20 or 70/15/15 for train/validation/test, though the appropriate ratio depends on total data volume — with very large datasets, a much smaller validation/test proportion is often sufficient in absolute sample count while leaving more data for training

### k-Fold Cross-Validation

When data is limited — a frequent situation in robotics, where labeled data can be expensive or slow to collect (e.g., requiring physical trials, human annotation of sensor logs) — a single validation split wastes data and produces a performance estimate with potentially high variance, depending heavily on which particular points happened to land in the validation set. $k$-fold cross-validation addresses this by rotating the validation role across multiple folds.

```mermaid
flowchart TD
    A["Full training data
    (test set held out separately)"] --> B["Partition into k
    equal-sized folds"]
    B --> C["Iteration 1: train on
    folds 2..k, validate on fold 1"]
    B --> D["Iteration 2: train on
    folds 1,3..k, validate on fold 2"]
    B --> E["... repeat for
    all k folds"]
    C --> F["Average the k
    validation scores"]
    D --> F
    E --> F
    F --> G["Cross-validated
    performance estimate"]
```

$$\text{CV score} = \frac{1}{k}\sum_{j=1}^{k} \text{score}(\text{model trained on folds} \ne j, \text{evaluated on fold } j)$$

```python
import numpy as np

def k_fold_cross_validation(X, y, fit_fn, predict_fn, score_fn, k=5, seed=0):
    n = len(X)
    rng = np.random.default_rng(seed)
    indices = rng.permutation(n)
    fold_size = n // k
    scores = []

    for i in range(k):
        val_idx = indices[i * fold_size : (i + 1) * fold_size]
        train_idx = np.setdiff1d(indices, val_idx)

        model = fit_fn(X[train_idx], y[train_idx])
        preds = predict_fn(model, X[val_idx])
        scores.append(score_fn(y[val_idx], preds))

    return np.mean(scores), np.std(scores)
```

**Key Points**

- Common choices for $k$ are 5 or 10; larger $k$ means each fold's training set is closer in size to the full dataset (less pessimistic bias in the estimate) but requires $k$ separate model fits (higher computational cost), and the individual fold-validation sets become smaller, potentially increasing estimate variance
- Reporting both the mean and the standard deviation across folds — not just the mean — is standard practice, since the spread across folds indicates how sensitive the performance estimate is to which particular data points end up in each fold; a high standard deviation across folds signals either limited data, high model instability, or genuinely heterogeneous data
- **Leave-One-Out Cross-Validation (LOOCV)** is the extreme case where $k=n$ (each fold contains exactly one point); it uses the maximum possible amount of training data per fold but requires $n$ separate model fits and can, for certain metrics/model classes, produce a higher-variance estimate than a moderate $k$ despite the larger per-fold training set — this counterintuitive property depends on the specific model and metric involved

### Stratified Cross-Validation

For classification tasks, standard random-fold assignment can produce folds with class proportions that differ substantially from the overall dataset, particularly problematic under class imbalance. **Stratified $k$-fold** cross-validation ensures each fold preserves approximately the same class distribution as the full dataset.

**Key Points**

- Stratification matters most when classes are imbalanced or when a class is rare enough that random fold assignment risks a fold containing very few or zero examples of that class, which would make evaluation on that fold uninformative or undefined for that class's metrics
- In robotics fault/anomaly detection — where the anomalous class is typically rare by definition — stratified cross-validation is generally necessary rather than optional, since standard random folds would risk fold-to-fold instability specifically driven by how the (few) anomaly examples happened to be distributed across folds

### Cross-Validation for Time-Series and Sequential Data

Standard $k$-fold cross-validation assumes data points are exchangeable — that fold assignment order does not matter. This assumption is violated for sequential/time-series data, common in robotics (sensor logs, trajectories, control sequences), where using future data to predict the past constitutes information leakage that would not be available at actual deployment time.

```mermaid
flowchart LR
    A["Time-ordered data:
    t=1 ... t=T"] --> B["Fold 1: train [1..100],
    validate [101..150]"]
    A --> C["Fold 2: train [1..150],
    validate [151..200]"]
    A --> D["Fold 3: train [1..200],
    validate [201..250]"]
```

**Time-series cross-validation** (also called "rolling" or "expanding window" cross-validation) instead always trains on data strictly preceding the validation window in time, expanding (or sliding) the training window forward across successive folds.

**Key Points**

- Applying standard random $k$-fold cross-validation to sequential robotics data (e.g., a trajectory-following controller's performance log) can produce a substantially overoptimistic performance estimate, since the model would effectively be evaluated on its ability to interpolate between temporally adjacent, highly correlated points rather than genuinely predict forward — this is a common and consequential evaluation error specific to sequential data
- The appropriate cross-validation scheme is determined by the data's actual independence structure, not by convention: any evaluation methodology should respect the same temporal or causal constraints the model will face at deployment time

### Bias-Variance Considerations in Evaluation Itself

Cross-validation choices involve a bias-variance tradeoff distinct from (though related to) the modeling bias-variance tradeoff discussed elsewhere:

| CV strategy | Bias of estimate | Variance of estimate | Computational cost |
| --- | --- | --- | --- |
| Single train/validation split | Can be pessimistically biased (smaller effective training set) | High (depends heavily on the specific split) | Lowest |
| $k$-fold (moderate $k$, e.g., 5–10) | Lower bias than a single split | Moderate | Moderate ($k$ model fits) |
| Leave-one-out ($k=n$) | Lowest bias (largest training sets per fold) | Can be higher for some model/metric combinations | Highest ($n$ model fits) |

[Inference] This tradeoff is why moderate values of $k$ (5–10) are the most common default choice in practice — they balance a reasonably unbiased performance estimate against acceptable computational cost and estimate variance, without claiming this is universally optimal across every model class and dataset size.

### Nested Cross-Validation for Hyperparameter Tuning

When cross-validation is used both to *select* hyperparameters and to *estimate* final generalization performance using the same data and same folds, the resulting performance estimate is optimistically biased — the hyperparameter selection process has, in effect, been allowed to "see" the validation folds through the selection process itself.

```mermaid
flowchart TD
    A["Outer loop: k-fold split
    for performance estimation"] --> B["Outer fold held out
    as final test for this iteration"]
    A --> C["Remaining outer-training data"]
    C --> D["Inner loop: k-fold split
    for hyperparameter selection"]
    D --> E["Best hyperparameters
    chosen via inner CV"]
    E --> F["Refit model on full
    outer-training data with
    best hyperparameters"]
    F --> G["Evaluate on held-out
    outer fold (unbiased)"]
```

**Nested cross-validation** resolves this by using an outer loop purely for unbiased performance estimation and an inner loop (applied only within each outer training fold) purely for hyperparameter selection — no data point is ever used for both purposes simultaneously.

**Key Points**

- Nested cross-validation is computationally expensive — with outer $k_1$ and inner $k_2$ folds, roughly $k_1 \times k_2$ total model fits are required — but is the methodologically correct approach when both an unbiased performance estimate and a hyperparameter selection process are needed from the same limited dataset
- Skipping nested cross-validation (using a single level of cross-validation for both purposes) is a common practical shortcut, particularly acceptable when data is abundant enough that a dedicated, held-out test set (untouched by any hyperparameter selection) can be reserved separately — the nested approach is specifically valuable when data is too limited to sacrifice a large separate test set

### Evaluation Metric Selection

The appropriate evaluation metric depends on the task and its practical consequences, not solely on the model type:

| Task | Common metrics | Consideration |
| --- | --- | --- |
| Regression | MSE, RMSE, MAE, $R^2$ | MSE penalizes large errors more; MAE more robust to outliers |
| Balanced classification | Accuracy, F1 | Accuracy adequate when classes are roughly balanced |
| Imbalanced classification | Precision, recall, F1, PR-AUC | Accuracy can be misleading; recall often prioritized for safety-critical misses |
| Ranking/retrieval | Precision@k, mean average precision | Relevant for feature-matching tasks (e.g., loop-closure candidate ranking in SLAM) |
| Clustering | Silhouette score, Davies-Bouldin index | No ground-truth labels typically available |

**Key Points**

- Metric selection should reflect the actual cost structure of errors in the deployed application — for instance, in obstacle-detection classification, the cost of a missed detection (false negative) is typically far higher than a false alarm (false positive), which should be reflected in metric choice (recall-weighted metrics) and threshold selection, not just overall accuracy
- Reporting a single aggregate metric can obscure important failure patterns; a confusion matrix or per-class breakdown often reveals systematic error patterns (e.g., consistent confusion between two specific terrain classes) that a single scalar metric would average away

### Learning Curves

Plotting training and validation error as a function of training set size diagnoses whether a model would benefit from additional data versus needing a fundamentally different model or feature set.

```mermaid
flowchart LR
    A["High-bias regime:
    training and validation error
    both high, converge to similar value"] -->|Indicates| B["More data unlikely to help much;
    need more features or
    more flexible model"]
    C["High-variance regime:
    large persistent gap between
    training and validation error"] -->|Indicates| D["More training data
    likely to help;
    or add regularization"]
```

**Key Points**

- A learning curve where both training and validation error plateau at a similarly high value (small gap, both high) indicates a high-bias/underfitting regime — collecting more training data of the same kind is unlikely to substantially improve performance, since the model class itself cannot represent the underlying relationship regardless of sample size
- A learning curve with a persistent, large gap between training and validation error (low training error, notably higher validation error) indicates high variance/overfitting — additional training data, stronger regularization, or a simpler model are the appropriate interventions, rather than a more flexible model

### Common Pitfalls

- **Data leakage from preprocessing fit on the full dataset:** fitting feature scalers, PCA transformations, or imputation statistics on the full dataset before splitting leaks validation/test-set information into the training process, producing an overoptimistic performance estimate that will not replicate on genuinely new data — all such preprocessing must be fit only on the training portion of each split
- **Using standard k-fold cross-validation on sequential or spatially correlated robotics data:** as discussed above, this produces overoptimistic estimates when nearby points in time or space are highly correlated, since the model is effectively evaluated on near-interpolation rather than genuine forward prediction
- **Repeatedly consulting test-set performance during model development:** even without directly refitting on test data, iteratively checking test performance and adjusting modeling choices in response causes the test set to function as an implicit validation set, degrading the reliability of the final reported number
- **Reporting only a single train/validation split's result on limited data:** a single split's performance estimate can vary considerably depending on which particular data points happened to be included in each partition; cross-validation's averaging across multiple folds provides a more stable and representative estimate, particularly important when the total dataset is small — a common condition in robotics given the cost of physical data collection

**Related Topics**

- Regularization techniques and the bias-variance tradeoff
- Hyperparameter tuning strategies (grid search, random search, Bayesian optimization)
- Evaluation metrics for imbalanced classification problems
- Time-series forecasting and sequential model validation
- A/B testing and online evaluation for deployed robotic systems
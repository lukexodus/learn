## Cross Validation and Model Selection


### Overview

Cross-validation is the standard methodology for estimating how well a model will generalize to unseen data, and model selection is the process of using that estimate to choose among competing models, architectures, or hyperparameter configurations. Together, they form the practical mechanism by which the bias-variance tradeoff is navigated in real projects. In predictive maintenance, correct cross-validation design is unusually consequential: naively applied random splitting routinely produces badly inflated performance estimates because PdM data is inherently sequential (time-series sensor streams) and grouped (multiple readings per physical asset).

### Key Points

- Cross-validation partitions available data into multiple train/validation splits to obtain a more robust estimate of out-of-sample performance than a single holdout split provides.
- Model selection uses these performance estimates to choose between model families, feature sets, and hyperparameters — never the final reported performance metric, which should come from a separate, untouched test set.
- Standard $k$-fold cross-validation assumes independent, identically distributed (i.i.d.) observations — an assumption violated by both temporal sensor data and repeated measurements from the same asset.
- Time-series-aware and group-aware variants of cross-validation exist specifically to address these violations and are the correct default for most PdM datasets.

### Standard k-Fold Cross-Validation

**Key Points**

- The dataset is partitioned into $k$ equally sized folds; the model is trained on $k-1$ folds and validated on the remaining fold, repeated $k$ times so every fold serves as the validation set exactly once.
- The final performance estimate is the average (and standard deviation) across the $k$ folds, providing both a point estimate and a sense of estimate variability.
- Common choices of $k$ are 5 or 10, balancing computational cost against the stability of the resulting estimate; leave-one-out cross-validation ($k=n$) is a special case, more common for very small datasets.
- **Stratified k-fold** preserves the class distribution within each fold, which is important for classification tasks with class imbalance (e.g., fault detection, where failure examples are rare).

**Example**

```python
from sklearn.model_selection import StratifiedKFold, cross_val_score
from sklearn.ensemble import RandomForestClassifier
import numpy as np

np.random.seed(0)
n_samples = 600
X = np.random.randn(n_samples, 8)
y = (X[:, 0] * 1.5 + X[:, 1] > 1.2).astype(int)  # imbalanced fault indicator

skf = StratifiedKFold(n_splits=5, shuffle=True, random_state=0)
clf = RandomForestClassifier(n_estimators=200, random_state=0)

scores = cross_val_score(clf, X, y, cv=skf, scoring='f1')
print(f"F1 scores per fold: {np.round(scores, 3)}")
print(f"Mean F1: {scores.mean():.3f} ± {scores.std():.3f}")
```

### Why Standard k-Fold Fails for Time-Series PdM Data

**Key Points**

- Randomly shuffling a time-ordered sensor stream into folds allows the model to be trained on data from *after* the validation period and tested on data from *before* it — an information leak that does not respect the causal, forward-only nature of real deployment, where only past data is available to predict future outcomes.
- Consecutive sensor readings are typically highly autocorrelated; if adjacent readings are split across train and validation sets, the validation fold effectively contains near-duplicates of training data, producing an artificially optimistic performance estimate.
- This leakage is a well-documented, common source of overoptimistic reported performance in the time-series and PdM literature, and is not a matter of opinion or edge-case concern — it applies whenever data has meaningful temporal ordering.

### Time-Series Cross-Validation (Forward-Chaining / Rolling-Origin)

**Key Points**

- Splits are constructed so that the validation fold always occurs strictly after the training fold in time, mimicking the real deployment scenario where a model is trained on historical data and evaluated on subsequently collected data.
- **Expanding window**: the training set grows with each successive fold (all data up to time $t$), while the validation fold is the subsequent chunk.
- **Rolling (sliding) window**: the training set has a fixed size and slides forward in time, useful when older data is believed to be less representative of current process behavior (e.g., due to equipment aging or process drift).

**Example**

```python
from sklearn.model_selection import TimeSeriesSplit
from sklearn.ensemble import GradientBoostingRegressor
from sklearn.metrics import mean_absolute_error
import numpy as np

np.random.seed(0)
n_samples = 500
X = np.column_stack([np.arange(n_samples), np.random.randn(n_samples, 4)])
y = 500 - 0.4 * X[:, 0] + np.random.normal(0, 15, n_samples)  # RUL decreasing over time

tscv = TimeSeriesSplit(n_splits=5)
maes = []
for train_idx, val_idx in tscv.split(X):
    model = GradientBoostingRegressor(n_estimators=150, random_state=0)
    model.fit(X[train_idx], y[train_idx])
    pred = model.predict(X[val_idx])
    maes.append(mean_absolute_error(y[val_idx], pred))

print(f"Per-fold MAE (chronological order): {np.round(maes, 2)}")
```

### Group-Aware Cross-Validation for Multi-Asset Fleets

**Key Points**

- When a dataset contains multiple sensor readings from each of several physical assets (units, machines, engines), a single asset's readings must not be split across both the training and validation sets — doing so allows the model to "recognize" that specific unit rather than genuinely generalizing to unseen units.
- **Group k-fold** cross-validation ensures all observations from a given group (asset ID) are assigned entirely to either the training set or the validation set within each fold.
- This is essential for a realistic estimate of how well a model will perform on a genuinely new, previously unseen machine — arguably the single most common evaluation error in published PdM case studies. [Inference: the prevalence of this specific error across the broader PdM literature is not something that can be precisely quantified, though it is widely discussed as a common methodological concern.]
- For datasets with both temporal structure *and* multiple assets, splits should respect both constraints simultaneously (group-aware **and** time-aware), which typically requires a custom split rather than an off-the-shelf single-purpose splitter.

**Example**

```python
from sklearn.model_selection import GroupKFold, cross_val_score
from sklearn.ensemble import RandomForestRegressor
import numpy as np

np.random.seed(0)
n_assets = 20
readings_per_asset = 30
n_samples = n_assets * readings_per_asset

asset_ids = np.repeat(np.arange(n_assets), readings_per_asset)
X = np.random.randn(n_samples, 6)
y = 400 - (asset_ids % 5) * 30 + np.random.normal(0, 20, n_samples)  # RUL varies by asset

gkf = GroupKFold(n_splits=5)
model = RandomForestRegressor(n_estimators=200, random_state=0)

scores = cross_val_score(model, X, y, groups=asset_ids, cv=gkf, scoring='neg_mean_absolute_error')
print(f"Per-fold MAE: {np.round(-scores, 2)}")
```

### Cross-Validation Strategy Selection

```mermaid
flowchart TD
    A[PdM dataset structure] --> B{Time-ordered sensor stream?}
    B -->|Yes| C{Multiple distinct assets?}
    B -->|No, i.i.d. samples| D[Standard / Stratified k-Fold]
    C -->|Yes| E[Combined time-aware + group-aware split]
    C -->|No, single asset| F[Time-Series Split: expanding or rolling window]
    D --> G[Estimate generalization performance]
    E --> G
    F --> G
    G --> H[Use estimate for model selection / hyperparameter tuning]
    H --> I[Final evaluation on untouched held-out test set]
```

### Model Selection Workflow: Nested Cross-Validation

**Key Points**

- Using the same cross-validation loop both to tune hyperparameters and to report final performance leaks information and produces an optimistically biased estimate — the validation folds have, in effect, been used to select the model, so they no longer represent truly unseen data.
- **Nested cross-validation** addresses this with two loops: an inner loop performs hyperparameter search (e.g., grid search or random search) within each outer training fold, and an outer loop provides an unbiased estimate of the generalization performance of the entire model-selection procedure.
- For most practical PdM projects, a simpler and commonly sufficient alternative is a strict three-way split: a training set for fitting, a validation set for hyperparameter tuning and model comparison, and a completely untouched test set for final reported performance.

### Comparison of Cross-Validation Variants

| Variant | Respects Time Order | Respects Asset Grouping | Typical PdM Use Case |
| --- | --- | --- | --- |
| Standard k-Fold | No | No | i.i.d. tabular data with no temporal or grouping structure |
| Stratified k-Fold | No | No | Imbalanced classification without temporal/grouping structure |
| TimeSeriesSplit (expanding/rolling) | Yes | No | Single-asset sensor stream forecasting |
| GroupKFold | No | Yes | Multiple i.i.d. samples per asset, no temporal ordering within asset |
| Combined time+group split (custom) | Yes | Yes | Multi-asset fleet with time-ordered sensor histories (most common real PdM case) |

### Common Pitfalls

- Applying default random $k$-fold cross-validation to time-ordered sensor data, producing leakage from future information and an inflated, unrealistic performance estimate.
- Splitting a multi-asset dataset without grouping by asset ID, allowing the model to implicitly learn asset-specific identifiers rather than a generalizable degradation signature.
- Using cross-validation folds both to select the best hyperparameters and to report the final performance number, without a separate held-out test set or nested cross-validation to correct for this optimization bias.
- Choosing an arbitrarily small number of folds for a small PdM dataset, producing high-variance performance estimates that make model comparison unreliable; conversely, using computationally expensive nested cross-validation when a simpler train/validation/test split would suffice given adequate data volume.

**Next Steps**

- Nested Cross-Validation and Hyperparameter Search (Grid Search, Random Search, Bayesian Optimization)
- Time-Series Forecasting Evaluation Metrics and Backtesting
- Bias Variance Tradeoff
- Feature Engineering for Vibration and Time-Series Sensor Data
- Regression and Classification Fundamentals
- Transfer Learning Across Asset Fleets in Predictive Maintenance
- Data Leakage Detection and Prevention in ML Pipelines
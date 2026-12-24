## Avoiding Data Leakage in Model Evaluation

### Overview

Data leakage occurs when information that would not be legitimately available at prediction time inadvertently influences model training or evaluation, producing validation performance that is systematically inflated relative to genuine deployment performance. In predictive maintenance, leakage is a particularly common and consequential failure mode because degradation processes are temporal, multi-unit, and often feature-engineered with lookback windows — each of these characteristics creates its own leakage vector. A model can pass all standard validation checks and still fail in deployment if leakage has silently inflated its apparent performance.

### Why Data Leakage Is Especially Prevalent in PdM

**Key Points**

- **Temporal structure**: Sensor streams are sequential; naive random shuffling before splitting lets future information leak into training data used to predict the past.
- **Multi-unit structure**: Datasets like C-MAPSS contain multiple independent run-to-failure trajectories; letting the same physical unit appear in both training and test sets allows the model to memorize unit-specific characteristics rather than learn generalizable degradation patterns.
- **Feature engineering with lookback windows**: Rolling statistics, lag features, and health-indicator constructions computed across a window that straddles the train/test boundary can leak future or cross-set information into engineered features.
- **Target construction**: RUL labels are often derived from knowledge of the exact failure time — computing any preprocessing step (normalization statistics, health-indicator baselines) using information from the full trajectory, including post-split segments, leaks the target's implicit information into features.

### Categories of Leakage

#### 1. Temporal Leakage

Occurs when validation data temporally precedes, overlaps with, or otherwise incorporates information from training data in ways that would not hold in true deployment (where the model can only ever see data up to the current moment).

- **Random shuffle leakage**: Applying standard `train_test_split` or `KFold` without respecting chronological order on time-series sensor data.
- **Lookback window boundary leakage**: A feature such as a 30-cycle rolling mean, computed at the first validation-set time step, incorporates training-set values across the split boundary — addressed by introducing a purge gap (see Cross Validation Strategies for Time Series).
- **Lookahead leakage**: Any feature or preprocessing step that, even inadvertently, uses information from time steps after the prediction point — for example, a smoothing filter applied to the full trajectory before splitting, which uses future values to smooth past ones.

#### 2. Group / Entity Leakage

Occurs when the same physical unit, machine, or entity contributes data to both training and test sets, even if individual time points do not overlap.

- A model can learn unit-specific signal characteristics (sensor calibration offsets, manufacturing tolerances, installation-specific noise patterns) that do not generalize to other units, inflating within-unit test performance while providing no evidence of genuine cross-unit generalization.
- Addressed with group-aware splitting (Group K-Fold or explicit unit-ID holdout) as the primary mitigation — see Cross Validation Strategies for Time Series for implementation.

#### 3. Target Leakage

Occurs when a feature is constructed using information that would not be available at prediction time because it is derived from, or correlated with, knowledge of the outcome itself.

- **RUL label leakage**: A commonly cited example is engineering a feature from the full run-to-failure trajectory — for instance, normalizing sensor values against the unit's own eventual maximum degradation level, which implicitly encodes information about how the trajectory will end.
- **Health-indicator leakage**: Constructing a health indicator using statistics (mean, variance) computed over the unit's entire lifetime — including data past the current prediction point — leaks future degradation state into what should be a present-moment-only feature.
- **Post-failure information in fault classification**: Including maintenance-log-derived features (e.g., "was this unit replaced within X cycles") that are only knowable retrospectively.

#### 4. Preprocessing Leakage

Occurs when a preprocessing transformation is fit using statistics from data outside the intended training set — a subtle and extremely common leakage vector because standard preprocessing code often silently invites it.

- **Global normalization leakage**: Computing mean/standard deviation for feature scaling across the *entire* dataset (train + test) before splitting, rather than fitting the scaler on the training set only and applying it to the test set.
- **Global imputation leakage**: Filling missing values using statistics (mean, median) computed across the full dataset rather than training-only statistics.
- **Feature selection leakage**: Selecting features based on correlation with the target computed across the full dataset before splitting, rather than within the training fold only.
- **Cross-validation leakage in ensemble stacking**: Using in-sample (non-out-of-fold) base-learner predictions to train a meta-learner (see Stacking and Model Blending), which is a specific instance of preprocessing/pipeline leakage.

### Leakage Prevention Checklist

| Leakage Type | Prevention Strategy |
| --- | --- |
| Random shuffle (temporal) | Use `TimeSeriesSplit` or explicit chronological split; never shuffle before splitting time-ordered data |
| Lookback window boundary | Introduce a purge/gap period between train and validation windows |
| Group/entity leakage | Use `GroupKFold` or explicit unit-ID-based holdout; verify with disjointness assertions |
| Target leakage via full-trajectory features | Compute all features using only data up to and including the current prediction point |
| Global normalization/imputation | Fit all preprocessing statistics (scalers, imputers) on the training fold only; apply (never refit) on validation/test |
| Feature selection leakage | Perform feature selection inside the cross-validation loop, using only the training fold |
| Stacking meta-learner leakage | Generate meta-learner training data via out-of-fold predictions only |

### Pipeline-Based Leakage Prevention

The most robust structural defense against preprocessing leakage is encapsulating every fitted transformation (scalers, imputers, feature selectors) inside a single pipeline object that is fit exclusively on training folds and only ever applies (never refits) to validation/test folds — rather than manually applying `fit_transform` to the whole dataset before any splitting occurs.

```python
from sklearn.pipeline import Pipeline
from sklearn.preprocessing import StandardScaler
from sklearn.impute import SimpleImputer
from sklearn.ensemble import GradientBoostingRegressor
from sklearn.model_selection import TimeSeriesSplit, cross_val_score

# WRONG: fitting scaler on full dataset before splitting
# scaler = StandardScaler().fit(X)          # leaks test-set statistics
# X_scaled = scaler.transform(X)
# X_train, X_test = X_scaled[:split], X_scaled[split:]

# CORRECT: encapsulate preprocessing inside a pipeline, fit only within each fold
pipeline = Pipeline([
    ("imputer", SimpleImputer(strategy="median")),
    ("scaler", StandardScaler()),
    ("model", GradientBoostingRegressor(n_estimators=200, max_depth=3)),
])

tscv = TimeSeriesSplit(n_splits=5, gap=10)
scores = cross_val_score(pipeline, X, y, cv=tscv, scoring="neg_mean_absolute_error")
print(f"MAE per fold: {-scores}")
```

Because `cross_val_score` calls `fit` on the pipeline separately within each training fold, the imputer and scaler statistics are recomputed from scratch on each fold's training data only — structurally preventing preprocessing leakage without requiring manual bookkeeping.

### Detecting Leakage After the Fact

**Key Points**

- **Suspiciously high performance**: A validation metric that is implausibly strong relative to the intrinsic difficulty of the task (e.g., near-perfect RUL prediction, or fault classification accuracy far exceeding published benchmark results on comparable datasets) is a primary warning sign warranting a leakage audit.
- **Large train-to-deployment performance gap**: A model performing excellently in offline validation but poorly on genuinely new units or time periods post-deployment is strong retrospective evidence that some form of leakage inflated the offline evaluation.
- **Feature importance audit**: Inspecting which features drive the highest importance scores can surface leakage — a feature with implausibly high importance for a task it shouldn't trivially solve (e.g., a maintenance-log field that indirectly encodes the failure outcome) is a common leakage signature.
- **Unit/group disjointness assertions**: Explicitly asserting that no unit ID appears in both train and test sets, as a standard automated check in the evaluation pipeline rather than a one-time manual inspection.

### Mermaid: Leakage Audit Decision Flow

```mermaid
flowchart TD
    A[Model shows strong validation performance] --> B{Performance plausible given task difficulty?}
    B -->|Implausibly high| C[Run leakage audit]
    B -->|Plausible| D[Proceed, but monitor deployment gap]
    C --> E{Temporal split respects chronological order?}
    C --> F{Group/unit IDs disjoint across splits?}
    C --> G{Preprocessing fit only on training fold?}
    C --> H{Features use only past/current information?}
    E -->|No| I[Fix: switch to TimeSeriesSplit]
    F -->|No| J[Fix: switch to GroupKFold, add disjointness assertion]
    G -->|No| K[Fix: encapsulate preprocessing in pipeline]
    H -->|No| L[Fix: recompute features with point-in-time constraint]
    I --> M[Re-evaluate]
    J --> M
    K --> M
    L --> M
```

### Example: Automated Leakage Assertions

```python
def assert_no_group_leakage(train_idx, test_idx, group_ids):
    train_groups = set(group_ids[train_idx])
    test_groups = set(group_ids[test_idx])
    overlap = train_groups & test_groups
    assert len(overlap) == 0, f"Group leakage detected: units {overlap} appear in both splits"

def assert_no_temporal_leakage(train_timestamps, test_timestamps):
    assert train_timestamps.max() <= test_timestamps.min(), (
        f"Temporal leakage detected: latest train timestamp "
        f"({train_timestamps.max()}) exceeds earliest test timestamp "
        f"({test_timestamps.min()})"
    )

# Integrate as standard checks within the evaluation loop
for fold, (train_idx, test_idx) in enumerate(splitter.split(X, y, groups=unit_ids)):
    assert_no_group_leakage(train_idx, test_idx, unit_ids)
    assert_no_temporal_leakage(timestamps[train_idx], timestamps[test_idx])
    # proceed with fold training/evaluation
```

Embedding these assertions directly into the evaluation pipeline converts leakage prevention from a manual, easy-to-forget review step into an automated, always-enforced guarantee.

### Common Pitfalls

- Fitting a `StandardScaler`, `MinMaxScaler`, or imputer on the full dataset before performing the train/test split — one of the most frequently occurring leakage bugs precisely because it is easy to write and passes ordinary code review without careful scrutiny.
- Constructing RUL-related features (health indicators, normalized degradation trajectories) using statistics computed over each unit's *entire* lifetime rather than only the portion available up to the current prediction cycle.
- Performing feature selection or hyperparameter tuning using the test set's performance as the selection criterion, which reintroduces leakage at the model-selection stage even when the underlying data split itself is leakage-free.
- Assuming group-based splitting alone is sufficient without also checking for temporal and preprocessing leakage — these leakage types are independent and must each be verified separately, since eliminating one does not eliminate the others.
- Treating a single successful leakage check as a one-time verification rather than an automated, continuously enforced part of the evaluation pipeline, allowing leakage to silently re-enter through future code changes.

**Related Topics**

- Cross Validation Strategies for Time Series
- Evaluation Metrics for RUL Prediction
- Stacking and Model Blending
- Feature Engineering with Rolling/Lag Windows
- Model Robustness Testing
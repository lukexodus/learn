## Cross Validation Strategies for Time Series

### Overview

Standard k-fold cross-validation assumes observations are independent and identically distributed (i.i.d.), an assumption violated by time-series and sensor-stream data central to predictive maintenance. Randomly shuffling temporal data into folds allows information from the future to leak into training data used to predict the past, producing overly optimistic validation performance that does not reflect real deployment conditions, where models must predict forward in time from data observed so far. Time-series cross-validation strategies are designed specifically to respect temporal ordering and prevent this leakage.

### Why Standard K-Fold Fails for Time Series

**Key Points**

- **Temporal leakage**: Random shuffling can place a sample from cycle 150 in the training set while a sample from cycle 100 of the same unit is in the validation set — the model effectively "sees the future" relative to what it's being asked to predict, inflating validation accuracy.
- **Autocorrelation**: Adjacent time steps in sensor data are highly correlated (a bearing's vibration signature at cycle $t$ closely resembles cycle $t+1$); randomly splitting nearby points into different folds means train and validation sets are not truly independent, again overstating generalization performance.
- **Non-stationarity**: Degradation processes and operating conditions can shift over time (sensor drift, changing load profiles, maintenance interventions); a validation scheme that doesn't test on genuinely held-out future periods fails to assess robustness to this drift.

### Time Series Split (Forward-Chaining / Walk-Forward Validation)

The foundational adaptation of k-fold for temporal data: instead of random folds, training data always precedes validation data in time, and the split boundary advances forward across multiple validation rounds.

$$\text{Fold } k: \quad \text{Train on } [t_0, t_k], \quad \text{Validate on } (t_k, t_{k+1}]$$

Each successive fold uses more historical data for training (an expanding window) and validates on the next chronological chunk, never allowing validation data to precede any point in the training set.

**Key Points**

- Also called **walk-forward validation**, since it mimics how a model would be retrained and evaluated in production as new data arrives sequentially.
- **Expanding window**: Training set grows with each fold (all data up to the split point); commonly used when more historical data is expected to consistently improve the model and data volume is not a memory/compute constraint.
- **Rolling (sliding) window**: Training set size is fixed and both start and end points advance with each fold, discarding the oldest data; preferred when older data may reflect outdated operating conditions or equipment configurations no longer representative of current behavior.
- Implemented directly in scikit-learn via `TimeSeriesSplit`.

### Group-Based Splitting for Multi-Unit PdM Datasets

Most real-world and benchmark PdM datasets (e.g., C-MAPSS turbofan engines, bearing run-to-failure datasets) contain multiple independent units (engines, bearings, machines), each with its own run-to-failure trajectory. In this setting, the critical leakage risk is not only temporal ordering within a unit but also **cross-unit leakage** — if data from the same physical unit appears in both training and validation sets (even at different time points), the model can learn unit-specific idiosyncrasies rather than generalizable degradation patterns.

- **Group K-Fold**: Ensures all data from a given unit (engine ID, bearing ID) falls entirely within either the training or validation set for each fold, never split across both. This is standard practice for datasets structured as multiple independent run-to-failure trajectories.
- **Combining group and temporal constraints**: For datasets with multiple units *and* long trajectories per unit, both constraints apply simultaneously — units must not leak across folds, and within a unit's trajectory, validation windows should still respect temporal order relative to any within-unit sequential dependencies the model exploits (e.g., sliding-window feature engineering that looks back several cycles).

This distinction matters because a model can appear to generalize well under simple group-based splitting alone if it is still implicitly overfitting to conditions specific to the training units' operating regimes, which is a form of leakage that purely temporal splitting does not by itself catch, and vice versa.

### Blocked / Gap Cross-Validation

Introduces a deliberate gap (purge period) between the end of the training window and the start of the validation window, to prevent leakage from features that incorporate look-back or look-ahead windows (e.g., rolling statistics, lag features) spanning the train/validation boundary.

$$\text{Train: } [t_0, t_k], \quad \text{Gap: } (t_k, t_k + g], \quad \text{Validate: } (t_k + g, t_{k+1}]$$

This is particularly relevant in PdM feature engineering, where a feature computed as a rolling mean over the last 30 cycles at the first validation time step would otherwise incorporate training-set data across the boundary, creating a subtle leakage channel invisible in a naive `TimeSeriesSplit`.

### Nested Cross-Validation for Time Series

When both model selection (hyperparameter tuning) and unbiased performance estimation are required, nested cross-validation applies an outer time-series split for final performance estimation and an inner time-series split (within each outer training fold) for hyperparameter search — preventing hyperparameters from being tuned using information from the final held-out evaluation period.

### Comparison Table

| Strategy | Handles Temporal Order | Handles Multi-Unit Leakage | Handles Feature Window Leakage | Typical Use |
| --- | --- | --- | --- | --- |
| Standard K-Fold | No | No | No | Not recommended for time series |
| TimeSeriesSplit (expanding) | Yes | No | No | Single long time series |
| TimeSeriesSplit (rolling) | Yes | No | No | Single series with concept drift |
| Group K-Fold | No (within group) | Yes | No | Multiple independent run-to-failure units |
| Group + Temporal Split | Yes | Yes | No | Multi-unit trajectories with within-unit dependency |
| Blocked/Gap CV | Yes | Depends on grouping | Yes | Rolling/lag feature pipelines |
| Nested TS-CV | Yes | Depends on grouping | Depends | Hyperparameter tuning + unbiased evaluation |

### Architecture Diagram: Expanding vs. Rolling Window (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 820 260" font-family="Arial, sans-serif">
<text x="410" y="22" font-size="15" font-weight="bold" text-anchor="middle">Expanding vs. Rolling Window Time Series CV (svg_diagram)</text>

<text x="20" y="55" font-size="12" font-weight="bold">Expanding Window</text>

<rect x="20" y="65" width="120" height="18" fill="`#dbeafe`" stroke="`#1e3a8a`" />

<rect x="140" y="65" width="40" height="18" fill="`#fee2e2`" stroke="`#991b1b`" />

<rect x="20" y="90" width="180" height="18" fill="#dbeafe" stroke="#1e3a8a" />
<rect x="200" y="90" width="40" height="18" fill="#fee2e2" stroke="#991b1b" />
<rect x="20" y="115" width="240" height="18" fill="#dbeafe" stroke="#1e3a8a" />
<rect x="260" y="115" width="40" height="18" fill="#fee2e2" stroke="#991b1b" />

<text x="20" y="160" font-size="12" font-weight="bold">Rolling Window</text>

<rect x="20" y="170" width="120" height="18" fill="`#dcfce7`" stroke="`#166534`" />

<rect x="140" y="170" width="40" height="18" fill="`#fee2e2`" stroke="`#991b1b`" />

<rect x="80" y="195" width="120" height="18" fill="#dcfce7" stroke="#166534" />
<rect x="200" y="195" width="40" height="18" fill="#fee2e2" stroke="#991b1b" />
<rect x="140" y="220" width="120" height="18" fill="#dcfce7" stroke="#166534" />
<rect x="260" y="220" width="40" height="18" fill="#fee2e2" stroke="#991b1b" />

<text x="450" y="70" font-size="11">Legend:</text>

<rect x="450" y="78" width="16" height="12" fill="`#dbeafe`" stroke="`#1e3a8a`" />

<text x="472" y="88" font-size="10">Train (expanding)</text>

<rect x="450" y="98" width="16" height="12" fill="`#dcfce7`" stroke="`#166534`" />

<text x="472" y="108" font-size="10">Train (fixed window)</text>

<rect x="450" y="118" width="16" height="12" fill="`#fee2e2`" stroke="`#991b1b`" />

<text x="472" y="128" font-size="10">Validation</text>

</svg>

### Example

```python
from sklearn.model_selection import TimeSeriesSplit, GroupKFold
import numpy as np

# Single long sensor stream: standard walk-forward validation
tscv = TimeSeriesSplit(n_splits=5, gap=10)  # gap prevents rolling-feature leakage across boundary
for fold, (train_idx, val_idx) in enumerate(tscv.split(X)):
    print(f"Fold {fold}: train size={len(train_idx)}, val size={len(val_idx)}")

# Multi-unit dataset (e.g., C-MAPSS-style): group by engine/unit ID
group_kfold = GroupKFold(n_splits=5)
for fold, (train_idx, val_idx) in enumerate(group_kfold.split(X, y, groups=unit_ids)):
    train_units = set(unit_ids[train_idx])
    val_units = set(unit_ids[val_idx])
    assert train_units.isdisjoint(val_units), "Unit leakage detected across fold"
    print(f"Fold {fold}: {len(train_units)} train units, {len(val_units)} val units")
```

The assertion in the `GroupKFold` loop is a useful sanity check pattern in PdM pipelines — verifying no unit ID appears in both sets catches a common and easy-to-introduce leakage bug during dataset preprocessing.

### Mermaid: Nested Time-Series Cross-Validation

```mermaid
flowchart TD
    A[Full Dataset, chronologically ordered] --> B[Outer TimeSeriesSplit]
    B --> C[Outer Fold 1: Train / Test]
    B --> D[Outer Fold 2: Train / Test]
    B --> E[Outer Fold N: Train / Test]
    C --> F[Inner TimeSeriesSplit on Outer-Train]
    F --> G[Hyperparameter Search]
    G --> H[Best Params for Fold 1]
    H --> I[Refit on Outer-Train, Evaluate on Outer-Test]
    I --> J[Unbiased Performance Estimate]
```

### Common Pitfalls

- Applying standard `KFold` or random `train_test_split` on time-ordered sensor data without checking whether it shuffles — this is one of the most common and consequential errors in PdM model evaluation, silently inflating reported accuracy.
- Splitting by group (unit ID) alone in datasets where within-unit feature engineering uses lookback windows, without also accounting for gap/purge requirements around fold boundaries — group-safe does not automatically mean leakage-free if window-based features are involved.
- Using an expanding window when the underlying degradation physics or operating regime has materially changed over the historical period, causing the model to be trained partly on stale, non-representative data that a rolling window would have excluded.
- Selecting hyperparameters using performance on the final test fold directly (rather than nested CV), which reintroduces the same optimistic bias that time-series splitting was meant to eliminate, just at the hyperparameter-selection stage instead of the model-training stage.

**Related Topics**

- Evaluation Metrics for RUL Prediction
- Data Leakage Detection in Sensor-Based ML Pipelines
- Concept Drift Detection in Predictive Maintenance
- Feature Engineering with Rolling/Lag Windows
- Stacking and Model Blending
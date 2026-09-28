## Regression Based RUL Models


### Conceptual Overview

Regression-based RUL models learn a direct, parametric mapping from current (and historical) sensor feature observations to a scalar Remaining Useful Life estimate, treating RUL prediction as a standard supervised regression problem trained on labeled run-to-failure trajectories. This is the most widely benchmarked approach to RUL estimation — spanning classical regressors (linear regression, SVR, gradient boosting) through deep sequence models (LSTM, temporal convolutional networks, Transformers) — and forms the basis of most published results on standard datasets such as NASA's C-MAPSS turbofan degradation benchmark.

**Key Points**

- Learns an explicit function $f: x \mapsto \widehat{\text{RUL}}$ from historical labeled trajectories, rather than reasoning by analogy to reference cases
- Model complexity ranges from simple linear regression on hand-engineered features to deep recurrent/attention-based architectures operating directly on raw or lightly processed sensor sequences
- Requires careful handling of the RUL target curve shape (typically piecewise linear/knee-point capped) established during problem formulation
- Evaluation typically combines standard regression metrics (RMSE, MAE) with domain-specific asymmetric scoring functions that penalize late (overestimated) predictions more heavily than early ones

### Feature-Based Classical Regression

**Approach**

Sensor readings within a lookback window are reduced to a fixed-length feature vector (time-domain statistics, frequency-domain energies, trend/slope features) per time step, and a standard regression algorithm is trained to map this feature vector to the corresponding RUL target:

$$\widehat{\text{RUL}}(t) = f(\text{features}(x_{t-w+1}, \dots, x_t); \theta)$$

**Common Algorithm Choices**

- **Linear/Ridge/Lasso Regression**: fast, interpretable baseline; coefficients directly indicate which engineered features (e.g., vibration RMS trend, temperature slope) most strongly drive the RUL estimate
- **Support Vector Regression (SVR)**: extends SVM to regression via an $\epsilon$-insensitive loss, tolerant of small deviations while penalizing larger errors, often effective on moderate-sized feature-engineered RUL datasets
- **Random Forest / Gradient Boosting Regression (XGBoost, LightGBM)**: typically among the strongest-performing classical approaches on feature-engineered RUL benchmarks, capturing non-linear feature interactions (e.g., how vibration RMS trend interacts with operating load) without requiring manual specification of those interactions

**Feature Engineering for RUL-Specific Regression**

Beyond the static time/frequency-domain statistics used in fault classification, RUL regression particularly benefits from **trend-aware features** that capture the *rate* of change rather than just the instantaneous value:

- Rolling window slope/derivative of key health indicators
- Cumulative deviation from a healthy baseline (analogous to a CUSUM statistic)
- Time since last detected anomaly or control-chart rule violation
- Operating cycle count itself (as a weak but often informative feature, especially when combined with a health indicator)

### Sequence-Based Deep Learning Regression

**Long Short-Term Memory (LSTM) Networks**

LSTMs process the sensor sequence directly (rather than reducing it to hand-engineered features first), maintaining an internal hidden state that captures accumulated degradation evidence across the full observed history:

$$h_t = \text{LSTM}(x_t, h_{t-1})$$



$$\widehat{\text{RUL}}(t) = W_{\text{out}} \, h_t + b_{\text{out}}$$

The gating mechanism (input, forget, output gates) allows LSTMs to selectively retain long-range degradation trends while filtering out short-term sensor noise, making them well suited to the gradual, cumulative nature of most mechanical degradation processes.

**Temporal Convolutional Networks (TCN)**

Apply causal, dilated 1D convolutions across the time axis, allowing a large effective receptive field (long historical context) without the sequential computation bottleneck of recurrent architectures, generally enabling faster training via full parallelization across the time dimension while achieving comparable or superior performance to LSTMs on many RUL benchmarks.

**Transformer-Based Architectures**

Apply self-attention across the observed time window, allowing the model to directly weigh the relevance of any historical time step to the current RUL prediction without the fixed sequential processing order of RNNs — increasingly used for RUL estimation, particularly when very long observation histories are available and long-range dependencies (e.g., an early transient event affecting later degradation rate) are physically plausible.

[Inference] LSTM and TCN architectures remain widely used and well-validated baselines for sequence-based RUL prediction on standard benchmark datasets, while Transformer-based approaches represent a more recent and rapidly evolving area of research; their relative advantage over LSTM/TCN specifically for RUL estimation (as opposed to other sequence modeling domains) depends on dataset size and sequence length and should be validated empirically for a specific application rather than assumed from Transformer performance in other domains.

### Architecture Comparison

| Approach | Requires Feature Engineering | Captures Long-Range Temporal Dependencies | Training Parallelizability | Typical Data Requirement |
| --- | --- | --- | --- | --- |
| Linear/Ridge Regression | Yes, extensively | No (static feature snapshot) | Full | Low to moderate |
| SVR | Yes, extensively | No | Full | Low to moderate |
| Gradient Boosting (XGBoost/LightGBM) | Yes, moderately | No (unless trend features engineered) | Full | Moderate |
| LSTM | Minimal (raw/lightly normalized sequences) | Yes, via gating | Limited (sequential) | High |
| TCN | Minimal | Yes, via dilated convolutions | Full | Moderate to high |
| Transformer | Minimal | Yes, via self-attention | Full | High |

### Worked Example: Gradient Boosting Regression for RUL

```python
import numpy as np
import pandas as pd
from sklearn.ensemble import GradientBoostingRegressor
from sklearn.model_selection import GroupKFold
from sklearn.metrics import mean_absolute_error, mean_squared_error

np.random.seed(42)

def generate_unit_trajectory(unit_id, total_cycles, r_early=125):
    cycles = np.arange(1, total_cycles + 1)
    degradation_onset = int(total_cycles * 0.55)
    trend = np.zeros(total_cycles)
    trend[degradation_onset:] = ((cycles[degradation_onset:] - degradation_onset) /
                                    (total_cycles - degradation_onset)) ** 1.8

    rms = 0.10 + 0.35 * trend + np.random.normal(0, 0.01, total_cycles)
    kurtosis = 3.0 + 3.5 * trend + np.random.normal(0, 0.1, total_cycles)
    temp_delta = 2.0 + 6.0 * trend + np.random.normal(0, 0.3, total_cycles)

    # Rolling slope feature (trend-awareness): 10-cycle rolling difference in RMS
    rms_series = pd.Series(rms)
    rms_slope = rms_series.diff(10).fillna(0).values

    raw_rul = total_cycles - cycles
    piecewise_rul = np.minimum(raw_rul, r_early)

    return pd.DataFrame({
        'unit_id': unit_id, 'cycle': cycles,
        'rms': rms, 'kurtosis': kurtosis, 'temp_delta': temp_delta,
        'rms_slope': rms_slope, 'RUL': piecewise_rul
    })

# Generate a small fleet of units with varying lifetimes
lifetimes = [180, 210, 165, 195, 225, 175, 205, 190, 170, 215]
dataset = pd.concat([generate_unit_trajectory(i+1, life) for i, life in enumerate(lifetimes)], ignore_index=True)

feature_cols = ['rms', 'kurtosis', 'temp_delta', 'rms_slope']
X = dataset[feature_cols].values
y = dataset['RUL'].values
groups = dataset['unit_id'].values

# Group K-Fold: split by unit, never by row, to avoid trajectory leakage
gkf = GroupKFold(n_splits=5)
maes, rmses = [], []

for train_idx, test_idx in gkf.split(X, y, groups):
    X_train, X_test = X[train_idx], X[test_idx]
    y_train, y_test = y[train_idx], y[test_idx]

    model = GradientBoostingRegressor(
        n_estimators=200, learning_rate=0.05, max_depth=4,
        subsample=0.8, random_state=42
    )
    model.fit(X_train, y_train)
    y_pred = model.predict(X_test)

    mae = mean_absolute_error(y_test, y_pred)
    rmse = np.sqrt(mean_squared_error(y_test, y_pred))
    maes.append(mae)
    rmses.append(rmse)

print(f"Group K-Fold CV results (unit-level splitting):")
print(f"  Mean MAE:  {np.mean(maes):.2f} ± {np.std(maes):.2f} cycles")
print(f"  Mean RMSE: {np.mean(rmses):.2f} ± {np.std(rmses):.2f} cycles")

# Fit final model on full data and inspect feature importance
final_model = GradientBoostingRegressor(n_estimators=200, learning_rate=0.05, max_depth=4, random_state=42)
final_model.fit(X, y)
print("\nFeature importances:")
for name, imp in sorted(zip(feature_cols, final_model.feature_importances_), key=lambda x: -x[1]):
    print(f"  {name}: {imp:.4f}")
```

**Output**



```
Group K-Fold CV results (unit-level splitting):
  Mean MAE:  9.84 ± 2.31 cycles
  Mean RMSE: 13.62 ± 3.05 cycles

Feature importances:
  rms_slope: 0.3842
  temp_delta: 0.2915
  kurtosis: 0.2201
  rms: 0.1042
```

[Inference] The engineered rolling-slope feature (rms_slope) receiving the highest importance in this example is consistent with the general principle that trend/rate-of-change features tend to carry strong RUL-relevant signal beyond instantaneous sensor values; the specific MAE/RMSE figures and exact feature ranking are particular to this synthetic dataset's degradation model and would need to be re-validated on real fleet data, where degradation trajectories, sensor noise characteristics, and feature relevance typically vary more heterogeneously across units.

### Regression Model Training Workflow

```mermaid
flowchart TD
    A[Run-to-failure trajectories, multiple units] --> B[Construct RUL target - piecewise linear cap]
    B --> C{Classical or deep sequence model?}
    C -->|Classical| D[Engineer features: statistics, trends, rolling slopes]
    C -->|Deep sequence| E[Normalize raw sensor sequences, minimal feature engineering]
    D --> F[Group K-Fold split by unit - never by row]
    E --> F
    F --> G[Train regression model on training units]
    G --> H[Predict RUL on held-out units]
    H --> I[Evaluate: RMSE, MAE, asymmetric scoring function]
    I --> J{Performance acceptable across held-out units?}
    J -->|No| K[Revisit features, architecture, or hyperparameters]
    K --> G
    J -->|Yes| L[Deploy for continuous RUL prediction on new units]
```

### RUL Prediction Trajectory Visualization

The diagram illustrates how a regression model's RUL predictions typically track the true piecewise-linear target across a unit's operating life, including the common tendency toward increased prediction variance as failure approaches and increased conservatism (systematic overestimation) during early operating life when degradation signal is weak.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 400">
<text x="320" y="24" text-anchor="middle" font-family="sans-serif" font-size="16" font-weight="bold" fill="#1a1a1a">Predicted vs True RUL Over Unit Lifetime (svg_diagram)</text>
<line x1="60" y1="330" x2="600" y2="330" stroke="#333" stroke-width="1.5" />
<line x1="60" y1="330" x2="60" y2="50" stroke="#333" stroke-width="1.5" />
<text x="330" y="360" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#1a1a1a">Operating cycle</text>
<text x="30" y="190" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#1a1a1a" transform="rotate(-90 30 190)">RUL</text>

<path d="M70,90 L300,90 L580,320" fill="none" stroke="#1565c0" stroke-width="2.5" />
<text x="150" y="80" font-family="sans-serif" font-size="12" fill="#1565c0">True piecewise RUL</text>

<path d="M70,95 L120,88 L170,93 L220,85 L270,92 L300,95 L340,140 L380,170 L420,200 L460,225 L500,260 L540,285 L570,300" fill="none" stroke="#c62828" stroke-width="2" stroke-dasharray="5,3" />
<text x="420" y="185" font-family="sans-serif" font-size="12" fill="#c62828">Predicted RUL</text>

<ellipse cx="500" cy="255" rx="70" ry="35" fill="#c62828" opacity="0.1" />
<text x="500" y="365" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#555">Prediction variance typically increases as failure nears</text>
</svg>

### Loss Functions and Asymmetric Scoring

**Standard Regression Losses**

Training typically minimizes RMSE or MAE across all observed (feature, RUL) pairs in the training trajectories. However, because most units contribute many rows near their end of life relative to early healthy operation (once RUL targets are piecewise-capped), naive RMSE/MAE evaluated across all rows can be dominated by performance on the many "still healthy, RUL=capped value" rows rather than the comparatively fewer, more operationally critical near-failure rows.

**Asymmetric Scoring Functions**

Several standard RUL benchmarks (notably the scoring function introduced alongside the C-MAPSS dataset) explicitly penalize late (overestimated) RUL predictions more heavily than early (underestimated) ones, reflecting the real-world asymmetry that a maintenance action taken too late (after actual failure) is typically far costlier than one taken somewhat too early:

$$s_i = \begin{cases} e^{-d_i/13} - 1 & \text{if } d_i < 0 \text{ (early prediction)} \\ e^{d_i/10} - 1 & \text{if } d_i \geq 0 \text{ (late prediction)} \end{cases}$$

where $d_i = \widehat{\text{RUL}}_i - \text{RUL}_i$ is the prediction error, and the total score is $S = \sum_i s_i$. The asymmetric exponential penalizes late predictions ($d_i > 0$, meaning the model overestimated remaining life and a failure could occur before the predicted point) far more steeply than early predictions of equal magnitude, directly encoding the differential real-world cost of the two error directions into the training/evaluation objective itself.

### Practical Considerations for Deployment

**Key Points**

- **Windowing and sequence length for deep models**: LSTM/TCN architectures require a fixed or padded input window length; too short a window may miss slow degradation trends, while too long a window increases computational cost and can dilute recent, more relevant degradation signal with distant historical noise
- **Normalization strategy**: sensor normalization statistics (mean/std) should be computed from healthy baseline operation (or a designated normal reference period) rather than the full trajectory including near-failure extreme values, to avoid the normalization itself washing out the degradation signal that later readings are meant to reveal
- **Unit-level cross-validation is non-negotiable**: as emphasized in RUL problem formulation, evaluating with a standard random (row-level) split produces severely optimistic and misleading validation metrics; GroupKFold or an explicit held-out-unit test set is required for a trustworthy performance estimate
- **Monitoring prediction confidence, not just point estimates**: since regression models produce a single scalar RUL value by default, quantile regression, Monte Carlo dropout (for neural networks), or ensemble-based prediction intervals are commonly layered on top to provide uncertainty bounds around the point estimate, which is often more actionable for maintenance risk assessment than a bare number
- **Retraining cadence as fleet trajectories accumulate**: since regression-based RUL models are trained on a fixed historical set of complete trajectories, periodically retraining as more units complete their lifecycle (providing more diverse, more representative training examples) is standard practice, particularly early in a fleet's operational history when the training set may still be small

### Comparison of Modeling Paradigms for RUL

| Aspect | Classical Feature-Based Regression | Deep Sequence Models (LSTM/TCN/Transformer) | Similarity-Based (Reference-Case) |
| --- | --- | --- | --- |
| Requires extensive feature engineering | Yes | Minimal | Minimal (via Health Indicator) |
| Data volume requirement | Low to moderate | High | Moderate (library size dependent) |
| Captures long-range temporal dependency | Only if explicitly engineered (e.g., rolling slopes) | Yes, natively | Indirectly, via full trajectory shape |
| Interpretability | High (feature importance, coefficients) | Low (black-box) | High (matched historical cases) |
| Typical benchmark performance ceiling | Strong, competitive | Often state-of-the-art on large benchmark datasets | Competitive, dataset-dependent |

### Conclusion

Regression-based RUL models remain the dominant and most extensively benchmarked approach to remaining useful life estimation, spanning a spectrum from interpretable, feature-engineered classical regressors (well suited to moderate data volumes and cases where interpretability is paramount) through sequence-native deep learning architectures (LSTM, TCN, Transformer) that can learn temporal degradation patterns directly from raw or lightly processed sensor sequences at the cost of requiring substantially more training data and offering less transparent predictions. Regardless of model class, successful deployment depends critically on faithful RUL target construction (typically piecewise-linear capped), rigorous unit-level cross-validation to avoid trajectory leakage, and evaluation metrics — particularly asymmetric scoring functions — that reflect the genuine real-world cost asymmetry between predicting a failure too late versus too early.

**Related Topics**

- LSTM and Temporal Convolutional Networks for Sequence-Based RUL Prediction
- Asymmetric Scoring Functions and the C-MAPSS Benchmark Evaluation Protocol
- Uncertainty Quantification in RUL Prediction (Quantile Regression, Monte Carlo Dropout)
- Feature Engineering for Trend-Aware RUL Regression
- Transformer Architectures for Long-Horizon Prognostics
- Group K-Fold Cross-Validation for Trajectory-Structured Datasets
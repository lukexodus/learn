## Evaluation Metrics for RUL Prediction

### Overview

Evaluating Remaining Useful Life (RUL) predictions requires more than standard regression metrics. Because RUL prediction feeds directly into maintenance decisions, the cost of prediction error is asymmetric: predicting a longer RUL than the true value (late prediction) risks unexpected failure and safety incidents, while predicting a shorter RUL than the true value (early prediction) is comparatively safe but incurs unnecessary maintenance cost. Metric selection must reflect this asymmetry, alongside standard measures of accuracy and calibration.

### Symmetric Regression Metrics

**Key Points**

- **Mean Absolute Error (MAE)**: Average absolute deviation between predicted and true RUL, in the same units as RUL (cycles, hours). Treats early and late errors identically.

$$\text{MAE} = \frac{1}{N}\sum_{i=1}^{N} |y_i - \hat{y}_i|$$

- **Root Mean Squared Error (RMSE)**: Penalizes large deviations more heavily than MAE due to squaring, making it sensitive to outlier predictions.

$$\text{RMSE} = \sqrt{\frac{1}{N}\sum_{i=1}^{N} (y_i - \hat{y}_i)^2}$$

- **Mean Absolute Percentage Error (MAPE)**: Normalizes error relative to the true value, useful for comparing performance across assets with different nominal lifespans, but numerically unstable as true RUL approaches zero (near end-of-life, where accuracy matters most).

$$\text{MAPE} = \frac{100\%}{N}\sum_{i=1}^{N} \left|\frac{y_i - \hat{y}_i}{y_i}\right|$$

- **$R^2$ (Coefficient of Determination)**: Proportion of variance in true RUL explained by the model. Useful as a global fit summary but insensitive to the late-vs-early asymmetry central to PdM.

These symmetric metrics are standard starting points but are insufficient on their own for maintenance-relevant evaluation, since none of them penalize late predictions more than early ones despite the differing real-world consequences.

### Asymmetric Scoring Functions

#### PHM08 / C-MAPSS Scoring Function

Introduced for the 2008 PHM Society Data Challenge and widely adopted as the de facto standard for turbofan engine RUL benchmarks (C-MAPSS dataset), this scoring function applies an exponential penalty that is steeper for late predictions ($\hat{y}_i > y_i$, i.e., predicted RUL exceeds true RUL) than for early predictions.

Let $d_i = \hat{y}_i - y_i$ (predicted minus true RUL):

$$s_i =
\begin{cases}
e^{-d_i/13} - 1, & d_i < 0 \text{ (early prediction)} \\
e^{d_i/10} - 1, & d_i \geq 0 \text{ (late prediction)}
\end{cases}$$



$$S = \sum_{i=1}^{N} s_i$$

The asymmetric denominators (13 for early, 10 for late) mean a late prediction of a given magnitude is penalized more severely than an early prediction of the same magnitude—directly encoding the operational preference for conservative (early) RUL estimates. A key limitation is that this score grows unbounded and is dominated by the worst few outlier predictions, making it sensitive to a small number of badly late estimates and less interpretable in isolation than MAE/RMSE. It is standard practice to report the PHM08 score alongside RMSE, since the score alone does not convey typical-case accuracy.

#### Asymmetric Linear/Piecewise Loss

A simpler alternative applies different linear weights to over- and under-prediction, similar in spirit to quantile/pinball loss but fixed rather than quantile-indexed:

$$L(y, \hat{y}) =
\begin{cases}
\alpha \cdot (y - \hat{y}), & \hat{y} < y \\
\beta \cdot (\hat{y} - y), & \hat{y} \geq y
\end{cases}
\quad \text{with } \beta > \alpha$$

This is more interpretable and less outlier-dominated than the exponential PHM08 score, at the cost of not modeling the accelerating risk of increasingly late predictions.

### Prognostic Horizon-Based Metrics

These metrics evaluate not a single-point prediction but the full RUL trajectory as it's re-estimated across the asset's operating life, which is closer to how RUL models are actually consumed in deployment (repeated inference as new sensor data arrives).

- **Prognostic Horizon (PH)**: The number of time steps before the true failure point at which the prediction first falls—and remains—within a specified accuracy bound (e.g., ±20% of true RUL). A longer prognostic horizon means the model gives actionable warning earlier.
- **$\alpha$-$\lambda$ Accuracy**: Assesses whether the prediction at a specific fraction $\lambda$ of the asset's life falls within an $\alpha$-bound (e.g., ±20%) of the true RUL at that point. Commonly evaluated at multiple $\lambda$ values (e.g., 0.5, 0.7, 0.9 of true life) to characterize how accuracy evolves as failure approaches.
- **Convergence**: Measures how quickly and consistently the sequence of RUL predictions—re-estimated at every new observation—converges toward the true RUL as more data becomes available, typically computed as a normalized area between the prediction curve and the ground truth ramp.
- **Relative Accuracy (RA)**: Accuracy of the RUL estimate at a given time, normalized by the true RUL at that time, allowing comparison of prognostic performance across the degradation trajectory rather than only at a single fixed point.

These trajectory-based metrics are the standard in the PHM (Prognostics and Health Management) community precisely because they capture whether a model becomes confidently accurate *early enough* to be operationally useful, which a single end-of-sequence point metric cannot.

### Probabilistic / Distributional Metrics

When RUL predictions are distributions or intervals rather than point estimates, evaluation requires metrics from the uncertainty quantification literature:

- **Prediction Interval Coverage Probability (PICP)**: Fraction of true RUL values falling within the predicted interval; should match the nominal confidence level for a well-calibrated model.
- **Prediction Interval Normalized Average Width (PINAW)**: Measures sharpness of the interval; narrower is better given adequate coverage.
- **Continuous Ranked Probability Score (CRPS)**: A proper scoring rule evaluating the entire predicted distribution against the observed outcome, generalizing MAE to probabilistic forecasts.
- **Negative Log-Likelihood (NLL)**: Penalizes both poor point accuracy and poor calibration of the predicted distribution's spread; standard training and evaluation objective for Gaussian/parametric probabilistic heads.

Refer to the formal treatment of PICP, PINAW, and CRPS under Uncertainty Quantification in RUL Estimates for calculation details and calibration diagnostics.

### Comparison Table

| Metric | Penalizes Late > Early? | Sensitive to Outliers | Captures Trajectory | Typical Use |
| --- | --- | --- | --- | --- |
| MAE | No | Low | No | Baseline accuracy |
| RMSE | No | High | No | Baseline accuracy, outlier-sensitive |
| MAPE | No | Medium | No | Cross-asset comparison |
| PHM08 Score | Yes (exponential) | Very High | No | C-MAPSS benchmark standard |
| Asymmetric Linear Loss | Yes (linear) | Medium | No | Interpretable asymmetric cost |
| Prognostic Horizon | Implicit | Low | Yes | Early-warning usefulness |
| $\alpha$-$\lambda$ Accuracy | No (symmetric bound) | Low | Yes | Life-fraction accuracy |
| PICP / PINAW | N/A | Low | Depends | Interval calibration |
| CRPS | No | Medium | No | Full distribution scoring |

### Example

```python
import numpy as np

def phm08_score(y_true, y_pred):
    d = y_pred - y_true
    s = np.where(d < 0, np.exp(-d / 13) - 1, np.exp(d / 10) - 1)
    return np.sum(s)

def rmse(y_true, y_pred):
    return np.sqrt(np.mean((y_true - y_pred) ** 2))

y_true = np.array([30, 45, 20, 60])
y_pred_early = np.array([25, 38, 15, 50])   # under-predicts (safe side)
y_pred_late  = np.array([35, 52, 25, 70])   # over-predicts (risky side)

print("RMSE (early-biased):", rmse(y_true, y_pred_early))
print("RMSE (late-biased):", rmse(y_true, y_pred_late))
print("PHM08 (early-biased):", phm08_score(y_true, y_pred_early))
print("PHM08 (late-biased):", phm08_score(y_true, y_pred_late))
```

Despite the two prediction sets having comparable RMSE (similar magnitude of deviation), the PHM08 score for `y_pred_late` is substantially higher, correctly reflecting the greater operational risk of over-predicting RUL by the same magnitude.

### Mermaid: Metric Selection Decision Flow

```mermaid
flowchart TD
    A[RUL model output type] --> B{Point estimate or distribution?}
    B -->|Point estimate| C{Need asymmetric cost modeling?}
    B -->|Distribution / interval| D[Use PICP, PINAW, CRPS, NLL]
    C -->|Yes| E[Use PHM08 score or asymmetric linear loss]
    C -->|No| F[Use MAE / RMSE / MAPE]
    E --> G{Evaluating trajectory across life?}
    F --> G
    G -->|Yes| H[Use Prognostic Horizon, alpha-lambda accuracy]
    G -->|No| I[Report single end-of-sequence metric]
```

### Common Pitfalls

- Reporting only RMSE on a benchmark like C-MAPSS without the PHM08 score—RMSE alone does not reflect the standard competition/benchmark evaluation criterion and understates the cost of late predictions.
- Using MAPE near end-of-life predictions, where true RUL approaches zero and the percentage error becomes numerically unstable or explodes.
- Evaluating only a single final-cycle prediction rather than the full re-estimated trajectory, which hides whether the model gives useful early warning or only becomes accurate at the last possible moment.
- Comparing PHM08 scores across datasets with different RUL scales or piecewise-linear degradation windowing without controlling for those differences, since the exponential score's absolute magnitude is scale-sensitive [Inference — comparability depends on matching preprocessing conventions across studies].

**Related Topics**

- Uncertainty Quantification in RUL Estimates
- Benchmark Datasets: C-MAPSS, PHM08, PHM12 Bearing Dataset
- Piecewise-Linear RUL Target Construction
- Health Indicator Construction for Prognostics
- Run-to-Failure Trajectory Modeling
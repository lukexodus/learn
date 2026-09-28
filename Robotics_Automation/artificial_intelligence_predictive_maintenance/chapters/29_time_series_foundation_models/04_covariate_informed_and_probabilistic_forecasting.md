## Covariate Informed and Probabilistic Forecasting

### Overview

Covariate informed forecasting incorporates auxiliary explanatory variables — beyond the historical values of the target time series itself — into a forecasting model to improve accuracy and capture causal or correlated drivers of future behavior. Probabilistic forecasting produces a full predictive distribution or quantile set over future values, rather than a single deterministic point estimate, explicitly representing forecast uncertainty. These two concepts are frequently combined in modern forecasting systems, including the time series foundation models introduced under Foundation Models for Time Series Forecasting, and together they materially improve the operational usefulness of forecasts for predictive maintenance decision-making, building on the zero-shot and few-shot forecasting mechanics described under Zero Shot and Few Shot Forecasting with Pretrained Transformers.

### Covariate Informed Forecasting

**Types of Covariates**

- **Known future covariates**: variables whose future values are known in advance at forecast time, such as scheduled production output targets, planned maintenance windows, or scheduled load changes. These can be provided as inputs across the entire forecast horizon, not just the historical context window.
- **Unknown future covariates (observed only historically)**: variables that are only available up to the current time, such as ambient temperature or humidity readings, where only historical values can inform the model, and future values are not available as direct inputs (though they may themselves be forecast by a separate process).
- **Static covariates**: variables that do not change over time for a given series, such as machine model, installation site, sensor type, or manufacturing batch, providing context that distinguishes one time series from another within a shared model.

$$\hat{y}(t+\Delta) = f\big(\mathbf{y}_{t-w:t}, \, \mathbf{z}^{known}_{t-w:t+\Delta}, \, \mathbf{z}^{unknown}_{t-w:t}, \, \mathbf{s}\big)$$

where $\mathbf{y}_{t-w:t}$ is the historical target series, $\mathbf{z}^{known}$ spans both history and the future horizon (known future covariates), $\mathbf{z}^{unknown}$ is only available historically, and $\mathbf{s}$ represents static covariates.

```mermaid
flowchart TD
    A["Covariate Informed Forecasting Model"] --> B["Historical Target Series"]
    A --> C["Known Future Covariates<br/>(scheduled load, planned maintenance windows)"]
    A --> D["Unknown Future Covariates<br/>(ambient temperature, humidity - historical only)"]
    A --> E["Static Covariates<br/>(machine model, site, sensor type)"]

    B --> F["Forecasting Model"]
    C --> F
    D --> F
    E --> F

    F --> G["Point or Probabilistic Forecast<br/>over Future Horizon"]
```

**Relevance to Predictive Maintenance**

- **Operational schedule as known future covariates**: planned production schedules, known load profiles, or scheduled maintenance events directly affect expected future sensor behavior (e.g., a scheduled increase in production throughput will predictably raise motor current draw and temperature), and incorporating this information generally improves forecast accuracy relative to a model that only sees the raw historical target series.
- **Environmental conditions as unknown future covariates**: ambient temperature, humidity, or other environmental factors often correlate with sensor readings (e.g., thermal sensors are affected by ambient temperature independent of asset health) but cannot be known with certainty in advance; incorporating their historical values still helps the model learn and account for this relationship.
- **Fleet-wide modeling via static covariates**: a single forecasting model trained across an entire fleet of similar assets can use static covariates (machine model, installation site, manufacturing batch) to differentiate behavior across the fleet while sharing statistical strength across all assets, connecting to the multi-source and fleet-scale considerations discussed under Domain Adaptation Across Machines and Operating Conditions.

**Key Points**

- Properly separating known future covariates from unknown/historical-only covariates is an important modeling distinction, since providing a covariate as "known" when its future values are not actually available at inference time constitutes data leakage and will produce unrealistically optimistic backtesting results that do not reflect true production performance.
- Not all forecasting architectures support all three covariate types natively; model-specific documentation should be checked, since covariate handling capabilities vary across both classical forecasting frameworks (such as gradient boosted quantile regression pipelines) and time series foundation models. [Unverified: covariate support specifically within time series foundation models is an actively evolving area, and current documentation for the specific model in use should be consulted rather than assuming a fixed capability set.]

### Probabilistic Forecasting

**Motivation**

A point forecast provides a single expected value but no information about the confidence or range of plausible outcomes. In predictive maintenance, this is a significant limitation: a forecasted sensor value close to a failure threshold carries very different operational implications depending on whether the surrounding uncertainty is narrow (high confidence the threshold will or will not be crossed) or wide (substantial risk either way). Probabilistic forecasting addresses this by producing a full predictive distribution, or a discrete set of quantiles approximating that distribution, over future values.

**Common Probabilistic Forecasting Representations**

- **Quantile forecasts**: the model predicts specific quantiles (e.g., 10th, 50th, 90th percentile) of the future value distribution at each forecast timestep, trained using quantile (pinball) loss:

$$\mathcal{L}_\tau(y, \hat{y}_\tau) = \begin{cases} \tau(y - \hat{y}_\tau) & \text{if } y \geq \hat{y}_\tau \\ (1-\tau)(\hat{y}_\tau - y) & \text{if } y < \hat{y}_\tau \end{cases}$$

where $\tau$ is the target quantile level (e.g., $\tau = 0.9$ for the 90th percentile).

- **Parametric distributional forecasts**: the model predicts the parameters of an assumed distribution family (e.g., mean and variance of a Gaussian, or parameters of a more flexible distribution) at each future timestep, from which any desired quantile or interval can be derived analytically.
- **Sample-based (generative) forecasts**: the model generates multiple plausible future trajectories (samples) rather than explicit quantiles or distributional parameters, from which empirical quantiles, intervals, or other statistics can be computed directly from the sample set. This is the approach used by tokenization-based models such as Chronos, which can generate multiple discrete future token sequences and convert them back into a distribution over continuous values.

**Key Points**

- Sample-based approaches are particularly flexible because they naturally support computing any downstream statistic of interest (arbitrary quantiles, probability of threshold crossing, expected time-to-threshold) directly from the generated samples, without requiring the model to have been explicitly trained to output that specific statistic.
- Quantile forecasts trained via pinball loss provide direct, interpretable prediction intervals but require the specific quantile levels of interest to be chosen at training time (though many implementations support requesting arbitrary quantile levels at inference time from an underlying continuous representation).

### Worked Example: Covariate-Informed Probabilistic Forecast for Compressor Health

**Scenario**: forecasting compressor discharge temperature, which is affected by scheduled production load (a known future covariate) and ambient temperature (an unknown future covariate, available only historically), across a fleet of compressors distinguished by installation site (a static covariate).

```python
import numpy as np
import pandas as pd

# Illustrative structure for a covariate-informed probabilistic
# forecasting pipeline (exact API varies by specific library/model)

historical_target = compressor_data["discharge_temp"].values
known_future_covariate = production_schedule["planned_load"].values  # spans history + future horizon
historical_ambient_temp = weather_data["ambient_temp"].values         # historical only
static_covariates = {"site": "Plant_B", "compressor_model": "XR-450"}

forecast_result = covariate_forecasting_model.predict(
    target_history=historical_target,
    known_future=known_future_covariate,
    historical_covariates={"ambient_temp": historical_ambient_temp},
    static_covariates=static_covariates,
    prediction_length=48,
    quantile_levels=[0.05, 0.5, 0.95],
)

median_forecast = forecast_result["q_0.5"]
lower_90pct_interval = forecast_result["q_0.05"]
upper_90pct_interval = forecast_result["q_0.95"]

# Downstream: probability that forecast exceeds failure threshold
failure_threshold = 145.0  # degrees, per equipment specification
threshold_exceedance_risk = np.mean(forecast_result["samples"] > failure_threshold, axis=0)
```

**Output**

`median_forecast` provides the expected discharge temperature trajectory over the next 48 timesteps, informed by the known planned production load schedule and the historical relationship with ambient temperature. `lower_90pct_interval` and `upper_90pct_interval` bound a 90% prediction interval, and `threshold_exceedance_risk` provides an explicit, per-timestep probability of exceeding the engineering failure threshold, directly usable for risk-informed maintenance scheduling. [Unverified: the specific API structure shown is illustrative; exact method signatures and covariate-handling interfaces vary meaningfully across forecasting libraries and should be verified against current documentation before implementation.]

### Evaluating Probabilistic Forecasts

Standard point-forecast metrics (RMSE, MAE) are insufficient for evaluating probabilistic forecasts, since they do not assess whether the predicted uncertainty bounds are well-calibrated. Dedicated metrics include:

- **Pinball (quantile) loss**: directly measures the accuracy of specific predicted quantiles against realized values, averaged across the quantile levels of interest.
- **Continuous Ranked Probability Score (CRPS)**: a proper scoring rule measuring the overall quality of a full predicted distribution against the realized value, generalizing MAE to the probabilistic setting and rewarding both accuracy and appropriately calibrated sharpness (narrower intervals when justified, wider intervals when warranted).
- **Prediction interval coverage probability (PICP)**: checks whether the realized values fall within the predicted interval at the expected rate (e.g., a nominal 90% interval should contain the true value approximately 90% of the time across many forecasts); systematic over- or under-coverage indicates the model's uncertainty estimates are poorly calibrated.
- **Interval sharpness**: among models with comparable coverage, narrower (sharper) intervals are generally preferred, since overly wide intervals, while technically well-calibrated, provide less operationally useful information.

**Key Points**

- Calibration and sharpness represent a joint evaluation criterion: a model that always predicts an extremely wide interval will achieve excellent coverage but poor sharpness and limited operational usefulness, while a model with narrow but poorly calibrated intervals provides false confidence; both dimensions should be assessed together rather than in isolation.

### Application to Predictive Maintenance Decision-Making

- **Risk-informed maintenance scheduling**: rather than reacting only to a point forecast crossing a threshold, maintenance can be prioritized based on the probability of threshold exceedance within a given window, allowing more nuanced triage across a large fleet of assets with varying uncertainty levels.
- **Confidence-weighted alerting**: alerts or work orders can be generated with an associated confidence level, allowing maintenance teams to distinguish high-confidence, urgent signals from lower-confidence, exploratory signals warranting further monitoring rather than immediate action.
- **Integration with hybrid prognostics**: probabilistic trajectory forecasts feed directly into the uncertainty quantification considerations discussed under Hybrid Prognostics Approaches, where combined physics- and data-driven RUL uncertainty is essential for risk-informed decision-making.
- **Covariate-informed scenario planning**: because known future covariates (such as planned production schedules) can be varied as model inputs, covariate-informed forecasting models support "what-if" scenario analysis — for example, forecasting how a planned increase in production load would be expected to affect equipment health trajectories before that load change is actually implemented.

### Common Challenges

- **Covariate leakage in backtesting**: as noted above, incorrectly treating a covariate as "known in the future" during historical backtesting when it would not actually have been available at true inference time produces inflated, unrealistic performance estimates that do not hold in production.
- **Miscalibrated uncertainty estimates**: probabilistic forecasts, particularly from complex deep learning models, are not automatically well-calibrated simply because they output a distribution; calibration should be explicitly evaluated (via PICP or similar metrics) rather than assumed, and post-hoc calibration techniques (e.g., conformal prediction) may be needed if raw model outputs are found to be poorly calibrated.
- **Covariate quality and availability in production**: a model that performs well in backtesting using clean, complete historical covariate data can underperform in production if the corresponding real-time covariate feeds are unreliable, delayed, or subject to data quality issues, a distinct concern from the target time series' own data quality.
- **Increased modeling complexity**: incorporating covariates and probabilistic outputs generally increases model and pipeline complexity relative to simple univariate point forecasting, and this added complexity should be justified by a demonstrated improvement in forecast accuracy or decision-usefulness for the specific application, rather than adopted by default.

### Best Practices

- Rigorously distinguish known future covariates from historical-only covariates during both model design and backtesting, ensuring backtest evaluation only uses information that would genuinely have been available at each historical forecast origin.
- Prefer probabilistic over point forecasts for predictive maintenance applications where threshold-crossing risk or maintenance scheduling decisions are involved, given the direct decision-relevance of calibrated uncertainty bounds.
- Explicitly evaluate probabilistic forecast calibration (via PICP or similar coverage checks) in addition to standard sharpness/accuracy metrics (CRPS, pinball loss), rather than assuming a model's predicted intervals are trustworthy by default.
- Validate that covariate data pipelines are as reliable and low-latency in production as they were in the historical backtesting data, since covariate data quality issues in deployment can silently degrade forecast quality even when the underlying model remains unchanged.
- Use scenario analysis capabilities of covariate-informed models to support proactive maintenance planning around known future operational changes, rather than only reacting to forecasts based on business-as-usual conditions.

**Related Topics**

- Foundation Models for Time Series Forecasting
- Zero Shot and Few Shot Forecasting with Pretrained Transformers
- Distinguishing Failure Event Prediction from Degradation Trajectory Forecasting
- Hybrid Prognostics Approaches
- Uncertainty Quantification and Conformal Prediction
- Anomaly Detection Using Forecast Residuals
- Domain Adaptation Across Machines and Operating Conditions
- Scenario Planning and What-If Analysis for Maintenance Scheduling
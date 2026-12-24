## Distinguishing Failure Event Prediction from Degradation Trajectory Forecasting

### Overview

Failure event prediction and degradation trajectory forecasting are two distinct problem formulations within predictive maintenance that are frequently conflated but require different data, modeling approaches, evaluation metrics, and are suited to different operational decisions. Failure event prediction frames the problem as predicting whether and/or when a discrete failure event will occur, typically as a classification or time-to-event problem. Degradation trajectory forecasting frames the problem as predicting the future evolution of a continuous health indicator over time, typically as a regression or time-series forecasting problem. Understanding this distinction is essential when selecting between the time series foundation models introduced under Foundation Models for Time Series Forecasting, the classification-oriented approaches common in fault diagnosis, and the trajectory-based approaches central to Hybrid Prognostics Approaches.

### Formal Distinction

**Failure event prediction** typically takes one of these forms:

- **Binary classification**: will a failure occur within a specified future time window (e.g., "will this bearing fail within the next 14 days")? Output is a probability $P(\text{failure within window} \mid \mathbf{x})$.
- **Time-to-event / survival analysis**: what is the probability distribution over the time until failure occurs, often explicitly handling censored observations (assets still operating without having failed by the end of the observation period)?
- **Multi-class event classification**: which specific failure mode is about to occur, among several possible discrete failure categories?

**Degradation trajectory forecasting** takes the form:

$$\hat{h}(t + \Delta) = f(\mathbf{h}_{t-w:t}, \mathbf{x}_{t-w:t})$$

where $h(t)$ is a continuous health indicator (e.g., vibration RMS trend, capacity fade percentage, crack length, insulation resistance), $\mathbf{h}_{t-w:t}$ is the recent history of that indicator over a window of length $w$, and the model forecasts its value at a future time $t + \Delta$. Remaining Useful Life is then typically derived by projecting this trajectory forward until it crosses a defined failure threshold, as described under Hybrid Prognostics Approaches.

```mermaid
flowchart TD
    A["Predictive Maintenance Prediction Task"] --> B{"What is being predicted?"}
    B -->|"Discrete event occurrence/timing"| C["Failure Event Prediction"]
    B -->|"Continuous health signal evolution"| D["Degradation Trajectory Forecasting"]

    C --> C1["Binary Classification<br/>(fail within window Y/N)"]
    C --> C2["Survival Analysis<br/>(time-to-event distribution)"]
    C --> C3["Multi-class Fault Classification<br/>(which failure mode)"]

    D --> D1["Point Forecasting<br/>(expected future health value)"]
    D --> D2["Probabilistic Forecasting<br/>(distribution over future values)"]
    D --> D3["RUL Derivation<br/>(threshold-crossing time from trajectory)"]
```

### Key Structural Differences

| Aspect | Failure Event Prediction | Degradation Trajectory Forecasting |
| --- | --- | --- |
| Output type | Discrete (probability of event, class label, or time-to-event distribution) | Continuous (forecasted health indicator value(s) over time) |
| Label requirement | Requires labeled failure events (or censoring information) | Requires a continuous health indicator, which may or may not require observed failures to define |
| Handles right-censoring | Explicitly, via survival analysis techniques (if using that formulation) | Not directly — degradation forecasting typically assumes the trajectory continues to be observable |
| Typical algorithms | Logistic regression, gradient boosted classifiers, survival models (Cox, Weibull AFT), deep survival models | Time-series forecasting models, including time series foundation models, ARIMA, state-space models, RNN/Transformer forecasters |
| Relationship to RUL | Time-to-event output can be interpreted directly as an RUL distribution | RUL is derived indirectly, by projecting the forecasted trajectory to a failure threshold |
| Sensitivity to threshold definition | Threshold (what counts as "failure" or the prediction window) is defined at problem formulation time | Threshold (what health indicator level constitutes failure) can be adjusted post hoc without retraining the forecasting model |

### Why the Distinction Matters

**Key Points**

- **Data requirements differ substantially**: failure event prediction fundamentally requires labeled examples of actual failure events (or well-characterized censoring), which are often extremely scarce in industrial predictive maintenance, as discussed under Few Shot Learning for Rare Fault Types. Degradation trajectory forecasting, by contrast, can often be trained using only continuous sensor or health-indicator data, without requiring any labeled failure events at all — the model only needs to learn how the health indicator evolves over time, and the failure threshold can be defined separately based on engineering or historical criteria.
- **Operational decisions differ**: failure event prediction naturally supports binary or categorical maintenance triggers ("schedule an inspection because failure probability exceeds threshold X"), whereas degradation trajectory forecasting more naturally supports continuous-time maintenance planning ("schedule maintenance in approximately N days, when the forecasted trajectory is expected to cross the failure threshold"), which is often more directly actionable for maintenance scheduling and parts logistics.
- **Evaluation metrics differ**: failure event prediction is evaluated using classification metrics (precision, recall, F1, ROC-AUC, or a time-to-event-specific concordance index for survival models), while degradation trajectory forecasting is evaluated using regression/forecasting metrics (RMSE, MAE, quantile loss for probabilistic forecasts) computed against the actual future health indicator trajectory, in addition to downstream RUL-specific metrics described under Hybrid Prognostics Approaches (prognostic horizon, α-λ performance).
- **Foundation model applicability differs**: the time series foundation models covered under Foundation Models for Time Series Forecasting are directly applicable to degradation trajectory forecasting (forecasting a continuous health indicator), since this is structurally the same task these models are pretrained for. They are not directly applicable to failure event classification or survival analysis without substantial reformulation, since those tasks require fundamentally different output structures and loss functions.

### When Each Formulation Is More Appropriate

**Favor failure event prediction when:**

- A specific, well-defined maintenance action is triggered by crossing a discrete threshold, and the operational question is genuinely binary or categorical (e.g., "should we dispatch a technician this week").
- Historical data includes a reasonable number of labeled failure or near-failure events, sufficient to train a reliable classifier or survival model.
- The failure mechanism does not have an obvious, continuously measurable precursor health indicator, making trajectory-based forecasting difficult to formulate.
- Multiple distinct failure modes need to be distinguished, which classification-based approaches naturally support through multi-class output structures.

**Favor degradation trajectory forecasting when:**

- A continuous health indicator with a physically or statistically meaningful degradation trend exists (vibration energy, capacity fade, crack length, insulation resistance).
- Labeled failure events are scarce or entirely absent, but continuous sensor/health-indicator data is abundant — a common situation for assets that are proactively maintained before ever reaching failure.
- Maintenance planning benefits from a continuous-time estimate (an RUL trajectory with uncertainty bounds) rather than a discrete yes/no signal, supporting more nuanced scheduling and resource planning.
- Time series foundation models or other general-purpose forecasting tools are available and can be applied with minimal task-specific setup, as described under Foundation Models for Time Series Forecasting.

### Worked Example: Contrasting the Two Formulations on the Same Asset

**Scenario**: monitoring an industrial pump's bearing health using vibration RMS as a proxy health indicator, with a small number of historical bearing replacement events recorded (some preceded by actual failure, most preceded by proactive replacement before failure).

**Failure event prediction formulation**:

```python
import numpy as np
from sklearn.ensemble import GradientBoostingClassifier

# Label: did a failure event occur within the next 14 days?
# Features: recent statistical summary of vibration signal
X_features = extract_features(vibration_windows)  # RMS, kurtosis, spectral energy, etc.
y_labels = failure_within_14_days  # binary label, requires labeled failure events

clf = GradientBoostingClassifier(n_estimators=200, max_depth=4)
clf.fit(X_features, y_labels)

failure_probability = clf.predict_proba(new_feature_window)[:, 1]
```

**Degradation trajectory forecasting formulation**:

```python
# No failure event labels required — only the continuous health indicator history
vibration_rms_history = extract_rms_trend(vibration_data)  # continuous time series

# Using a time series foundation model (illustrative; see Foundation Models
# for Time Series Forecasting for library-specific implementation details)
forecast_horizon = 90  # days
forecasted_trajectory, lower_bound, upper_bound = forecast_health_indicator(
    vibration_rms_history, horizon=forecast_horizon
)

failure_threshold = 4.5  # mm/s RMS, defined by engineering standard (e.g., ISO 10816)
rul_estimate_days = np.argmax(forecasted_trajectory >= failure_threshold)
```

**Output**

The failure event prediction approach produces `failure_probability`, a direct probability that failure will occur within the specified 14-day window, requiring historical labeled failure events to have trained the classifier. The trajectory forecasting approach produces `rul_estimate_days`, an estimated number of days until the forecasted vibration trend is projected to cross a defined engineering threshold, requiring only continuous vibration history and a separately defined threshold rather than historical failure labels. [Unverified: the reliability of the threshold-crossing RUL estimate depends on both forecast accuracy over the relevant horizon and the appropriateness of the chosen failure threshold, and should be validated against whatever historical failure or replacement evidence is available.]

### Hybrid and Combined Formulations

In practice, the two formulations are frequently combined rather than used in isolation:

- **Trajectory forecasting feeding event prediction**: a forecasted degradation trajectory can be converted into a probability of failure within a given window by combining the point forecast with its uncertainty bounds (e.g., the probability mass of the forecast distribution that falls beyond the failure threshold within the window), bridging the two formulations.
- **Event prediction as a trajectory forecasting evaluation proxy**: where historical failure labels do exist, they can serve as a valuable external validation signal for a trajectory forecasting model — checking whether assets that did fail had trajectories correctly projected to cross the failure threshold near the actual failure time, even if the trajectory model itself was trained without directly using failure labels.
- **Multi-task learning**: some architectures are trained to jointly predict both a continuous trajectory and a discrete failure probability from shared underlying representations, potentially benefiting from complementary information present in each label type. [Inference: whether multi-task joint training meaningfully outperforms two separately trained specialized models is problem-dependent and should be empirically validated for a given dataset rather than assumed as a general benefit.]

### Common Pitfalls

- **Applying failure event prediction techniques where failure data is too scarce**: attempting to train a reliable failure classifier or survival model with only a handful of historical failure events frequently produces unreliable, poorly calibrated predictions; in such cases, degradation trajectory forecasting (which does not require failure labels) is often the more tractable formulation.
- **Treating trajectory-derived RUL as equivalent to a validated survival model's time-to-event output**: threshold-crossing RUL estimates derived from a forecasted trajectory carry different uncertainty characteristics than a properly calibrated survival model's output, and conflating the two without appropriate validation can lead to overconfident maintenance scheduling decisions.
- **Selecting an inappropriate failure threshold for trajectory-based RUL**: the threshold used to convert a continuous forecast into an RUL estimate is a critical modeling choice that is sometimes set arbitrarily rather than being grounded in engineering standards, historical failure evidence, or domain expert input, and can substantially bias the resulting RUL estimates if poorly chosen.
- **Assuming time series foundation models solve the failure prediction task directly**: since foundation models covered under Foundation Models for Time Series Forecasting are built for continuous forecasting, applying them naively to a discrete failure classification problem without appropriate reformulation (e.g., converting forecasts to event probabilities as described above) will generally not produce a well-calibrated classifier.

### Best Practices

- Explicitly identify which formulation the available data and operational requirements actually support before selecting a modeling approach — check whether reliable failure event labels exist in sufficient quantity, or whether only continuous health-indicator data is available.
- Where a continuous, physically or statistically meaningful health indicator exists, default toward degradation trajectory forecasting given its typically lower data requirements (no failure labels needed), applying time series foundation models where appropriate.
- Ground failure thresholds used for trajectory-based RUL derivation in established engineering standards, historical replacement/failure evidence, or explicit domain expert judgment, and document this choice clearly given its outsized influence on downstream RUL estimates.
- Where both formulations are feasible, use whatever historical failure event evidence exists as an external validation check on trajectory-based RUL estimates, even if that evidence is too sparse to train a standalone failure event classifier.
- Match evaluation metrics to the chosen formulation — classification/survival metrics for event prediction, forecasting/regression metrics (plus downstream RUL-specific metrics) for trajectory forecasting — rather than applying metrics designed for one formulation to evaluate the other.

**Related Topics**

- Foundation Models for Time Series Forecasting
- Hybrid Prognostics Approaches
- Few Shot Learning for Rare Fault Types
- Survival Analysis for Censored Maintenance Data
- Anomaly Detection Using Forecast Residuals
- Uncertainty Quantification and Probabilistic Forecasting
- Remaining Useful Life Threshold Definition and Engineering Standards
- Model Based versus Data Driven Tradeoffs
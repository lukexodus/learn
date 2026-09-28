## Time Series Libraries for Forecasting


### Overview

Time series forecasting libraries provide the statistical and machine learning tools needed to predict future values of sequential data — sensor readings, degradation trajectories, remaining useful life (RUL), and failure probabilities over time. In predictive maintenance, forecasting differs from classification/regression on static windows in that it explicitly models temporal dependence, trend, seasonality, and uncertainty over a forecast horizon, which is central to scheduling maintenance interventions before failure occurs.

### Role in the Predictive Maintenance Pipeline

```mermaid
flowchart TD
    A[Historical Sensor/Condition Data] --> B[Time Series Preprocessing]
    B --> C{Forecasting Approach}
    C --> D[Classical Statistical Models - ARIMA, ETS]
    C --> E[ML-Based Models - Prophet, Gradient Boosted Trees]
    C --> F[Deep Learning Models - LSTM, Temporal Fusion Transformer]
    D --> G[Forecast with Confidence Intervals]
    E --> G
    F --> G
    G --> H[Maintenance Scheduling Decision]
```

### Core Libraries by Category

**Key Points**

- **statsmodels** — classical statistical models (ARIMA, SARIMA, exponential smoothing, VAR); the standard for interpretable, well-understood econometric-style forecasting
- **pmdarima** — automated ARIMA order selection (`auto_arima`), reducing manual model tuning
- **Prophet** (Meta) — decomposable trend/seasonality/holiday model designed for business-style time series with strong seasonal patterns and missing data tolerance
- **sktime** — unified scikit-learn-compatible API for time series classification, regression, and forecasting, wrapping many underlying algorithms
- **Darts** — unified API supporting both classical and deep learning forecasting models with a consistent interface
- **GluonTS** (Amazon) — deep learning-focused probabilistic forecasting library, includes DeepAR
- **PyTorch Forecasting** — deep learning forecasting built on PyTorch Lightning, includes Temporal Fusion Transformer (TFT) and N-BEATS
- **tslearn** — time series-specific machine learning utilities (DTW-based clustering, k-NN)

### Classical Statistical Forecasting: ARIMA

ARIMA (AutoRegressive Integrated Moving Average) models a time series using its own past values (AR), differencing to induce stationarity (I), and past forecast errors (MA).

```python
from statsmodels.tsa.arima.model import ARIMA
import pandas as pd

# sensor_series: pandas Series indexed by timestamp
model = ARIMA(sensor_series, order=(2, 1, 2))  # (p, d, q)
fitted_model = model.fit()

forecast = fitted_model.forecast(steps=24)
print(fitted_model.summary())
```

$$y_t = c + \phi_1 y_{t-1} + \dots + \phi_p y_{t-p} + \theta_1 \epsilon_{t-1} + \dots + \theta_q \epsilon_{t-q} + \epsilon_t$$

The order $(p, d, q)$ represents the autoregressive order, differencing degree, and moving average order respectively. ARIMA assumes the differenced series is stationary (constant mean and variance over time); this assumption should be checked using tests such as the Augmented Dickey-Fuller test before fitting.

```python
from statsmodels.tsa.stattools import adfuller

result = adfuller(sensor_series)
print(f"ADF Statistic: {result[0]}, p-value: {result[1]}")
# p-value < 0.05 generally suggests the series is stationary
```

### Automated ARIMA with pmdarima

```python
import pmdarima as pm

auto_model = pm.auto_arima(
    sensor_series,
    seasonal=True,
    m=24,  # seasonal period (e.g., 24 hours)
    stepwise=True,
    suppress_warnings=True
)

forecast, conf_int = auto_model.predict(n_periods=24, return_conf_int=True)
```

`auto_arima` performs a stepwise or grid search over candidate $(p, d, q)$ and seasonal orders, selecting the combination that minimizes an information criterion (AIC by default), which reduces manual trial-and-error for order selection.

### Exponential Smoothing (ETS)

For sensor degradation trends with trend and/or seasonality but without complex autocorrelation structure, exponential smoothing methods are often simpler and equally effective:

```python
from statsmodels.tsa.holtwinters import ExponentialSmoothing

model = ExponentialSmoothing(
    sensor_series,
    trend="add",
    seasonal="add",
    seasonal_periods=24
)
fitted = model.fit()
forecast = fitted.forecast(steps=24)
```

### Facebook Prophet

Prophet decomposes a series into trend, seasonality, and holiday/event components, and is notably tolerant of missing data and outliers, common in real-world sensor logging:

```python
from prophet import Prophet
import pandas as pd

# Prophet requires columns named 'ds' (datestamp) and 'y' (value)
df = pd.DataFrame({"ds": timestamps, "y": sensor_values})

model = Prophet(
    changepoint_prior_scale=0.05,  # controls trend flexibility
    seasonality_mode="additive"
)
model.fit(df)

future = model.make_future_dataframe(periods=48, freq="H")
forecast = model.predict(future)

# forecast contains: yhat, yhat_lower, yhat_upper (uncertainty intervals)
```

`changepoint_prior_scale` controls how readily the trend can change slope at detected changepoints; higher values allow more flexible (potentially overfit) trend changes, lower values enforce a smoother trend.

### Deep Learning Forecasting: LSTM-Based Approach

```python
import torch
import torch.nn as nn

class LSTMForecaster(nn.Module):
    def __init__(self, input_size, hidden_size=64, forecast_horizon=24):
        super().__init__()
        self.lstm = nn.LSTM(input_size, hidden_size, num_layers=2, batch_first=True)
        self.fc = nn.Linear(hidden_size, forecast_horizon)

    def forward(self, x):
        lstm_out, _ = self.lstm(x)
        last_hidden = lstm_out[:, -1, :]
        return self.fc(last_hidden)

model = LSTMForecaster(input_size=1, forecast_horizon=24)
```

This architecture consumes a historical window and directly outputs a multi-step forecast vector (direct multi-horizon forecasting), which avoids the compounding error accumulation associated with recursive one-step-ahead forecasting.

### Temporal Fusion Transformer (via PyTorch Forecasting)

The Temporal Fusion Transformer combines LSTM-based local processing with attention mechanisms for long-range dependencies, and natively supports static covariates (equipment metadata), known future inputs (maintenance schedules), and observed past inputs (sensor history):

```python
from pytorch_forecasting import TimeSeriesDataSet, TemporalFusionTransformer
from pytorch_forecasting.data import GroupNormalizer

training_dataset = TimeSeriesDataSet(
    data,
    time_idx="time_idx",
    target="sensor_value",
    group_ids=["machine_id"],
    max_encoder_length=168,   # historical lookback
    max_prediction_length=24, # forecast horizon
    static_categoricals=["machine_type"],
    time_varying_known_reals=["time_idx"],
    time_varying_unknown_reals=["sensor_value"],
    target_normalizer=GroupNormalizer(groups=["machine_id"])
)

tft = TemporalFusionTransformer.from_dataset(
    training_dataset,
    learning_rate=0.03,
    hidden_size=16,
    attention_head_size=1,
    dropout=0.1
)
```

The TFT additionally provides built-in interpretability outputs (variable importance, attention weights over time steps), which is valuable in maintenance contexts where technicians need to understand which historical signals drove a forecast.

### Probabilistic Forecasting with GluonTS (DeepAR)

For predictive maintenance, point forecasts alone are often insufficient; probabilistic forecasts quantify uncertainty, which is critical for risk-based maintenance scheduling:

```python
from gluonts.dataset.common import ListDataset
from gluonts.torch.model.deepar import DeepAREstimator

training_data = ListDataset(
    [{"start": start_timestamp, "target": sensor_values}],
    freq="H"
)

estimator = DeepAREstimator(
    prediction_length=24,
    freq="H",
    trainer_kwargs={"max_epochs": 50}
)
predictor = estimator.train(training_data)

forecasts = list(predictor.predict(training_data))
# Each forecast object contains sample paths for quantile estimation
```

DeepAR produces probabilistic forecasts as sample paths, from which quantiles (e.g., 10th, 50th, 90th percentile) can be derived to express forecast uncertainty explicitly.

### Unified Interface Libraries: Darts and sktime

Darts provides a consistent API across dozens of models, simplifying experimentation:

```python
from darts import TimeSeries
from darts.models import ExponentialSmoothing, NBEATSModel

series = TimeSeries.from_dataframe(df, time_col="timestamp", value_cols="sensor_value")
train, val = series.split_before(0.8)

model = NBEATSModel(input_chunk_length=48, output_chunk_length=24, n_epochs=50)
model.fit(train)
forecast = model.predict(n=24)
```

`sktime` follows a similar philosophy, exposing scikit-learn-style `fit`/`predict` methods across ARIMA, exponential smoothing, and ML-based reducers, allowing forecasting problems to be reframed as standard regression problems solvable with any scikit-learn-compatible estimator.

### Model Selection Considerations

| Approach | Strengths | Limitations |
| --- | --- | --- |
| ARIMA/SARIMA | Interpretable, well-understood theory, works well with limited data | Assumes linear relationships, requires stationarity, manual seasonal tuning |
| Exponential Smoothing | Simple, robust, fast to fit | Limited capacity for complex multivariate relationships |
| Prophet | Handles missing data/outliers well, intuitive parameters | Primarily designed for daily/business-cycle seasonality, less suited to high-frequency sensor data |
| LSTM/Deep Learning | Captures complex nonlinear temporal patterns, multivariate inputs | Requires more data, less interpretable, more tuning effort |
| Temporal Fusion Transformer | Handles static/known/unknown covariates jointly, interpretable attention | Higher implementation complexity, computationally heavier |
| DeepAR/GluonTS | Native probabilistic forecasts, good for many related series | Requires framework-specific data formatting |

[Inference] Classical statistical models often remain competitive with deep learning approaches when historical data per asset is limited, since deep learning models typically require substantially more training examples to outperform well-tuned classical baselines; this depends heavily on dataset size, series count, and pattern complexity.

### Evaluation Metrics for Forecasting

```python
import numpy as np

def mean_absolute_percentage_error(y_true, y_pred):
    return np.mean(np.abs((y_true - y_pred) / y_true)) * 100

def root_mean_squared_error(y_true, y_pred):
    return np.sqrt(np.mean((y_true - y_pred)**2))
```

**Key Points**

- **MAE/RMSE** — standard error magnitude metrics, sensitive to the target variable's scale
- **MAPE** — scale-independent, but undefined/unstable when actual values are near zero, which frequently occurs with sensor deltas
- **Pinball loss (quantile loss)** — appropriate for evaluating probabilistic forecasts at specific quantiles
- **Coverage probability** — measures whether prediction intervals actually contain the true value at the stated confidence level, important for validating uncertainty estimates used in maintenance risk decisions

### Common Pitfalls

- **Data leakage via improper train/test splitting**: time series splits must respect temporal order; random shuffling before splitting leaks future information into training data
- **Ignoring non-stationarity**: fitting ARIMA without differencing or transformation on a trending series produces unreliable forecasts and invalid confidence intervals
- **Treating multivariate sensor forecasting as independent univariate problems**: correlated sensors (e.g., temperature and vibration on the same bearing) can improve forecast accuracy when modeled jointly (VAR, multivariate LSTM) rather than separately, though this adds implementation complexity
- **Overlooking uncertainty quantification**: a single point forecast, without confidence or prediction intervals, provides insufficient information for risk-based maintenance scheduling decisions

### Example: End-to-End Forecasting Workflow

```python
import pandas as pd
from statsmodels.tsa.arima.model import ARIMA
from sklearn.metrics import mean_absolute_error

# 1. Load and split
df = pd.read_csv("sensor_history.csv", parse_dates=["timestamp"], index_col="timestamp")
train, test = df.iloc[:-48], df.iloc[-48:]

# 2. Fit
model = ARIMA(train["temperature"], order=(2, 1, 1))
fitted = model.fit()

# 3. Forecast and evaluate
forecast = fitted.forecast(steps=48)
mae = mean_absolute_error(test["temperature"], forecast)
print(f"Test MAE: {mae:.3f}")
```

**Related Topics**

- Remaining Useful Life (RUL) estimation as a specialized forecasting/survival problem
- Multivariate time series forecasting with Vector Autoregression (VAR) and multivariate LSTMs
- Anomaly detection via forecast residual analysis (large deviations between forecast and actual signal)
- Changepoint detection for identifying degradation onset
- Survival analysis and hazard modeling as complementary approaches to RUL forecasting
- Ensemble and hybrid forecasting (combining statistical and deep learning model outputs)
- Handling irregular sampling intervals and missing sensor data in forecasting pipelines
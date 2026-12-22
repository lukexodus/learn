## Time Series Analysis and Forecasting


### Introduction

Time series analysis and forecasting is the discipline of modeling ordered, time-indexed observations in order to understand their structure (trend, seasonality, autocorrelation, dynamics) and to predict future values. In Cyber-Physical Systems (CPS) and Industry 4.0, time series arise from sensors, PLCs, SCADA historians, smart meters, and production execution systems. Typical forecasting targets include energy and load demand, machine health indicators, process variables (temperature, pressure, flow), throughput and production volumes, equipment failure horizons, predictive-maintenance signals, and supply-chain demand.

Forecasting in CPS differs from generic forecasting because:

- Predictions often feed closed-loop decisions (scheduling, setpoint optimization, model predictive control), so errors have physical or economic cost.
- Operating regimes change (recipes, products, load, ambient conditions), producing non-stationary behavior.
- Real-time constraints demand low-latency, low-memory models on edge hardware.
- Exogenous inputs (setpoints, control actions, weather, planned downtime) are known in advance and should be exploited.
- Data quality problems (dropouts, sensor drift, irregular sampling) are routine.

**Key Points**

- A time series model must respect temporal ordering, so random shuffling and standard k-fold cross-validation are invalid.
- The forecasting workflow is: define the horizon and decision, explore and decompose, establish baselines, fit models, validate with time-aware backtesting, quantify uncertainty, deploy, and monitor.
- Simple baselines (naive, seasonal naive, exponential smoothing) are often hard to beat and must always be reported.
- Probabilistic forecasts (intervals or quantiles) are generally more useful for CPS decisions than point forecasts alone.

---

### Forecasting Workflow

```mermaid
flowchart LR
    A["Define target, horizon, decision"] --> B["Acquire and clean data"]
    B --> C["Explore: plots, decomposition, ACF/PACF"]
    C --> D["Stationarity checks and transforms"]
    D --> E["Baselines: naive, seasonal naive, ETS"]
    E --> F["Candidate models: ARIMA, ML, deep learning"]
    F --> G["Rolling-origin backtesting"]
    G --> H["Uncertainty quantification"]
    H --> I["Deployment: edge or cloud"]
    I --> J["Monitoring and retraining"]
    J --> C
```

---

### Fundamental Concepts

#### Time Series Components

A series $y_t$ is commonly described through components:

- **Trend** $T_t$: long-term increase or decrease (for example gradual bearing wear or production ramp-up).
- **Seasonality** $S_t$: regular cycles with a known period $m$ (daily, weekly, shift patterns, batch cycles).
- **Cyclic behavior**: oscillations without a fixed period (economic or process cycles).
- **Irregular/residual** $R_t$: remaining noise.

Additive and multiplicative decompositions:

$$y_t = T_t + S_t + R_t \qquad\text{or}\qquad y_t = T_t \times S_t \times R_t$$

A multiplicative form can be converted to additive by a log transform. Seasonal amplitude that grows with the level suggests the multiplicative form.

#### Stationarity

A series is **weakly (covariance) stationary** if its mean is constant, its variance is finite and constant, and its autocovariance depends only on the lag:

$$E[y_t] = \mu,\qquad \text{Cov}(y_t, y_{t+h}) = \gamma(h)\ \ \forall t$$

Most classical models (ARMA family) assume stationarity, so non-stationary series are transformed using:

- **Differencing**: $\nabla y_t = y_t - y_{t-1}$; seasonal differencing $\nabla_m y_t = y_t - y_{t-m}$.
- **Variance stabilization**: log or Box–Cox transform



  $$y_t^{(\lambda)} = \begin{cases} \dfrac{y_t^\lambda - 1}{\lambda} & \lambda \neq 0 \\ \ln y_t & \lambda = 0 \end{cases}$$
- **Detrending** by regression or filtering.

**Stationarity tests**

| Test | Null Hypothesis | Interpretation |
| --- | --- | --- |
| Augmented Dickey–Fuller (ADF) | Unit root (non-stationary) | Small p-value suggests stationarity |
| KPSS | Series is stationary around a level or trend | Small p-value suggests non-stationarity |
| Phillips–Perron | Unit root | Robust to some serial correlation and heteroskedasticity |

Because ADF and KPSS have opposite null hypotheses, running both gives a more reliable conclusion. Structural breaks (regime changes, recalibrations) can cause these tests to misclassify a series [Inference: a commonly reported limitation, so inspect plots as well].

#### Autocorrelation

The autocorrelation function (ACF) at lag $k$:

$$\rho(k) = \frac{\gamma(k)}{\gamma(0)}$$

The partial autocorrelation function (PACF) measures the correlation at lag $k$ after removing the effects of intermediate lags.

| Pattern | Suggests |
| --- | --- |
| ACF decays slowly | Non-stationarity or long memory, so consider differencing |
| ACF cuts off after lag $q$, PACF decays | MA($q$) |
| PACF cuts off after lag $p$, ACF decays | AR($p$) |
| Both decay | ARMA($p$,$q$) |
| Spikes at multiples of $m$ | Seasonality with period $m$ |

The **Ljung–Box test** checks whether residual autocorrelations are jointly zero, which is the standard residual whiteness check.

#### Sampling and Frequency Considerations in CPS

- Choose a **forecast resolution** matching the decision (minute-level for control, hourly for scheduling, daily for planning). Aggregate or downsample high-rate data with anti-aliasing where relevant.
- **Irregular timestamps** (event-driven historians with deadband compression) should be resampled to a uniform grid using zero-order hold or interpolation, with limits on the maximum gap filled.
- **Multiple seasonalities** (for example daily and weekly cycles in energy load) require models that support them (TBATS, MSTL, Fourier regressors, or neural models).
- **Calendar effects** (holidays, shifts, planned maintenance) should be encoded as exogenous features.

---

### Exploratory Analysis and Decomposition

Recommended steps:

1. Plot the series, rolling mean, and rolling variance to inspect level shifts, outliers, and heteroskedasticity.
2. Plot seasonal subseries and lag plots.
3. Decompose with **STL** (Seasonal-Trend decomposition using LOESS) or **MSTL** for multiple seasonalities. STL is robust to outliers when the `robust` option is enabled.
4. Inspect ACF/PACF of the original and differenced series.
5. Check the spectrum (periodogram) to identify dominant periods.
6. Flag anomalies and sensor faults separately from genuine process events.

```python
import numpy as np
import pandas as pd
from statsmodels.tsa.seasonal import STL
from statsmodels.tsa.stattools import adfuller, kpss
from statsmodels.graphics.tsaplots import plot_acf, plot_pacf

rng = np.random.default_rng(42)
idx = pd.date_range("2025-01-01", periods=24 * 90, freq="h")
t = np.arange(len(idx))
y = pd.Series(
    50 + 0.01 * t                                   # slow trend
    + 8 * np.sin(2 * np.pi * t / 24)                # daily cycle
    + 3 * np.sin(2 * np.pi * t / (24 * 7))          # weekly cycle
    + rng.normal(0, 1.5, len(t)),
    index=idx, name="load_kw",
)

stl = STL(y, period=24, robust=True).fit()
trend, seasonal, resid = stl.trend, stl.seasonal, stl.resid

adf_p = adfuller(y)[1]
kpss_p = kpss(y, regression="ct", nlags="auto")[1]
print(f"ADF p={adf_p:.4f}  KPSS p={kpss_p:.4f}")
```

**Output**

Exact numbers depend on the seed and library version. In this synthetic example the trend is small relative to the seasonal amplitude, so ADF typically rejects the unit root, and the STL residual should resemble white noise.

---

### Baseline Forecasting Methods

Baselines establish the minimum performance any proposed model must exceed.

| Method | Forecast | Use |
| --- | --- | --- |
| Naive | $\hat{y}_{t+h} = y_t$ | Random-walk-like series |
| Seasonal naive | $\hat{y}_{t+h} = y_{t+h-m\lceil h/m\rceil}$ | Strongly seasonal series |
| Mean | $\hat{y}_{t+h} = \bar{y}$ | Stationary around a constant |
| Drift | $\hat{y}_{t+h} = y_t + h\frac{y_t - y_1}{t-1}$ | Linear trend |
| Moving average | Average of last $k$ values | Smoothing |

---

### Exponential Smoothing (ETS)

Exponential smoothing weights recent observations more heavily. Simple exponential smoothing:

$$\ell_t = \alpha y_t + (1-\alpha)\ell_{t-1},\qquad \hat{y}_{t+h|t} = \ell_t$$

**Holt's linear trend** adds a trend component $b_t$:

$$\ell_t = \alpha y_t + (1-\alpha)(\ell_{t-1} + b_{t-1}),\quad b_t = \beta(\ell_t - \ell_{t-1}) + (1-\beta) b_{t-1}$$

**Holt–Winters** adds a seasonal component with period $m$ in additive or multiplicative form. The ETS state-space framework labels models as ETS(Error, Trend, Seasonal), for example ETS(A,Ad,A), and selects among them with information criteria (AIC/AICc). Damped trends (`Ad`) are often more accurate over long horizons because they avoid unrealistic linear extrapolation.

```python
from statsmodels.tsa.holtwinters import ExponentialSmoothing

train, test = y.iloc[:-48], y.iloc[-48:]
hw = ExponentialSmoothing(
    train, trend="add", damped_trend=True,
    seasonal="add", seasonal_periods=24,
).fit()
fc = hw.forecast(48)
```

---

### ARIMA Family

#### ARMA and ARIMA

An autoregressive model AR($p$) and a moving-average model MA($q$):

$$y_t = c + \sum_{i=1}^{p}\phi_i y_{t-i} + \varepsilon_t \quad\text{(AR)},\qquad y_t = c + \varepsilon_t + \sum_{j=1}^{q}\theta_j \varepsilon_{t-j}\quad\text{(MA)}$$

ARIMA($p,d,q$) applies ARMA($p,q$) to the series after $d$ rounds of differencing. In backshift notation ($B y_t = y_{t-1}$):

$$\phi(B)(1-B)^d y_t = c + \theta(B)\varepsilon_t$$

#### Seasonal ARIMA (SARIMA)

SARIMA($p,d,q$)($P,D,Q$)$_m$ adds seasonal AR, differencing, and MA terms:

$$\Phi(B^m)\phi(B)(1-B)^d(1-B^m)^D y_t = c + \Theta(B^m)\theta(B)\varepsilon_t$$

#### ARIMAX / SARIMAX

Exogenous regressors $x_t$ (setpoints, weather, planned load) enter the model. Their future values must be known or forecast, which is a frequent practical obstacle.

#### Model Identification and Selection

- Use ACF/PACF patterns as initial guides, then compare candidates by AICc or BIC, and validate by out-of-sample error.
- Automated search (`pmdarima.auto_arima`, `statsforecast.AutoARIMA`) is convenient but should be checked against diagnostics.
- Check residuals: mean near zero, no autocorrelation (Ljung–Box), approximate normality for valid prediction intervals, and constant variance.

```python
from statsmodels.tsa.statespace.sarimax import SARIMAX

model = SARIMAX(train, order=(1, 0, 1), seasonal_order=(1, 1, 1, 24),
                enforce_stationarity=False, enforce_invertibility=False)
res = model.fit(disp=False)
pred = res.get_forecast(steps=48)
mean_fc = pred.predicted_mean
ci = pred.conf_int(alpha=0.2)       # 80% interval
res.plot_diagnostics(figsize=(10, 8))
```

SARIMAX with large seasonal periods (for example $m=168$ for hourly data with weekly seasonality) is slow and numerically fragile, so Fourier terms or decomposition-based approaches are often preferable [Inference: widely reported practical limitation, with actual performance depending on implementation and data size].

---

### Multivariate Time Series Models

| Model | Description | Notes |
| --- | --- | --- |
| VAR($p$) | Each variable regressed on lags of all variables | Requires stationarity, parameters grow as $k^2 p$ |
| VARX | VAR with exogenous inputs | Natural for process data with known controls |
| VECM | VAR with error correction for cointegrated series | Captures long-run equilibrium (for example coupled process variables) |
| State-space / Kalman filter | Latent-state formulation with observation and transition equations | Handles missing data, sensor fusion, and online updating |
| Dynamic factor models | Few latent factors drive many series | Reduces dimensionality |

**Granger causality** tests whether lagged values of $x$ improve prediction of $y$. It indicates predictive precedence, not physical causation, and confounding or common drivers can produce misleading results.

**Cointegration** (Engle–Granger, Johansen) identifies non-stationary series that share a stable linear combination. In CPS this can represent physically constrained relationships, for example inlet/outlet temperature coupling.

---

### State-Space Models and the Kalman Filter

A linear Gaussian state-space model:

$$x_{t} = F x_{t-1} + B u_t + w_t,\quad w_t\sim\mathcal{N}(0,Q)$$



$$y_t = H x_t + v_t,\quad v_t\sim\mathcal{N}(0,R)$$

The Kalman filter recursively computes the state estimate with two steps.

**Predict**

$$\hat{x}_{t|t-1} = F\hat{x}_{t-1|t-1} + B u_t,\qquad P_{t|t-1} = F P_{t-1|t-1}F^\top + Q$$

**Update**

$$K_t = P_{t|t-1}H^\top\left(HP_{t|t-1}H^\top + R\right)^{-1}$$



$$\hat{x}_{t|t} = \hat{x}_{t|t-1} + K_t\left(y_t - H\hat{x}_{t|t-1}\right),\qquad P_{t|t} = (I - K_t H)P_{t|t-1}$$

Why this matters in CPS:

- It naturally merges the **physics model** ($F$, $B$) with noisy sensors.
- It handles **missing observations** by skipping the update step.
- It runs in constant memory per step, suitable for edge devices.
- ETS, ARIMA, and structural time series models all have state-space representations.
- Nonlinear systems use the Extended Kalman Filter (EKF), Unscented Kalman Filter (UKF), or particle filters.

```python
import numpy as np

def kalman_cv(y, dt=1.0, q=1e-3, r=0.5):
    """Constant-velocity Kalman filter for a scalar measurement series."""
    F = np.array([[1, dt], [0, 1]])
    H = np.array([[1.0, 0.0]])
    Q = q * np.array([[dt**4/4, dt**3/2], [dt**3/2, dt**2]])
    R = np.array([[r]])
    x = np.array([[y[0]], [0.0]])
    P = np.eye(2)
    out = []
    for z in y:
        x = F @ x                              # predict
        P = F @ P @ F.T + Q
        if not np.isnan(z):                    # update only when observed
            S = H @ P @ H.T + R
            K = P @ H.T @ np.linalg.inv(S)
            x = x + K @ (np.array([[z]]) - H @ x)
            P = (np.eye(2) - K @ H) @ P
        out.append(x[0, 0])
    return np.array(out)
```

---

### Machine Learning Approaches

Supervised ML models treat forecasting as regression on engineered features.

#### Supervised Reformulation

Build a tabular dataset where each row contains:

- **Lag features**: $y_{t-1},\dots,y_{t-L}$
- **Rolling statistics**: mean, std, min, max over trailing windows
- **Calendar features**: hour, day of week, holiday flags, with cyclical encoding $\sin(2\pi h/24),\cos(2\pi h/24)$
- **Exogenous features**: known-future covariates (setpoints, schedules, weather forecasts) and past-only covariates
- **Differences and ratios**

Use only information available at forecast time. A feature computed with a centered window or future data creates leakage.

#### Multi-Step Forecasting Strategies

| Strategy | Description | Trade-off |
| --- | --- | --- |
| Recursive (iterated) | One-step model fed with its own predictions | Simple, but errors accumulate |
| Direct | Separate model per horizon $h$ | No error feedback, more models, ignores dependence between horizons |
| Multi-output | One model outputs the whole horizon vector | Captures joint structure, needs suitable model |
| DirRec (hybrid) | Direct model per step that also uses earlier predictions | More complex |

#### Model Choices

- **Gradient-boosted trees** (LightGBM, XGBoost, CatBoost): strong tabular performance and fast. Trees cannot extrapolate beyond the training range, so detrend or model differences when strong trends exist.
- **Random forests / ExtraTrees**: robust, but also non-extrapolating.
- **Regularized linear models** (Ridge, Lasso, Elastic Net) with lag and Fourier features: fast, interpretable, and extrapolate linearly.
- **Gaussian processes**: provide principled uncertainty, but scale poorly with series length.
- **Global models**: one model trained across many related series (many machines or sites) with series identifiers or embeddings, often outperforming per-series local models when individual series are short.

```python
import numpy as np
import pandas as pd
from lightgbm import LGBMRegressor

def make_features(s, lags=(1, 2, 3, 24, 48, 168), roll=(24, 168)):
    df = pd.DataFrame({"y": s})
    for l in lags:
        df[f"lag_{l}"] = s.shift(l)
    for w in roll:
        r = s.shift(1).rolling(w)                 # shift(1): exclude current value
        df[f"rmean_{w}"] = r.mean()
        df[f"rstd_{w}"] = r.std()
    h = s.index.hour
    df["hour_sin"] = np.sin(2 * np.pi * h / 24)
    df["hour_cos"] = np.cos(2 * np.pi * h / 24)
    df["dow"] = s.index.dayofweek
    return df.dropna()

data = make_features(y)
cut = len(data) - 48
X_tr, y_tr = data.drop(columns="y").iloc[:cut], data["y"].iloc[:cut]
X_te, y_te = data.drop(columns="y").iloc[cut:], data["y"].iloc[cut:]

gbm = LGBMRegressor(n_estimators=400, learning_rate=0.05, num_leaves=31,
                    subsample=0.8, colsample_bytree=0.8, random_state=0)
gbm.fit(X_tr, y_tr)
pred = gbm.predict(X_te)       # valid here only because the lag features come from observed data
```

The block above evaluates one-step-ahead predictions using observed lags. A true multi-step forecast requires one of the strategies from the table, since future lags are not yet observed.

---

### Deep Learning for Forecasting

| Architecture | Idea | Strengths | Limitations |
| --- | --- | --- | --- |
| RNN / LSTM / GRU | Recurrent hidden state with gating | Handles sequences and multivariate input | Sequential training, long-horizon error accumulation |
| Seq2Seq (encoder–decoder) | Encoder summarizes history, decoder emits horizon | Multi-step output | Bottleneck for long contexts |
| Temporal Convolutional Network (TCN) | Dilated causal convolutions | Parallel training, long receptive field | Fixed receptive field |
| N-BEATS / N-HiTS | Stacked fully connected blocks with backcast/forecast residual structure | Strong univariate accuracy, interpretable variants | Mostly univariate or limited covariate use |
| DeepAR | Autoregressive RNN with probabilistic output across many series | Global probabilistic forecasts | Needs many related series |
| Temporal Fusion Transformer (TFT) | Attention plus gating and variable selection with static, known-future, and observed covariates | Interpretable attention, quantile outputs | Heavier, tuning-sensitive |
| Informer / Autoformer / PatchTST | Efficient or patch-based Transformers for long horizons | Long-sequence forecasting | Reported benefits over simple linear baselines are debated |
| Time-series foundation models (for example Chronos, TimesFM, Moirai) | Pretrained on large corpora, applied zero-shot or fine-tuned | Useful with little local data | Rapidly evolving, [Unverified] consistent superiority on industrial data, so benchmark locally |

**Practical guidance**

- Standardize inputs (per series or per window) and invert the scaling on outputs.
- Choose the **context length** (history window) and **prediction length** from the decision requirements.
- Train with a loss matching the evaluation objective (MSE, MAE, quantile/pinball loss, or negative log-likelihood).
- Use early stopping on a time-ordered validation block.
- Deep models should be compared against ETS, SARIMAX, and gradient boosting. Published work has shown that simple linear models can match or beat complex Transformers on some long-horizon benchmarks [Inference: dataset-dependent, so verify on your data].

```python
import numpy as np
import torch
import torch.nn as nn

class LSTMForecaster(nn.Module):
    def __init__(self, n_features, hidden=64, horizon=24, layers=2, dropout=0.1):
        super().__init__()
        self.lstm = nn.LSTM(n_features, hidden, layers, batch_first=True,
                            dropout=dropout)
        self.head = nn.Linear(hidden, horizon)

    def forward(self, x):                 # x: (batch, context, n_features)
        out, _ = self.lstm(x)
        return self.head(out[:, -1, :])   # (batch, horizon)

def make_windows(arr, context, horizon):
    """arr: (T, n_features) with target in column 0."""
    X, Y = [], []
    for i in range(len(arr) - context - horizon + 1):
        X.append(arr[i:i + context])
        Y.append(arr[i + context:i + context + horizon, 0])
    return np.asarray(X, dtype=np.float32), np.asarray(Y, dtype=np.float32)
```

---

### Validation and Backtesting

#### Why Standard Cross-Validation Fails

Random k-fold places future observations in training sets and allows overlapping or autocorrelated samples on both sides of the split, which inflates performance estimates. Use time-ordered evaluation.

#### Rolling-Origin (Walk-Forward) Evaluation

```mermaid
flowchart TD
    A["Fold 1: train t1..tk -> forecast horizon h"] --> B["Fold 2: train t1..tk+s -> forecast horizon h"]
    B --> C["Fold 3: train t1..tk+2s -> forecast horizon h"]
    C --> D["Average metrics across folds and horizons"]
```

- **Expanding window**: the training set grows each fold.
- **Sliding window**: a fixed-length training window moves forward, which suits non-stationary data where old regimes are irrelevant.
- Add a **gap** between train end and forecast start if features use lags or if real-world data arrives with delay.
- Report error **by horizon**, since accuracy usually degrades with $h$.
- Keep a final untouched test period for the last evaluation.

```python
from sklearn.model_selection import TimeSeriesSplit
import numpy as np

tscv = TimeSeriesSplit(n_splits=5, test_size=48, gap=0)
for fold, (tr, te) in enumerate(tscv.split(X_tr)):
    # fit on X_tr.iloc[tr], evaluate on X_tr.iloc[te]
    pass
```

#### Error Metrics

For actuals $y_t$, forecasts $\hat{y}_t$, and $n$ forecast points:

| Metric | Formula | Notes |
| --- | --- | --- |
| MAE | $\frac{1}{n}\sum\|y_t - \hat{y}_t\|$ | Scale-dependent, robust |
| RMSE | $\sqrt{\frac{1}{n}\sum (y_t-\hat{y}_t)^2}$ | Penalizes large errors |
| MAPE | $\frac{100}{n}\sum \left\|\frac{y_t-\hat{y}_t}{y_t}\right\|$ | Undefined or unstable near zero, asymmetric |
| sMAPE | $\frac{100}{n}\sum \frac{2\|y_t-\hat{y}_t\|}{\|y_t\|+\|\hat{y}_t\|}$ | Several variant definitions exist |
| MASE | $\frac{\text{MAE}}{\text{MAE of naive in-sample forecast}}$ | Scale-free, values below 1 beat naive |
| RMSSE | RMSE scaled by naive in-sample RMSE | Used in the M5 competition |
| WAPE | $\frac{\sum\|y_t-\hat{y}_t\|}{\sum\|y_t\|}$ | Robust to zeros in individual points |

For intermittent demand (many zeros, such as spare-part consumption), use methods designed for it (Croston, SBA, TSB) and metrics that handle zeros (MASE, RMSSE).

**Probabilistic metrics**

Pinball (quantile) loss for quantile $\tau$:

$$L_\tau(y,\hat{q}) = \begin{cases}\tau (y-\hat{q}) & y \ge \hat{q}\\ (1-\tau)(\hat{q}-y) & y < \hat{q}\end{cases}$$

- **CRPS** (Continuous Ranked Probability Score) evaluates the full predictive distribution.
- **Coverage**: the fraction of observations falling inside a nominal 80% or 95% interval should be close to the nominal level.
- **Interval width** (sharpness): narrower is better provided coverage holds.

---

### Uncertainty Quantification

| Approach | Description | Caveat |
| --- | --- | --- |
| Analytical intervals | From model variance (ARIMA, ETS) | Assume correct model and Gaussian errors |
| Bootstrap of residuals | Resample residuals to simulate future paths | Assumes residuals are exchangeable (use block bootstrap if autocorrelated) |
| Quantile regression | Train models for several quantiles (LightGBM `objective="quantile"`, neural pinball loss) | Quantile crossing may occur |
| Conformal prediction | Calibrate intervals from held-out residuals with coverage guarantees under exchangeability assumptions | Time series violate exchangeability, so use adaptive or online variants and monitor empirical coverage |
| Bayesian methods | Posterior predictive distributions (Prophet, PyMC, Bayesian structural time series) | Computationally heavier |
| Deep ensembles / MC dropout | Distribution from model ensembles | Often under-dispersed |
| Scenario simulation | Sample paths for downstream stochastic optimization | Requires a joint model across horizons |

---

### Time Series Tooling Overview

| Library | Focus |
| --- | --- |
| statsmodels | ARIMA/SARIMAX, ETS, VAR, state-space, diagnostics |
| statsforecast | Fast ARIMA, ETS, Theta, and Croston implementations at scale |
| sktime / aeon | Unified scikit-learn-style time series API, classification, forecasting |
| Darts | Many classical and deep models behind one interface, backtesting |
| GluonTS | Probabilistic deep forecasting (DeepAR and others) |
| PyTorch Forecasting / NeuralForecast | Deep models such as TFT and N-HiTS |
| Prophet | Additive trend, seasonality, and holiday model |
| tsfresh / TSFEL | Feature extraction for ML models |

APIs and defaults change between versions, so verify against the documentation of the installed version.

---

### Anomaly and Change Detection with Forecasts

A forecasting model doubles as an anomaly detector: compute residuals $e_t = y_t - \hat{y}_{t|t-1}$ and flag deviations.

- **Threshold on standardized residuals** $|e_t|/\hat{\sigma} > k$.
- **CUSUM / EWMA control charts** on residuals detect small persistent shifts:



  $$S_t^{+} = \max\!\left(0,\, S_{t-1}^{+} + e_t - k\right)$$
- **Change-point detection** (PELT, binary segmentation, Bayesian online change-point detection) locates regime changes in mean or variance.
- **Prediction-interval violations** counted over a window.

In CPS, distinguish a genuine fault from a legitimate regime change (recipe change, setpoint step). Feeding known events as exogenous variables reduces false alarms.

---

### Forecasting in CPS: Application Patterns

| Application | Target | Typical Horizon | Common Methods |
| --- | --- | --- | --- |
| Energy and load forecasting | Plant or building consumption | 15 min – days | SARIMAX, gradient boosting with calendar and weather, TFT |
| Predictive maintenance / RUL | Health indicator trajectory | Hours – months | State-space and Kalman models, Gaussian processes, LSTM/TCN, degradation models |
| Process variable prediction (soft sensors) | Temperature, quality metrics | Seconds – hours | ARX/NARX, Kalman filters, gradient boosting, LSTM |
| Model predictive control | Disturbance and demand forecasts | Seconds – minutes | State-space models, recursive least squares |
| Production and demand planning | Throughput, orders | Days – months | ETS, hierarchical forecasting, global ML models |
| Condition monitoring trend | Vibration RMS, temperature drift | Days – weeks | Exponential smoothing, robust regression, changepoint models |
| Spare-part demand | Intermittent counts | Weeks – months | Croston, SBA, TSB |

**Hierarchical forecasting.** Industrial data often forms hierarchies (sensor → machine → line → plant). Forecasts at different levels should be coherent (parts sum to the total). Reconciliation methods include bottom-up, top-down, and optimal reconciliation (MinT).

**Remaining Useful Life (RUL).** RUL prediction forecasts when a health indicator crosses a failure threshold. Approaches are direct regression to RUL, forecasting the indicator and extrapolating to the threshold, and survival or Bayesian degradation models. RUL requires uncertainty bounds, because a point estimate without a confidence region is hard to act on.

---

### Deployment, Monitoring, and Maintenance

```mermaid
flowchart LR
    A["Streaming data: OPC UA, MQTT, historian"] --> B["Validation and gap handling"]
    B --> C["Feature computation: causal windows"]
    C --> D["Forecast service: edge or cloud"]
    D --> E["Decision layer: scheduling, alerts, MPC"]
    D --> F["Forecast store"]
    F --> G["Monitoring: error, coverage, drift"]
    G --> H{"Degraded?"}
    H -->|"Yes"| I["Retrain or recalibrate"]
    H -->|"No"| D
    I --> D
```

**Key considerations**

- **Latency and compute.** Classical models and small boosted trees run on edge gateways, while large deep models typically run in fog or cloud tiers. Quantization and distillation reduce size.
- **Train–serve parity.** Features at inference must be computed with the same causal logic, window lengths, units, and missing-data handling as in training.
- **Late and out-of-order data.** Streaming systems need defined watermarks and policies for data that arrives after a forecast was issued.
- **Monitoring.** Track rolling error metrics by horizon, interval coverage, and input distribution drift (for example PSI or KS tests). Compare against the seasonal-naive baseline continuously, since a model that no longer beats it should be retrained or replaced.
- **Retraining policy.** Retrain on a schedule or when drift or error triggers fire, and version both data windows and model artifacts.
- **Fallbacks.** Provide a simple fallback forecast when inputs are missing or the model fails.
- **Human factors.** Present forecasts with intervals and explain drivers, using TFT attention, SHAP on tree models, or decomposition plots, so operators can trust and act on them.
- **Security and integrity.** Manipulated sensor data can poison forecasts. Add plausibility checks and redundancy for safety-relevant decisions.

---

### Common Pitfalls

1. **Look-ahead bias**: using future information through centered rolling windows, zero-phase filters, or leaked target-derived features.
2. **Random train/test splits** that mix past and future.
3. **Ignoring baselines**, resulting in complex models that do not beat seasonal naive.
4. **Differencing without need**: over-differencing introduces artificial negative autocorrelation.
5. **Unknown future covariates**: training with exogenous variables that will not be available at forecast time.
6. **Metric mismatch**: optimizing RMSE when the business cost is asymmetric (underforecasting capacity is costlier than overforecasting), where quantile loss fits better.
7. **Tree models on trending data** without detrending, because they cannot extrapolate.
8. **Treating structural breaks as noise**: recipes, retrofits, or recalibrations change the data-generating process.
9. **Overlooking measurement artifacts**: stuck sensors, unit changes, and historian compression create patterns that models may learn.
10. **Reporting only average error**, which hides poor performance on rare but critical periods such as peaks or startups.

---

### Best Practices Checklist

1. Specify the decision, horizon, resolution, and cost of errors before modeling.
2. Clean data carefully and keep sensor faults separate from true process events.
3. Decompose and test stationarity, and inspect structural breaks visually.
4. Always include naive, seasonal naive, and ETS baselines.
5. Use rolling-origin evaluation with horizon-wise metrics and a final held-out period.
6. Include known-future exogenous information (schedules, setpoints, calendars) wherever it exists.
7. Produce calibrated probabilistic forecasts and verify their coverage.
8. Prefer the simplest model that meets accuracy and latency requirements.
9. Monitor error, coverage, and drift in production, and automate retraining triggers.
10. Document data definitions, preprocessing, and model versions for reproducibility.

**Conclusion**

Time series analysis and forecasting for CPS combines statistical modeling, state-space estimation, machine learning, and engineering judgment about the physical process. Careful decomposition, stationarity handling, and time-aware validation create a reliable foundation, while classical models (ETS, SARIMAX, Kalman filters) give strong, interpretable baselines and ML and deep models add capacity for nonlinear, multivariate, and multi-series problems. Probabilistic outputs, continuous monitoring, and train–serve consistency convert forecasts into dependable inputs for maintenance, energy management, planning, and control in Industry 4.0 systems.

**Related Topics**

- State-space modeling, EKF/UKF, and particle filters for nonlinear CPS
- Remaining Useful Life estimation and degradation modeling
- Model predictive control with learned forecasting models
- Hierarchical and grouped forecasting with reconciliation (MinT)
- Conformal prediction for time series and online calibration
- Change-point detection and concept drift adaptation
- Intermittent demand forecasting (Croston, SBA, TSB)
- Temporal Fusion Transformer and global deep forecasting models
- Time-series foundation models and zero-shot forecasting
- Feature engineering for sensor and signal data
- Forecast monitoring, MLOps, and edge deployment of forecasting models
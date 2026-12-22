## Time Series Analysis and Forecasting


### Purpose and Forensic Context

A **time series** is a sequence of observations $y_1, y_2, \dots, y_n$ recorded at ordered, usually equally spaced, points in time. In financial accounting and forensic work, typical series include monthly revenue, daily cash receipts, weekly payroll, journal-entry counts per day, accounts receivable balances, inventory levels, vendor payments, and fund returns.

Time series methods serve three forensic purposes:

1. **Expectation building.** Develop an independent expectation of what a balance or flow should have been, then compare it with the recorded value. This is the logic behind substantive analytical procedures under ISA 520 and PCAOB AS 2305.
2. **Anomaly and change-point detection.** Identify observations or regimes that depart from the historical data-generating process, such as period-end revenue spikes, sudden shifts in expense ratios, or abnormal posting activity.
3. **Counterfactual forecasting.** Estimate "but-for" performance for damages and lost-profit quantification by projecting a pre-event baseline forward and comparing it with actual results.

**Key Points**

- A flagged deviation is a *lead*, not proof of fraud. Statistical anomalies have many benign explanations (promotions, acquisitions, accounting policy changes, calendar effects).
- Time series methods exploit **temporal dependence**, which cross-sectional tests ignore. Ordinary i.i.d. assumptions are usually invalid for accounting data.
- Methods must be documented, reproducible, and defensible, because forensic output may be tested by opposing experts or under admissibility standards (e.g., *Daubert*).

---

### Core Concepts

#### Components of a Time Series

| Component | Symbol | Description | Accounting Example |
| --- | --- | --- | --- |
| Trend | $T_t$ | Long-run direction | Multi-year revenue growth |
| Seasonality | $S_t$ | Fixed-period repeating pattern | Retail Q4 surge, tax-season fees |
| Cycle | $C_t$ | Irregular multi-year fluctuation | Business-cycle sensitivity |
| Irregular (remainder) | $R_t$ | Unexplained noise | One-off events, errors, manipulation |

#### Additive vs. Multiplicative Structure

$$y_t = T_t + S_t + R_t \quad \text{(additive)}$$



$$y_t = T_t \times S_t \times R_t \quad \text{(multiplicative)}$$

When seasonal amplitude grows with the level of the series, as is typical for revenue, the multiplicative form is appropriate. Taking logs converts it to an additive form:

$$\ln y_t = \ln T_t + \ln S_t + \ln R_t$$

#### Stationarity

A series is **weakly (covariance) stationary** if:

- $E[y_t] = \mu$ is constant,
- $\mathrm{Var}(y_t) = \sigma^2 < \infty$ is constant, and
- $\mathrm{Cov}(y_t, y_{t+k}) = \gamma_k$ depends only on the lag $k$.

Most accounting series are **non-stationary** (trending, seasonal, or both). Stationarity is usually achieved by:

- **Log transformation**, which stabilizes variance.
- **First differencing**, $\nabla y_t = y_t - y_{t-1}$, which removes a stochastic trend.
- **Seasonal differencing**, $\nabla_m y_t = y_t - y_{t-m}$ (with $m=12$ for monthly data), which removes stable seasonality.

A **unit-root process** (random walk) has the form $y_t = y_{t-1} + \varepsilon_t$. Its forecast variance grows without bound as the horizon increases.

#### Autocorrelation

The sample autocorrelation at lag $k$ is:

$$\hat{\rho}_k = \frac{\sum_{t=k+1}^{n}(y_t-\bar{y})(y_{t-k}-\bar{y})}{\sum_{t=1}^{n}(y_t-\bar{y})^2}$$

The **ACF** plots $\hat{\rho}_k$ against $k$. The **PACF** measures the correlation at lag $k$ after removing the effect of intermediate lags.

---

### Data Preparation for Accounting Series

Accounting data has quirks that distort naive time series analysis:

- **Calendar mismatch.** Fiscal calendars may use 52/53-week years or 4-4-5 retail calendars, so months have unequal length and unequal trading days. Adjust for trading-day and working-day counts.
- **Moving holidays.** Easter, Lunar New Year, and Ramadan shift between months. Use holiday regressors (regARIMA-style adjustment, as in the U.S. Census Bureau's X-13ARIMA-SEATS).
- **Accrual timing.** Cut-off conventions can move revenue between periods without changing the economic pattern.
- **Structural events.** Acquisitions, divestitures, restatements, and changes in accounting policy create level shifts. Mark them as intervention variables instead of discarding them.
- **Aggregation level.** Daily data reveals period-end manipulation that monthly totals hide. Choose the finest granularity the ledger supports.
- **Missing and zero values.** Distinguish "no activity" from "no data." Impute only with documented methods.
- **Reconciliation.** Tie the series to the general ledger and subledger control totals before modeling, so that analytic findings are not artifacts of extraction errors.
- **Currency and inflation.** Convert to a constant currency or real terms where relevant.

---

### Diagnostic and Exploratory Tests

| Test / Tool | Null Hypothesis | Purpose |
| --- | --- | --- |
| Augmented Dickey-Fuller (ADF) | Unit root present (non-stationary) | Stationarity check |
| KPSS | Series is stationary | Complements ADF (opposite null) |
| Ljung-Box | No autocorrelation up to lag $h$ | Residual whiteness check |
| Breusch-Godfrey / Durbin-Watson | No serial correlation in regression errors | Regression diagnostics |
| ARCH-LM | No conditional heteroskedasticity | Volatility clustering check |
| Chow / Bai-Perron | No structural break | Regime shift detection |
| Shapiro-Wilk / Jarque-Bera | Normality | Interval validity check |

The ADF regression is:

$$\Delta y_t = \alpha + \beta t + \gamma y_{t-1} + \sum_{i=1}^{p}\delta_i \Delta y_{t-i} + \varepsilon_t, \qquad H_0:\gamma = 0$$

The Ljung-Box statistic is:

$$Q = n(n+2)\sum_{k=1}^{h}\frac{\hat{\rho}_k^2}{n-k}$$

Under $H_0$, $Q$ is approximately $\chi^2$ distributed. When applied to ARMA residuals, the degrees of freedom are reduced by the number of estimated ARMA parameters ($h - p - q$).

**Key Points**

- Run ADF and KPSS *together*. If both agree (ADF rejects, KPSS does not), the evidence for stationarity is stronger. Disagreement suggests a near-unit-root or a structural break.
- Tests have low power against small structural breaks and near-unit-root alternatives. Behavior may vary with sample size and lag selection.

---

### Decomposition

**Classical decomposition** estimates the trend with a centered moving average of length $m$, computes the detrended series, averages by season to estimate $S_t$, and treats the remainder as $R_t$. It is simple, but it assumes fixed seasonality and is sensitive to outliers.

**STL (Seasonal-Trend decomposition using LOESS)** is robust and flexible:

- Seasonality may evolve slowly over time.
- The *robust* option downweights outliers, so anomalies remain in the remainder $R_t$ rather than contaminating trend and seasonal estimates.
- It works for any seasonal period.

**X-13ARIMA-SEATS** combines regARIMA modeling (for outliers, calendar effects, and level shifts) with seasonal adjustment. It is the standard in official statistics.

For forensic screening, the **remainder component** $R_t$ is usually the object of interest. Large remainders indicate unexplained activity.

---

### Exponential Smoothing Methods

#### Simple Exponential Smoothing (SES)

For series with no trend or seasonality:

$$\ell_t = \alpha y_t + (1-\alpha)\ell_{t-1}, \qquad \hat{y}_{t+h|t} = \ell_t$$

where $0<\alpha<1$. A larger $\alpha$ puts more weight on recent data.

The $h$-step forecast variance (for the additive-error ETS(A,N,N) form) is:

$$\sigma_h^2 = \sigma^2\left[1+(h-1)\alpha^2\right]$$

#### Holt's Linear Trend Method

$$\ell_t = \alpha y_t + (1-\alpha)(\ell_{t-1}+b_{t-1})$$



$$b_t = \beta^*(\ell_t-\ell_{t-1}) + (1-\beta^*)b_{t-1}$$



$$\hat{y}_{t+h|t} = \ell_t + h\,b_t$$

#### Holt-Winters (Additive Seasonality)

$$\ell_t = \alpha(y_t - s_{t-m}) + (1-\alpha)(\ell_{t-1}+b_{t-1})$$



$$s_t = \gamma(y_t - \ell_{t-1} - b_{t-1}) + (1-\gamma)s_{t-m}$$

The multiplicative variant replaces subtraction with division in the level and seasonal updates and multiplies the seasonal term in the forecast.

#### ETS Framework

The **ETS** (Error, Trend, Seasonal) taxonomy places each method in a state-space form with explicit error terms (A = additive, M = multiplicative, N = none). This yields likelihood-based estimation, information-criterion model selection, and proper prediction intervals.

---

### ARIMA and Seasonal ARIMA

#### Model Definition

An **ARIMA($p,d,q$)** model is:

$$\phi(B)(1-B)^d y_t = c + \theta(B)\varepsilon_t$$

where $B$ is the backshift operator ($By_t = y_{t-1}$), $\phi(B)=1-\phi_1B-\dots-\phi_pB^p$ is the autoregressive polynomial, $\theta(B)=1+\theta_1B+\dots+\theta_qB^q$ is the moving-average polynomial, and $\varepsilon_t$ is white noise.

**Seasonal ARIMA** $(p,d,q)(P,D,Q)_m$:

$$\Phi(B^m)\phi(B)(1-B)^d(1-B^m)^D y_t = c + \Theta(B^m)\theta(B)\varepsilon_t$$

The widely used **"airline model"** is SARIMA$(0,1,1)(0,1,1)_{12}$ applied to log data. It often fits monthly revenue-type series well.

#### Box-Jenkins Identification Guide

| Pattern | ACF | PACF |
| --- | --- | --- |
| AR($p$) | Decays gradually | Cuts off after lag $p$ |
| MA($q$) | Cuts off after lag $q$ | Decays gradually |
| ARMA($p,q$) | Decays gradually | Decays gradually |
| Non-stationary | Very slow decay | Spike near lag 1 |

#### Model Building Cycle

1. Transform (log) and difference until stationary.
2. Tentatively identify $p, q, P, Q$ from ACF/PACF, or search automatically.
3. Estimate parameters (maximum likelihood).
4. Compare candidates using information criteria:

$$\mathrm{AIC} = 2k - 2\ln\hat{L}, \qquad \mathrm{AICc} = \mathrm{AIC} + \frac{2k(k+1)}{n-k-1}, \qquad \mathrm{BIC} = k\ln n - 2\ln\hat{L}$$

5. Diagnose residuals (Ljung-Box, ACF of residuals, normality, no remaining heteroskedasticity).
6. Forecast with prediction intervals.

The $h$-step ARIMA forecast variance is $\sigma^2\sum_{j=0}^{h-1}\psi_j^2$, where $\psi_j$ are the coefficients of the MA($\infty$) representation.

**Key Points**

- AIC comparisons are valid only among models fitted to the *same* data with the *same* order of differencing.
- Over-differencing introduces artificial negative autocorrelation and inflates forecast variance.
- Intervals assume well-behaved (often Gaussian) errors. Accounting data with heavy tails may need bootstrapped intervals.

---

### Regression-Based and Multivariate Models

#### Dynamic Regression (ARIMAX / Regression with ARIMA Errors)

$$y_t = \beta_0 + \beta_1 x_{1,t} + \dots + \beta_k x_{k,t} + \eta_t, \qquad \eta_t \sim \mathrm{ARIMA}(p,d,q)$$

Regressors may include promotional indicators, trading-day counts, headcount, store openings, macroeconomic drivers, or **intervention dummies** (step, pulse, ramp) that encode known events.

#### Vector Autoregression (VAR)

$$\mathbf{y}_t = \mathbf{c} + A_1\mathbf{y}_{t-1} + \dots + A_p\mathbf{y}_{t-p} + \boldsymbol{\varepsilon}_t$$

VAR models capture joint dynamics among related series (e.g., sales, receivables, and cash collections). **Granger causality** tests assess whether lagged values of one series improve prediction of another. This is predictive precedence, not structural causation.

#### Cointegration and Error-Correction

Two non-stationary series are **cointegrated** if a linear combination is stationary. For example, revenue and cash collected from customers should move together over the long run. Cointegration is tested with Engle-Granger or Johansen procedures. The **vector error-correction model (VECM)** models short-run adjustments toward the long-run relationship. A *breakdown* of a historically stable cointegrating relationship, such as accrued revenue persistently outpacing cash collections, is a recognized forensic red flag [Inference: the pattern is consistent with, but not proof of, aggressive revenue recognition].

---

### State-Space and Structural Models

A linear Gaussian state-space model is:

$$y_t = Z\alpha_t + \varepsilon_t, \qquad \alpha_{t+1} = T\alpha_t + R\eta_t$$

The **Kalman filter** recursively estimates the latent state $\alpha_t$ (level, trend, seasonal components, regression coefficients). It handles missing observations natively and supports time-varying parameters. **Structural time series** models, also called unobserved components models, decompose the series into explicit stochastic components. Bayesian structural time series underlies causal-impact analyses that use control series to build counterfactuals.

---

### Volatility Models

Financial return series typically exhibit **volatility clustering**. The ARCH(1) and GARCH(1,1) models are:

$$\sigma_t^2 = \omega + \alpha\varepsilon_{t-1}^2 \qquad \text{(ARCH(1))}$$



$$\sigma_t^2 = \omega + \alpha\varepsilon_{t-1}^2 + \beta\sigma_{t-1}^2 \qquad \text{(GARCH(1,1))}$$

with $\omega>0$, $\alpha,\beta\ge0$, and $\alpha+\beta<1$ for covariance stationarity.

**Forensic use.** Reported fund or portfolio returns with implausibly low volatility relative to the stated strategy, or with unusual serial correlation, warrant scrutiny. The Getmansky-Lo-Makarov smoothing model expresses reported returns as a weighted average of current and lagged true returns:

$$r_t^{o} = \theta_0 r_t + \theta_1 r_{t-1} + \theta_2 r_{t-2}, \qquad \theta_0+\theta_1+\theta_2=1$$

Return smoothing from illiquid marking or discretionary valuation induces positive first-order autocorrelation in reported returns. Autocorrelation alone does not distinguish benign illiquidity from intentional smoothing.

---

### Machine Learning Approaches

| Approach | Description | Forensic Consideration |
| --- | --- | --- |
| Gradient boosting on lag features | Engineer lags, rolling means, calendar flags; fit tree ensembles | Strong accuracy; needs careful time-aware validation |
| Prophet-style additive models | Piecewise trend + Fourier seasonality + holiday effects | Quick baselines; interpretable components |
| LSTM / sequence networks | Learn nonlinear temporal dependence | Data-hungry; limited explainability |
| Isolation Forest / autoencoders on residuals | Unsupervised anomaly scoring | Useful for high-dimensional ledger features; scores need justification |

**Key Points**

- Complex models often add little over a well-specified SARIMA or ETS on short, low-frequency accounting series.
- In litigation, **explainability** matters. A transparent model with documented assumptions is generally easier to defend than a black box.
- Always validate with **time-ordered** splits. Random k-fold cross-validation leaks future information.

---

### Forecast Accuracy and Validation

Let $e_t = y_t - \hat{y}_t$ be the forecast error.

$$\mathrm{MAE}=\frac{1}{n}\sum|e_t|, \qquad \mathrm{RMSE}=\sqrt{\frac{1}{n}\sum e_t^2}$$



$$\mathrm{MAPE}=\frac{100}{n}\sum\left|\frac{e_t}{y_t}\right|, \qquad \mathrm{sMAPE}=\frac{100}{n}\sum\frac{2|e_t|}{|y_t|+|\hat{y}_t|}$$



$$\mathrm{MASE}=\frac{\mathrm{MAE}}{\mathrm{MAE}_{\text{naive}}}$$

where the naive benchmark is the previous value (or the same period last year for seasonal data). A MASE below 1 means the model beats the benchmark.

| Metric | Strength | Weakness |
| --- | --- | --- |
| MAE | Same units as data, robust | Scale-dependent |
| RMSE | Penalizes large errors | Sensitive to outliers |
| MAPE | Scale-free | Undefined or unstable near zero; asymmetric |
| MASE | Scale-free, handles zeros | Needs a benchmark definition |

**Rolling-origin (walk-forward) validation:** repeatedly fit on data up to time $t$, forecast the next $h$ periods, advance the origin, and aggregate errors. Compare models with the **Diebold-Mariano test**. Check **interval coverage**: a nominal 95% interval should contain about 95% of realized values.

---

### Anomaly and Change-Point Detection

#### Residual-Based Screening

1. Fit a model to a clean or presumed-normal baseline period.
2. Compute standardized residuals $z_t = e_t/\hat{\sigma}_e$.
3. Flag observations where $|z_t|$ exceeds a threshold. The conventional threshold of 3 is a heuristic, not a statistical law.

For heavy-tailed data, use the **robust z-score** based on the median and median absolute deviation (MAD):

$$z_t^{\text{rob}} = \frac{0.6745\,(e_t - \tilde{e})}{\mathrm{MAD}(e)}$$

where $\tilde{e}$ is the median residual.

#### Anomaly Types

- **Point anomaly:** a single unusual value (e.g., a one-day revenue spike).
- **Contextual anomaly:** normal in magnitude but abnormal for its context (e.g., large postings on a holiday).
- **Collective anomaly:** a sequence that is abnormal as a group (e.g., a slow upward drift in receivables).

#### CUSUM for Small Persistent Shifts

$$S_t = \max\left(0,\; S_{t-1} + z_t - k\right), \qquad \text{alarm if } S_t > h$$

Common choices on standardized data are $k = 0.5$ and $h$ between 4 and 5 (conventional tuning, adjustable to the desired false-alarm rate). CUSUM detects gradual manipulation that single-point tests miss.

#### Structural Break Tests

The **Chow test** compares a pooled regression with separate regressions before and after a candidate break date:

$$F = \frac{\left[\mathrm{RSS}_{p} - (\mathrm{RSS}_1+\mathrm{RSS}_2)\right]/k}{(\mathrm{RSS}_1+\mathrm{RSS}_2)/(n-2k)}$$

where $k$ is the number of parameters. When the break date is unknown, use Bai-Perron multiple-break procedures or sup-F style tests.

---

### Forensic Applications

#### Substantive Analytical Procedures

Standards such as ISA 520 and PCAOB AS 2305 describe analytical procedures as evaluations of financial information through analysis of plausible relationships. The disciplined sequence is:

1. Develop an **expectation** from independent data (prior-period series, operational drivers, industry data).
2. Define a **tolerable difference threshold** based on materiality.
3. Compare the recorded amount with the expectation.
4. Investigate differences exceeding the threshold and corroborate explanations.

Time series models supply a quantitative, reproducible expectation with an explicit prediction interval.

#### Revenue Manipulation Indicators

- Unusual **quarter-end or year-end spikes** relative to the seasonal baseline.
- **Reversals** in the following period (suggesting pulled-forward sales, a pattern associated with channel stuffing).
- Growth in receivables or days sales outstanding (DSO) outpacing revenue.
- Breakdown of the revenue-to-cash-collections relationship.

These are risk indicators. Each requires corroboration through documents, contracts, shipping records, and inquiry.

#### Journal Entry and Transaction Timing

Time series of daily or hourly posting counts and amounts can reveal manual entries concentrated at period-end, weekend or holiday postings, posting bursts after period close, and shifts in the posting-user pattern. Contextual anomaly methods (day-of-week and hour-of-day seasonality) reduce false positives.

#### Disbursement, Payroll, and Expense Patterns

Control-chart or residual methods on vendor payments, payroll per period, and expense-to-revenue ratios can surface ghost-employee patterns, sudden vendor concentration, or cost shifts that are inconsistent with activity drivers.

#### Investment Return Plausibility

Return series with persistently low volatility, abnormally high Sharpe ratios, unusual autocorrelation, or absence of any drawdown relative to the stated strategy can be tested against volatility and smoothing models. Stable returns alone are not proof of misconduct.

#### Damages and Lost-Profit Quantification

The **but-for** method projects the pre-event baseline forward:

$$\widehat{L}_t = \hat{y}_t^{\text{but-for}} - y_t^{\text{actual}}, \qquad \text{Lost profit}=\sum_{t\in T}\left(\widehat{L}_t \times m_t\right) \text{ less avoided costs}$$

where $m_t$ is the incremental margin. The result is discounted to present value:

$$PV = \sum_{t=1}^{N}\frac{\mathrm{LP}_t}{(1+r)^t}$$

Best practice includes the following:

- Estimate the model only on pre-event data.
- Use **control or comparison series** (peer firms, unaffected regions) to isolate the event effect from market-wide shifts (difference-in-differences, synthetic control, or structural time series causal-impact designs).
- Present prediction intervals and sensitivity analysis, not just a point estimate.

---

### End-to-End Workflow

```mermaid
flowchart TD
    A["Define objective and assertion"] --> B["Acquire and reconcile ledger data"]
    B --> C["Clean: calendar, outliers, structural events"]
    C --> D["Explore: plots, ACF/PACF, ADF/KPSS"]
    D --> E["Transform: log, difference, seasonal adjust"]
    E --> F["Select candidate models: ETS, SARIMA, regression"]
    F --> G["Estimate and compare AIC/BIC and rolling-origin errors"]
    G --> H{"Residuals white noise?"}
    H -- "No" --> F
    H -- "Yes" --> I["Forecast with prediction intervals"]
    I --> J["Compare actual vs. expectation"]
    J --> K{"Exceeds threshold?"}
    K -- "No" --> L["Document and conclude"]
    K -- "Yes" --> M["Investigate: corroborate, interview, trace to source"]
    M --> L
```

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 300" width="640" height="300" font-family="Arial, Helvetica, sans-serif">
<title>Residual-Based Anomaly Screening (svg_diagram)</title>
<rect x="0" y="0" width="640" height="300" fill="#ffffff" />
<text x="320" y="22" text-anchor="middle" font-size="15" font-weight="bold" fill="#222222">Residual-Based Anomaly Screening (svg_diagram)</text>
<line x1="50" y1="40" x2="50" y2="240" stroke="#444444" stroke-width="1.5" />
<line x1="50" y1="240" x2="615" y2="240" stroke="#444444" stroke-width="1.5" />
<text x="332" y="272" text-anchor="middle" font-size="12" fill="#333333">Time (periods)</text>
<text x="16" y="140" text-anchor="middle" font-size="12" fill="#333333" transform="rotate(-90 16 140)">Revenue</text>
<polygon points="50,155 100,135 150,150 200,125 250,140 300,115 350,130 400,105 450,120 500,95 550,110 600,85 600,115 550,140 500,125 450,150 400,135 350,160 300,145 250,170 200,155 150,180 100,165 50,185" fill="#9bb7d4" fill-opacity="0.45" stroke="none" />
<polyline points="50,170 100,150 150,165 200,140 250,155 300,130 350,145 400,120 450,135 500,110 550,125 600,100" fill="none" stroke="#2f5f98" stroke-width="2" stroke-dasharray="6,4" />
<polyline points="50,172 100,148 150,168 200,138 250,158 300,128 350,148 400,118 450,138 500,108 550,70 600,52" fill="none" stroke="#222222" stroke-width="2" />
<circle cx="550" cy="70" r="6" fill="none" stroke="#c0392b" stroke-width="2.5" />
<circle cx="600" cy="52" r="6" fill="none" stroke="#c0392b" stroke-width="2.5" />
<text x="520" y="56" text-anchor="end" font-size="12" fill="#c0392b">Flagged: outside interval</text>
<line x1="70" y1="52" x2="100" y2="52" stroke="#222222" stroke-width="2" />
<text x="106" y="56" font-size="12" fill="#333333">Actual</text>
<line x1="70" y1="70" x2="100" y2="70" stroke="#2f5f98" stroke-width="2" stroke-dasharray="6,4" />
<text x="106" y="74" font-size="12" fill="#333333">Expected (model)</text>
<rect x="70" y="80" width="30" height="10" fill="#9bb7d4" fill-opacity="0.45" />
<text x="106" y="89" font-size="12" fill="#333333">95% prediction interval</text>
</svg>

---

### Worked Example: Simple Exponential Smoothing as an Expectation Model

**Scenario.** A forensic analyst screens eight consecutive periods of monthly revenue ($ thousands) using SES with $\alpha = 0.4$ and initial level $\ell_1 = y_1 = 100$. The one-step forecast for each period is the previous level.

**Output**

| $t$ | Actual ($K) | Forecast ($K) | Error $e_t$ | Updated Level $\ell_t$ |
| --- | --- | --- | --- | --- |
| 1 | 100 | n/a | n/a | 100.0000 |
| 2 | 104 | 100.0000 | 4.0000 | 101.6000 |
| 3 | 99 | 101.6000 | −2.6000 | 100.5600 |
| 4 | 103 | 100.5600 | 2.4400 | 101.5360 |
| 5 | 107 | 101.5360 | 5.4640 | 103.7216 |
| 6 | 101 | 103.7216 | −2.7216 | 102.6330 |
| 7 | 105 | 102.6330 | 2.3670 | 103.5798 |
| 8 | 138 | 103.5798 | 34.4202 | 117.3479 |

**Calculation of the baseline error scale (periods 2–7).**

$$\mathrm{RMSE}=\sqrt{\frac{16+6.76+5.9536+29.8553+7.4071+5.6029}{6}}=\sqrt{11.9298}\approx 3.454$$

**Interpretation.**

- The one-step 95% interval for period 8 is approximately $103.58 \pm 1.96(3.454) = 103.58 \pm 6.77$, i.e., about $96.8K to $110.4K.
- The recorded $138K is outside this range. The standardized error is $34.42/3.454 \approx 9.97$ baseline standard deviations.
- Six residuals is a very small estimation sample, so the error scale is imprecise. The example is illustrative of mechanics, not of adequate sample size.

**Contamination effect.** Because SES updates the level using the anomalous value, $\ell_8$ jumps to about 117.35. If period 9 then records a normal $106K, the error is $106 - 117.35 = -11.35$. This is a spurious negative deviation caused by the earlier anomaly.

**Robust fix.** Cap the error used in the level update at $\pm 3\hat{\sigma}$ (about 10.36). The capped update gives $\ell_8 = 103.5798 + 0.4(10.36) \approx 107.72$, which keeps the baseline from being dragged upward by the suspect value.

---

### Worked Example: SARIMA Expectation and Residual Screening in Python

The following sketch (using `statsmodels`) fits a seasonal model on a pre-period and tests later months against the forecast. API details and defaults may vary by library version.

```python
import numpy as np
import pandas as pd
import statsmodels.api as sm
from statsmodels.tsa.seasonal import STL
from statsmodels.tsa.stattools import adfuller, kpss
from statsmodels.stats.diagnostic import acorr_ljungbox

# 1. Load monthly revenue as a regular monthly series
y = (pd.read_csv("revenue.csv", parse_dates=["month"], index_col="month")["revenue"]
       .asfreq("MS"))
ly = np.log(y)  # stabilize multiplicative seasonality

# 2. Stationarity checks on the differenced log series
d = ly.diff(1).diff(12).dropna()
print("ADF p-value :", adfuller(d)[1])
print("KPSS p-value:", kpss(d, nlags="auto")[1])

# 3. Split: baseline (presumed clean) vs. period under examination
train = ly.loc[:"2023-12"]
test  = ly.loc["2024-01":]

# 4. Fit airline-style SARIMA on the baseline
model = sm.tsa.SARIMAX(
    train, order=(0, 1, 1), seasonal_order=(0, 1, 1, 12),
    enforce_stationarity=False, enforce_invertibility=False
)
res = model.fit(disp=False)
print(res.summary())

# 5. Residual diagnostics (skip initial observations affected by differencing)
print(acorr_ljungbox(res.resid.iloc[13:], lags=[12, 24], return_df=True))

# 6. Out-of-sample expectation with prediction intervals
fc   = res.get_forecast(steps=len(test))
mean = fc.predicted_mean
ci   = fc.conf_int(alpha=0.05)

# 7. Standardized deviation of actuals from expectation (log scale)
z = (test - mean) / fc.se_mean
flags = pd.DataFrame({
    "actual": np.exp(test),
    "expected": np.exp(mean),
    "lower95": np.exp(ci.iloc[:, 0]),
    "upper95": np.exp(ci.iloc[:, 1]),
    "z": z,
    "flag": z.abs() > 3
})
print(flags[flags["flag"]])

# 8. Complementary view: robust STL remainder with MAD-based score
stl = STL(ly, period=12, robust=True).fit()
r = stl.resid
robust_z = 0.6745 * (r - r.median()) / (r - r.median()).abs().median()
print(robust_z[robust_z.abs() > 3.5])
```

**Notes**

- Multi-step forecast intervals widen with the horizon, so a given deviation becomes less "significant" further out. For monitoring, refit or update the model with one-step-ahead forecasts.
- The fitted model, parameters, residual diagnostics, and flagged items should all be saved with the workpapers.
- Thresholds such as $|z|>3$ and $3.5$ are conventions; tune them to the tolerable false-alarm rate.

---

### Method Selection Guide

| Situation | Suggested Approach |
| --- | --- |
| Short series, no seasonality | SES, Holt, ARIMA with small orders |
| Monthly revenue with stable seasonality | SARIMA, ETS(M,A,M) or log-ETS, STL + ARIMA |
| Known events or drivers | Dynamic regression with intervention dummies |
| Multiple interrelated accounts | VAR / VECM |
| Missing data, evolving components | State-space / structural models |
| Volatile financial returns | GARCH family |
| Many series with nonlinear drivers | Gradient boosting with lag features |
| Damages counterfactual with peers | Difference-in-differences, synthetic control, causal-impact models |

---

### Pitfalls and Limitations

- **Spurious regression.** Regressing one trending series on another often yields high $R^2$ and significant coefficients with no real relationship. Difference the data or test for cointegration.
- **Training on contaminated data.** If the baseline already contains manipulation, the model learns it as "normal." Prefer a baseline from a period believed clean and test sensitivity to the baseline choice.
- **Overfitting.** Highly parameterized models fit noise. Use information criteria and out-of-sample tests.
- **Ignoring structural change.** Acquisitions, policy changes, and regulatory shifts break historical relationships. Model them explicitly.
- **Multiple testing.** Screening many accounts or periods yields false positives by chance. Adjust thresholds or rank by effect size and materiality.
- **Short samples.** Many accounting series have fewer than 5 years of monthly data. Seasonal parameters then have large estimation error.
- **Look-ahead bias.** Using information not available at the time (revised data, future-informed parameters) invalidates back-tests.
- **Confusing statistical and economic significance.** A statistically extreme but immaterial deviation may not warrant investigation.

---

### Evidentiary and Documentation Considerations

- Record the data source, extraction date, and reconciliation to control totals.
- Document all transformations, exclusions, and imputations.
- State model assumptions, estimation method, software and version, and random seeds.
- Report diagnostics, accuracy metrics, and sensitivity to alternative specifications.
- Distinguish **facts** (observed data), **statistical findings** (deviations from expectation), and **inferences** (explanations for deviations).
- Avoid conclusions about intent. Statistical analysis identifies patterns; intent requires corroborating evidence.
- Retain code and outputs so that an independent expert can replicate the analysis.

---

**Key Points**

- Time series structure (trend, seasonality, autocorrelation) must be modeled before judging whether an observation is unusual.
- Stationarity, residual whiteness, and out-of-sample validation underpin credible forecasts and expectations.
- Forensic value lies in comparing *recorded* results with a *defensible expectation*, with explicit uncertainty.
- Robust methods (STL robust, MAD scores, capped updates) prevent anomalies from masking themselves.
- Parsimonious, explainable models are usually preferable in adversarial settings.

**Conclusion**

Time series analysis converts historical financial data into quantitative expectations and uncertainty bounds. Combined with sound data preparation, residual diagnostics, anomaly and change-point detection, and counterfactual forecasting, it supports audit analytical procedures, fraud detection, and damages quantification. Its output identifies where to look and how large a departure is. Establishing cause and intent still requires documentary evidence and investigative corroboration.

**Related Topics**

- Benford's Law and Digital Analysis of Ledger Data
- Regression Analysis and Discretionary Accruals Models (Jones, Modified Jones)
- Beneish M-Score and Financial Statement Ratio Analysis
- Statistical Sampling and Estimation in Audit Procedures
- Change-Point Detection and Statistical Process Control (CUSUM, EWMA)
- Event Studies and Difference-in-Differences for Damages
- Anomaly Detection with Machine Learning on Journal Entries
- Bayesian Structural Time Series and Causal-Impact Analysis
- Cointegration and Error-Correction for Revenue-Cash Relationships
- Expert Testimony Standards and Admissibility of Statistical Evidence
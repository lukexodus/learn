## Remaining Useful Life Estimation


### Introduction and Scope

In a Cyber-Physical System (CPS), Remaining Useful Life (RUL) estimation is the step that turns monitoring into foresight. Sensors, edge analytics, and models tell an operator how an asset is doing now. RUL estimation tells them how long it can keep performing its function under expected future conditions. That forecast feeds maintenance scheduling, spare-parts logistics, production planning, and safety cases in Industry 4.0 plants.

Two supporting concepts recur throughout:

- **Health Indicator (HI):** a scalar or low-dimensional quantity derived from sensor data (for example a fused vibration index or battery capacity) that tracks progression from healthy operation toward failure.
- **Degradation model:** a mathematical description of how the HI or an underlying damage state (crack length, wear depth, capacity fade) evolves over time.

RUL estimation combines these with a failure definition and a prediction engine to produce a forecast with quantified uncertainty.

**Key Points**

- RUL is a random variable conditioned on the observed history and the assumed future load, not a single number.
- Approaches fall into physics-based, statistical (reliability and stochastic-process), data-driven, and hybrid families. The choice depends on available failure data, physical knowledge, and required interpretability.
- The estimate is only as meaningful as the End-of-Life (EOL) definition behind it. Threshold, failure mode, and load scenario must be explicit.
- Evaluation requires accuracy metrics, prognostic-specific metrics (horizon, convergence), and calibration of uncertainty.
- A useful prognostic output ends in a decision (when to intervene), so cost asymmetry belongs in the design.

### Formal Definition of RUL

Let $T$ be the (random) time at which an asset reaches EOL, and let $\mathcal{D}_t$ denote all information up to the current time $t$ (sensor data, maintenance history, operating profile). The RUL is

$$\text{RUL}(t)=T-t\quad\text{given}\quad T>t,\ \mathcal{D}_t$$

For a degradation process $X(t)$ with failure threshold $w$, EOL is the first-passage time

$$T=\inf\{t:\ X(t)\ge w\}$$

and the quantity of interest is the predictive distribution $p(\text{RUL}=u\mid\mathcal{D}_t)$. When model parameters $\boldsymbol{\theta}$ and the current state $x_t$ are uncertain, the distribution is obtained by marginalization:

$$p(u\mid\mathcal{D}_t)=\iint p(u\mid\boldsymbol{\theta},x_t,\text{load})\ p(\boldsymbol{\theta},x_t\mid\mathcal{D}_t)\ d\boldsymbol{\theta}\,dx_t$$

**Survival-analysis view.** If $S(t)=P(T>t)$ is the reliability function and $h(t)$ the hazard rate, the conditional RUL survival function and the Mean Residual Life (MRL) are

$$P(\text{RUL}>u\mid T>t)=\frac{S(t+u)}{S(t)}=\exp\left(-\int_t^{t+u}h(s)\,ds\right),\qquad \text{MRL}(t)=\frac{1}{S(t)}\int_t^{\infty}S(s)\,ds$$

| Term | Meaning |
| --- | --- |
| End of Life (EOL) | Time $T$ at which the asset reaches the failure definition (threshold crossing, loss of function, or safety limit) |
| First Predicting Time (FPT) | Instant at which degradation is first detected and prognosis starts |
| Time unit of RUL | Operating hours, cycles, kilometers, or output units; should reflect the actual wear driver, not just calendar time |
| Prediction horizon | How far ahead the forecast is meaningful |
| Censored unit | A unit removed or still running without having failed; contributes partial information |
| Run-to-failure (RTF) data | Complete degradation histories from healthy state to failure |

### Position in Prognostics and Health Management

ISO 13374 defines a layered data-processing architecture for condition monitoring and diagnostics (data acquisition, data manipulation, state detection, health assessment, prognostics assessment, advisory generation), mirrored by the MIMOSA OSA-CBM specification. ISO 13381-1 gives general guidelines for prognostics, and IEEE 1856 provides a framework for PHM of electronic systems. RUL estimation lives in the Prognostics Assessment layer and feeds Advisory Generation.

```mermaid
flowchart LR
    A["Sensing and acquisition"] --> B["Feature extraction and HI construction"]
    B --> C["State detection and FPT"]
    C --> D["Degradation model selection and fitting"]
    D --> E["Prediction to EOL threshold"]
    E --> F["RUL distribution and confidence"]
    F --> G["Decision: maintenance, spares, load adaptation"]
    G --> H["Outcome logging: failures, repairs, censoring"]
    H --> D
    F --> I["Digital twin and dashboards"]
```

### RUL Output Forms and Prediction Horizon

| Output form | Content | Use |
| --- | --- | --- |
| Point estimate | A single value, e.g., the median | Dashboards, quick triage |
| Interval estimate | Lower and upper quantiles, e.g., 5% to 95% | Risk-aware planning |
| Full distribution | Density or samples of RUL | Cost-optimal decision rules |
| Probability of failure within horizon | $P(\text{RUL}\le\tau)$ | Mission planning, safety cases |
| Trajectory forecast | Future HI path plus EOL crossing | Explainability to maintenance engineers |

Two prediction regimes are distinguished:

- **Online (sequential) RUL:** updated whenever new data arrive, with the current state estimated from history.
- **Offline (design-time) life prediction:** based on nominal parameters and usage forecasts, as in fatigue life calculations.

The **future operating profile** (load, speed, temperature, duty cycle) strongly affects the degradation rate. A credible RUL statement therefore specifies the assumed future profile or reports results per scenario.

### Taxonomy of Estimation Approaches

```mermaid
flowchart LR
    R["RUL estimation"] --> P["Physics-based"]
    R --> S["Statistical and reliability"]
    R --> D["Data-driven ML"]
    R --> H["Hybrid"]
    P --> P1["Crack growth, wear, thermal aging laws"]
    P --> P2["Parameter updating with filters"]
    S --> S1["Survival and hazard models"]
    S --> S2["Stochastic processes: Wiener, Gamma, IG"]
    S --> S3["Similarity-based trajectory matching"]
    D --> D1["Indirect: HI extrapolation"]
    D --> D2["Direct: sequence-to-RUL networks"]
    H --> H1["Physics prior plus learned correction"]
    H --> H2["Digital-twin synchronization"]
```

| Family | Core idea | Data need | Interpretability | Extrapolation | Typical assets |
| --- | --- | --- | --- | --- | --- |
| Physics-based | Governing laws of damage evolution | Material and load parameters | High | Good if the model is valid | Structures, gears, insulation |
| Survival / reliability | Lifetime distributions and hazard | Failure times, censoring | High | Population level only | Fleets with few sensors |
| Stochastic process | Random HI increments with drift, first passage | Moderate RTF histories | High | Parametric | Bearings, tools, batteries |
| Bayesian filtering | Latent state plus observation model | Model structure | Medium to high | Depends on state model | Digital-twin prognostics |
| Similarity-based | Match current trajectory to library | Several RTF histories | Medium | Limited to library coverage | Engines, bearings |
| Machine learning | Learn the mapping from signals to RUL | Large labeled datasets | Low to medium | Weak outside training range | Complex multivariate systems |
| Hybrid | Physics structure with learned parameters or residuals | Both | Medium | Better than pure ML | Twin-supported assets |

**Direct versus indirect estimation.** Indirect methods first build an HI, then extrapolate it to the threshold. They are transparent, and the threshold can be changed without retraining. Direct methods map features to RUL in one step. They avoid hand-crafted thresholds, but the label (true RUL) must be known from historical failures, and the failure definition is baked into the model.

```mermaid
flowchart TD
    A["Start: define EOL and failure mode"] --> B{"Validated physical degradation model?"}
    B -- Yes --> C["Physics-based with online parameter updating"]
    B -- No --> D{"Run-to-failure histories available?"}
    D -- "Many units" --> E{"High-dimensional multivariate input?"}
    E -- Yes --> F["Deep sequence model plus uncertainty quantification"]
    E -- No --> G["Stochastic process or random-effects model on HI"]
    D -- "Few units" --> H["Similarity-based or Bayesian with informative priors"]
    D -- "Only lifetimes, no sensors" --> I["Survival models: Weibull or Cox"]
    C --> J["Hybrid correction if residual bias persists"]
```

### Prerequisites: Health Indicators, Thresholds, and FPT

**Health Indicator quality.** For a set of $M$ run-to-failure histories $h_j(k)$, $k=1,\dots,N_j$, three widely used quality measures are:

$$\text{Mon}=\frac{1}{M}\sum_{j=1}^{M}\frac{\left|\#(\Delta h_j>0)-\#(\Delta h_j<0)\right|}{N_j-1},\qquad \text{Tre}=\min_{i\ne j}\left|\rho(h_i,h_j)\right|,\qquad \text{Pro}=\exp\left(-\frac{\text{std}_j\,h_j(N_j)}{\text{mean}_j\left|h_j(1)-h_j(N_j)\right|}\right)$$

These are monotonicity, trendability (correlation after resampling to a common life axis), and prognosability (spread of the HI at failure relative to total change). A HI with high prognosability allows one fleet-wide failure threshold, which is the basis of indirect RUL estimation.

**Failure threshold $w$.** Options include functional or physical limits (battery capacity at a fixed fraction of nominal, commonly 80%, or a flank-wear limit for cutting tools), standards-based severity zones, empirical fleet statistics of the HI at failure, and probabilistic thresholds $w\sim\mathcal{N}(\mu_w,\sigma_w^2)$ that propagate threshold uncertainty. Alert and alarm limits derived from healthy-baseline statistics (such as $\mu+k\sigma$) detect departure from normal. They do not define EOL.

**FPT detection.** Prognosis should start when degradation is established. Common detectors are the 3-sigma rule with a persistence requirement, CUSUM, and Bayesian online change-point detection. A premature FPT lets noise drive the extrapolation, and a late FPT wastes lead time.

### Reliability and Survival-Based Estimation

When only failure times (and censoring) are available, or when sensing is sparse, lifetime distributions provide a baseline RUL.

**Weibull model.** With scale $\eta$ and shape $\beta$:

$$S(t)=\exp\left(-\left(\frac{t}{\eta}\right)^{\beta}\right),\qquad h(t)=\frac{\beta}{\eta}\left(\frac{t}{\eta}\right)^{\beta-1}$$

The shape parameter indicates the failure regime: $\beta<1$ decreasing hazard (infant mortality), $\beta\approx1$ constant hazard, $\beta>1$ increasing hazard (wear-out). For an asset that has survived to age $t$, the conditional RUL quantile at probability level $p$ solves $S(t+u)/S(t)=1-p$:

$$u_p=\eta\left[\left(\frac{t}{\eta}\right)^{\beta}-\ln(1-p)\right]^{1/\beta}-t$$

and the mean residual life has the closed form

$$\text{MRL}(t)=\eta\,e^{x}\,\Gamma\!\left(1+\tfrac{1}{\beta},\,x\right)-t,\qquad x=\left(\frac{t}{\eta}\right)^{\beta}$$

where $\Gamma(a,x)$ is the (non-regularized) upper incomplete gamma function.

**Censored likelihood.** For observed failures $i\in\mathcal{F}$ and right-censored units $i\in\mathcal{C}$:

$$\mathcal{L}(\boldsymbol{\theta})=\prod_{i\in\mathcal{F}}f(t_i;\boldsymbol{\theta})\prod_{i\in\mathcal{C}}S(t_i;\boldsymbol{\theta})$$

Ignoring censored units biases the lifetime estimate downward.

**Covariate-dependent survival.** The Cox proportional hazards model $h(t\mid\mathbf{z})=h_0(t)\exp(\boldsymbol{\beta}^{\top}\mathbf{z})$ and accelerated failure time (AFT) models incorporate covariates such as load, temperature, or HI-derived features. Extended Cox models with time-varying covariates use the sensor history directly. Joint models couple a longitudinal HI submodel with a survival submodel, which gives dynamic, individualized RUL predictions.

**Example**

```python
import numpy as np
from scipy.optimize import minimize
from scipy.special import gamma as gamma_fn, gammaincc

def weibull_nll(theta, t, event):
    eta, beta = np.exp(theta)
    z = (t / eta) ** beta
    log_f = np.log(beta / eta) + (beta - 1.0) * np.log(t / eta) - z   # failures
    log_s = -z                                                        # right-censored
    return -(log_f[event == 1].sum() + log_s[event == 0].sum())

def fit_weibull(t, event):
    t = np.asarray(t, float)
    event = np.asarray(event, int)
    res = minimize(weibull_nll, x0=np.log([t.mean(), 1.5]),
                   args=(t, event), method="Nelder-Mead")
    return tuple(np.exp(res.x))                     # (eta, beta)

def mean_residual_life(age, eta, beta):
    x = (age / eta) ** beta
    a = 1.0 + 1.0 / beta
    # gammaincc is regularized: Gamma(a, x) = gamma(a) * gammaincc(a, x)
    return eta * np.exp(x) * gamma_fn(a) * gammaincc(a, x) - age

def conditional_rul_quantile(age, p, eta, beta):
    """u such that P(RUL <= u | survived to age) = p."""
    x = (age / eta) ** beta
    return eta * (x - np.log1p(-p)) ** (1.0 / beta) - age

rng = np.random.default_rng(3)
life = 1000.0 * rng.weibull(2.5, 60)                # true eta=1000 h, beta=2.5
cens = rng.uniform(600.0, 1400.0, 60)               # removal times
t_obs = np.minimum(life, cens)
event = (life <= cens).astype(int)

eta, beta = fit_weibull(t_obs, event)
age = 600.0
print(f"eta={eta:.0f} h, beta={beta:.2f}")
print("MRL at 600 h:", round(mean_residual_life(age, eta, beta), 1))
print("RUL 5/50/95 %:", [round(conditional_rul_quantile(age, p, eta, beta), 1)
                         for p in (0.05, 0.5, 0.95)])
```

**Output**

With the true parameters ($\eta=1000$ h, $\beta=2.5$) the MRL at 600 h is approximately 438 h. The fitted values from 60 simulated units scatter around these numbers, and the exact printout depends on the random seed and the censoring draw. The RUL distribution is right-skewed, so the median is below the mean.

Population-level survival RUL does not use the individual asset's sensor data. It is a reasonable prior or fallback, and it is the natural choice when condition data are unavailable.

### Stochastic Degradation Process Models

Stochastic process models describe the HI as a random process $X(t)$ and obtain the RUL as a first-passage time.

#### Wiener Process with Drift

$$X(t)=x_0+\mu\,t+\sigma B(t)$$

Increments are independent Gaussian, so paths can fluctuate (suitable for noisy HIs). With current value $x_t$ and distance to threshold $d=w-x_t>0$, the RUL follows an Inverse Gaussian (IG) distribution with density

$$f(u)=\frac{d}{\sqrt{2\pi\sigma^2u^3}}\exp\left(-\frac{(d-\mu u)^2}{2\sigma^2u}\right),\qquad \mathbb{E}[\text{RUL}]=\frac{d}{\mu},\quad \text{Var}[\text{RUL}]=\frac{d\,\sigma^2}{\mu^3}$$

Nonlinear degradation is handled with a time transformation $\Lambda(t)$ (for example $t^q$ or an exponential form) applied to the drift term.

**Bayesian drift updating.** Fleet history supplies a prior $\mu\sim\mathcal{N}(\mu_0,\tau_0^2)$. After observing total increment $\Delta x$ over total time $\Delta t$ with known $\sigma^2$, the posterior is Gaussian:

$$\frac{1}{\tau_k^2}=\frac{1}{\tau_0^2}+\frac{\Delta t}{\sigma^2},\qquad \mu_k=\tau_k^2\left(\frac{\mu_0}{\tau_0^2}+\frac{\Delta x}{\sigma^2}\right)$$

Marginalizing the drift over $\mathcal{N}(\mu_k,\tau_k^2)$ gives a closed-form predictive RUL density:

$$f(u)=\frac{d}{\sqrt{2\pi u^3\left(\sigma^2+\tau_k^2u\right)}}\exp\left(-\frac{(d-\mu_ku)^2}{2u\left(\sigma^2+\tau_k^2u\right)}\right)$$

This expression places a small probability on negative drift, where the threshold might never be reached. It is an approximation that is adequate when $\mu_k/\tau_k$ is large.

#### Gamma Process

For strictly monotone damage (wear, corrosion), increments are independent and Gamma-distributed: $X(t+\Delta t)-X(t)\sim\text{Gamma}(\alpha\Delta t,\ \beta)$ with shape $\alpha\Delta t$ and rate $\beta$. Because paths are monotone, $\{T\le u\}=\{X(t+u)-X(t)\ge d\}$, and the RUL CDF is exact:

$$P(\text{RUL}\le u)=Q\left(\alpha u,\ \beta d\right)$$

where $Q(a,x)$ is the regularized upper incomplete gamma function. The moment estimators for irregular sampling are $\hat{m}=\sum\Delta x/\sum\Delta t$ (mean rate), $\hat{v}=\sum(\Delta x-\hat{m}\Delta t)^2/\sum\Delta t$ (variance rate), $\hat{\beta}=\hat{m}/\hat{v}$, and $\hat{\alpha}=\hat{m}\hat{\beta}$.

#### Choosing Between Process Families

| Process | Monotone paths | RUL distribution | Typical use |
| --- | --- | --- | --- |
| Wiener with drift | No | Inverse Gaussian (closed form) | Noisy HIs, measurement-contaminated trends |
| Gamma | Yes | Incomplete gamma (closed form) | Wear, corrosion, crack growth proxies |
| Inverse Gaussian process | Yes | Numerical or approximate | Increments with different dispersion than Gamma |
| Random-effects regression | Not applicable | Monte Carlo from posterior | Unit-to-unit variability across a fleet |

**Example**

```python
import numpy as np
from scipy.stats import invgauss
from scipy.special import gammaincc

def fit_wiener(t, x):
    dt, dx = np.diff(t), np.diff(x)
    mu = dx.sum() / dt.sum()
    sigma2 = np.mean((dx - mu * dt) ** 2 / dt)
    return mu, sigma2

def fit_gamma_process(t, x):
    dt, dx = np.diff(t), np.diff(x)
    m = dx.sum() / dt.sum()
    v = np.sum((dx - m * dt) ** 2) / dt.sum()
    beta = m / v                       # rate
    alpha = m * beta                   # shape per unit time
    return alpha, beta

def wiener_rul(d, mu, sigma2):
    mean, shape = d / mu, d ** 2 / sigma2
    return invgauss(mu=mean / shape, scale=shape)      # frozen IG(mean, shape)

def gamma_rul_cdf(u, d, alpha, beta):
    return gammaincc(alpha * np.asarray(u, float), beta * d)

def quantile_from_cdf(cdf, p, u_max, n=20000):
    grid = np.linspace(1e-9, u_max, n)
    return np.interp(p, cdf(grid), grid)

def posterior_drift(mu0, tau0, sigma2, dx_sum, dt_sum):
    prec = 1.0 / tau0 ** 2 + dt_sum / sigma2
    mean = (mu0 / tau0 ** 2 + dx_sum / sigma2) / prec
    return mean, np.sqrt(1.0 / prec)

def rul_pdf_random_drift(u, d, m, tau, sigma2):
    v = u * (sigma2 + tau ** 2 * u)
    return d / (u * np.sqrt(2.0 * np.pi * v)) * np.exp(-(d - m * u) ** 2 / (2.0 * v))

# Synthetic monotone degradation: increments ~ Gamma(shape=0.5, scale=0.02) per unit time
rng = np.random.default_rng(11)
t = np.arange(0.0, 101.0)
x = np.concatenate([[0.0], np.cumsum(rng.gamma(0.5, 0.02, size=100))])
w = 1.8
d = w - x[-1]

mu, s2 = fit_wiener(t, x)
ig = wiener_rul(d, mu, s2)
a, b = fit_gamma_process(t, x)

print("Wiener RUL 5/50/95:", np.round(ig.ppf([0.05, 0.5, 0.95]), 1))
print("Gamma  RUL 5/50/95:", np.round(
    [quantile_from_cdf(lambda u: gamma_rul_cdf(u, d, a, b), p, 400.0)
     for p in (0.05, 0.5, 0.95)], 1))
```

**Output**

The simulated drift is about 0.01 per time unit, so with $d\approx0.8$ both models center the RUL near 80 time units, with a 5% to 95% spread on the order of 60 to 100. The Wiener (IG) interval is slightly symmetric around that center, while the Gamma process, which respects monotonicity, reflects the actual increment distribution. Exact values depend on the seed. Intervals computed from plug-in parameters understate uncertainty, so a Bayesian parameter treatment (such as the random-drift density above) widens them appropriately.

### Bayesian Filtering for Online Estimation

A state-space formulation separates the hidden degradation state $\mathbf{x}_k$ from the noisy HI observation $z_k$:

$$\mathbf{x}_k=f(\mathbf{x}_{k-1},\boldsymbol{\theta})+\mathbf{w}_k,\qquad z_k=h(\mathbf{x}_k)+v_k$$

**Kalman Filter (linear Gaussian).** Prediction and update:

$$\hat{\mathbf{x}}_{k|k-1}=F\hat{\mathbf{x}}_{k-1|k-1},\qquad P_{k|k-1}=FP_{k-1|k-1}F^{\top}+Q$$



$$K_k=P_{k|k-1}H^{\top}\left(HP_{k|k-1}H^{\top}+R\right)^{-1},\quad \hat{\mathbf{x}}_{k|k}=\hat{\mathbf{x}}_{k|k-1}+K_k\left(z_k-H\hat{\mathbf{x}}_{k|k-1}\right),\quad P_{k|k}=(I-K_kH)P_{k|k-1}$$

A locally linear trend uses the state $[\text{level},\text{rate}]^{\top}$ with $F=\begin{bmatrix}1&\Delta t\\0&1\end{bmatrix}$ and $H=[1\ \ 0]$. The filter separates measurement noise from the underlying trend, and the posterior $(\hat{\mathbf{x}},P)$ is the starting point for propagation to the threshold.

**Extended and Unscented Kalman Filters** handle mild nonlinearities (battery equivalent-circuit models, wear laws) by linearization or sigma-point propagation.

**Particle Filter (PF).** The posterior is represented by weighted samples, which supports non-Gaussian noise and strong nonlinearity. A standard PF-based RUL procedure is:

1. Initialize $N$ particles over state and model parameters (parameters are appended to the state for joint estimation).
2. For each observation, propagate particles through $f$ with process noise, weight them by the likelihood $p(z_k\mid\mathbf{x}_k^{(i)})$, and normalize.
3. Resample when the effective sample size $1/\sum_i (w^{(i)})^2$ falls below a threshold (for example $N/2$).
4. At the prediction time, propagate each particle forward without observations, using the assumed future load profile, until it crosses $w$. The crossing time minus the current time is that particle's RUL sample.
5. Form the weighted empirical distribution of RUL.

Particle impoverishment (loss of diversity in parameter dimensions) can be mitigated with kernel smoothing of parameters or artificial parameter evolution. Filter noise settings are tuning parameters that should be validated on held-out units.

**Example**

```python
import numpy as np
rng = np.random.default_rng(7)

def make_FQ(dt, q):
    F = np.array([[1.0, dt], [0.0, 1.0]])
    Q = q * np.array([[dt ** 3 / 3.0, dt ** 2 / 2.0],
                      [dt ** 2 / 2.0, dt]])          # rate performs a random walk
    return F, Q

def kalman_trend(z, dt, q, r):
    """Local linear trend. State = [level, rate]; observation = level + noise(var r)."""
    F, Q = make_FQ(dt, q)
    H = np.array([1.0, 0.0])
    x = np.array([z[0], 0.0])
    P = np.diag([r, 1.0])                 # prior variance on the rate: scale-dependent, set generously
    for zk in z[1:]:
        x = F @ x
        P = F @ P @ F.T + Q
        S = P[0, 0] + r
        K = P[:, 0] / S
        x = x + K * (zk - x[0])
        P = (np.eye(2) - np.outer(K, H)) @ P
    return x, P

def kalman_rul(x, P, w, dt, q, n=5000, horizon=3000):
    """Monte Carlo first passage from the filtered posterior; samples that never cross are censored."""
    F, Q = make_FQ(dt, q)
    Lc = np.linalg.cholesky(Q)
    s = rng.multivariate_normal(x, P, size=n)
    level, rate = s[:, 0].copy(), s[:, 1].copy()
    rul = np.full(n, horizon * dt)                    # censored value
    alive = level < w
    rul[~alive] = 0.0
    for k in range(1, horizon + 1):
        e = rng.standard_normal((n, 2)) @ Lc.T
        level = level + rate * dt + e[:, 0]
        rate = rate + e[:, 1]
        hit = alive & (level >= w)
        rul[hit] = k * dt
        alive &= ~hit
        if not alive.any():
            break
    return rul, float(alive.mean())                   # samples, fraction not yet crossed

# Usage:
# x_hat, P = kalman_trend(hi_series, dt=1.0, q=1e-7, r=1e-3)
# rul, frac_cens = kalman_rul(x_hat, P, w=1.0, dt=1.0, q=1e-7)
# print(np.percentile(rul, [5, 50, 95]), frac_cens)
```

The noise intensities $q$ and $r$ must be estimated (for example by maximum likelihood or on a healthy segment). A large censored fraction signals that a meaningful share of the posterior has non-positive drift, which is itself diagnostic information about the HI's trend.

### Physics-Based Estimation

When damage mechanics are well understood, physical laws provide structure and extrapolate beyond observed data.

**Fatigue crack growth (Paris law)**

$$\frac{da}{dN}=C\,(\Delta K)^m,\qquad \Delta K=Y\,\Delta\sigma\sqrt{\pi a}$$

For constant geometry factor $Y$ and stress range $\Delta\sigma$, and $m\ne2$, integrating from the current crack length $a_t$ to the critical length $a_c$ gives the remaining cycles in closed form:

$$N_{\text{rem}}=\frac{a_c^{\,1-m/2}-a_t^{\,1-m/2}}{C\left(1-\frac{m}{2}\right)\left(Y\Delta\sigma\sqrt{\pi}\right)^{m}}$$

**Other common laws**

| Mechanism | Model | Notes |
| --- | --- | --- |
| Sliding wear | Archard: $V=kFs/H$ | Wear coefficient $k$ varies widely and is usually identified online |
| Thermal aging | Arrhenius: $L=A\exp\left(\frac{E_a}{k_BT}\right)$ | Rule-of-thumb "life halves per 10 K" is an approximation [Inference] |
| Cumulative fatigue | Miner: $D=\sum_i n_i/N_i$, failure at $D\ge1$ | Linear, ignores load-sequence effects |
| Battery capacity fade | Empirical, e.g., $Q_k=a\,e^{bk}+c\,e^{dk}$ | Parameters tracked by filters; EOL often at a fraction of nominal capacity |
| Bearing spall growth | Defect-propagation laws combined with vibration models | Model-structure dependent |

**Uncertainty handling.** Material parameters are random and correlated. In the Paris law, $\ln C$ and $m$ are strongly negatively correlated because they describe one fitted line. A practical way to sample them consistently is to parameterize by the growth rate at a reference stress-intensity range, $r_{ref}=C\,\Delta K_{ref}^{\,m}$, and sample $(m,r_{ref})$ instead of $(m,C)$. Measured crack sizes and load histories then update the posterior through a filter (see the previous section).

**Example**

```python
import numpy as np
rng = np.random.default_rng(1)

def paris_remaining_cycles(a_t, a_c, C, m, dsigma, Y=1.12):
    """a in meters, dsigma in MPa, C in (m/cycle)/(MPa*sqrt(m))^m. Valid for m != 2."""
    e = 1.0 - m / 2.0
    k = C * (Y * dsigma * np.sqrt(np.pi)) ** m
    return (a_c ** e - a_t ** e) / (k * e)

n = 20000
dK_ref = 10.0                                    # MPa*sqrt(m), pivot for the (m, C) correlation
m = rng.normal(3.0, 0.1, n)
r_ref = rng.lognormal(np.log(6.9e-9), 0.3, n)    # growth rate at dK_ref (illustrative magnitude)
C = r_ref / dK_ref ** m
dsig = rng.normal(100.0, 5.0, n)                 # future load-scenario uncertainty

N = paris_remaining_cycles(a_t=0.002, a_c=0.020, C=C, m=m, dsigma=dsig)
print("Nominal:", paris_remaining_cycles(0.002, 0.020, 6.9e-12, 3.0, 100.0))
print("RUL cycles 5/50/95 %:", np.percentile(N, [5, 50, 95]).round(-3))
```

**Output**

For the nominal parameters ($m=3$, $C=6.9\times10^{-12}$, $\Delta\sigma=100$ MPa, crack growth from 2 mm to 20 mm) the remaining life is approximately $5.7\times10^{5}$ cycles. The Monte Carlo interval is wide and right-skewed because life depends on the load range raised to the power $m$. The parameter values are illustrative and must be replaced by material- and environment-specific data for any real assessment.

### Similarity-Based Estimation

Similarity (instance-based, trajectory-matching) methods build a library of historical run-to-failure HI trajectories $\{h_j\}$. For a new unit with recent HI window $\mathbf{q}$ of length $L$, each library trajectory is scanned for the best-matching segment. If the best match in unit $j$ ends at index $\tau_j$, that unit's implied RUL is $N_j-\tau_j$. The matches are combined with weights that decay with distance:

$$d_j=\min_{\tau}\sqrt{\frac{1}{L}\sum_{l=0}^{L-1}\left(q_l-h_j[\tau-L+1+l]\right)^2},\qquad \widehat{\text{RUL}}=\sum_{j\in\mathcal{K}}\omega_j\,(N_j-\tau_j),\quad \omega_j\propto\exp\left(-\frac{d_j^2}{\lambda^2}\right)$$

where $\mathcal{K}$ is the set of $k$ closest units. The weighted spread of the implied RULs gives a simple uncertainty estimate. Strengths are simplicity and a natural handling of multiple degradation shapes. Weaknesses are dependence on library coverage and sensitivity to offsets between units, which is why the HI should be normalized to the unit's healthy baseline first.

**Example**

```python
import numpy as np

def similarity_rul(h_test, library, win=30, k=5):
    """library: list of 1-D HI arrays, each recorded from healthy state to failure."""
    h_test = np.asarray(h_test, float)
    L = min(win, len(h_test))
    q = h_test[-L:]
    cands = []
    for h in library:
        h = np.asarray(h, float)
        if len(h) < L:
            continue
        W = np.lib.stride_tricks.sliding_window_view(h, L)      # all windows of length L
        d = np.sqrt(np.mean((W - q) ** 2, axis=1))
        j = int(np.argmin(d))
        cands.append((d[j], len(h) - 1 - (j + L - 1)))          # (distance, implied RUL)
    cands.sort(key=lambda c: c[0])
    top = cands[:k]
    d = np.array([c[0] for c in top])
    r = np.array([c[1] for c in top], float)
    lam = np.median(d) + 1e-12
    w = np.exp(-(d / lam) ** 2)
    w /= w.sum()
    mean = float(np.sum(w * r))
    std = float(np.sqrt(np.sum(w * (r - mean) ** 2)))
    return mean, std, r, w
```

### Machine Learning Models for Direct RUL Prediction

**Problem framing.** Inputs are windows of multivariate sensor data (or engineered features) of length $L$, and the target is the RUL at the window's end.

**Target design.** Early in life the true RUL is not observable from the data, since a healthy machine looks the same 400 cycles or 300 cycles before failure. A **piecewise-linear target** caps the label:

$$y_k=\min\left(R_{max},\ N-k\right)$$

with $R_{max}$ chosen from where degradation becomes visible (values around 125 are common on turbofan benchmarks). The cap prevents the network from fitting an unobservable quantity and usually improves error near EOL, where accuracy matters most.

**Architectures**

| Model | Characteristics |
| --- | --- |
| Gradient boosting / random forest on engineered features | Strong tabular baselines, edge-friendly, fast inference |
| 1D-CNN / Temporal Convolutional Network | Local temporal patterns, parallel training, efficient inference |
| LSTM / GRU | Sequence memory, widely used for RTF sequences |
| Transformer | Global attention over long windows, higher compute and data demand |
| Autoencoder + regressor | Learns a compact health representation first, then maps it to RUL |
| Physics-informed networks | Add physics-based loss terms to regularize extrapolation |

**Uncertainty quantification.** Point predictions from neural networks are not calibrated. Common remedies:

- **Quantile regression** with the pinball loss $\ell_q(y,\hat{y})=\max\left(q(y-\hat{y}),(q-1)(y-\hat{y})\right)$, producing interval bounds directly.
- **Deep ensembles** and **Monte Carlo dropout**, approximating predictive variance.
- **Heteroscedastic Gaussian or Weibull output heads**, trained by negative log-likelihood.
- **Split conformal prediction**, which wraps any point predictor with an interval whose coverage is approximately guaranteed under exchangeability between calibration and test data.

**Data handling rules.** Split by unit (never by random windows, since neighboring windows are nearly identical). Compute normalization statistics on training units only. Normalize per operating regime when multiple regimes exist. Evaluate at the last observed window of each test unit and also across the life fraction.

**Transfer learning** addresses the main industrial obstacle (few failures per asset type). Common strategies are pretraining on simulated or laboratory data followed by fine-tuning on field data, and domain-adversarial training to align feature distributions across machines, loads, or sites.

**Example**

```python
import numpy as np
import torch
import torch.nn as nn

QS = torch.tensor([0.05, 0.50, 0.95])

def pinball(pred, y, qs=QS):
    e = y.unsqueeze(1) - pred                         # (B, Q)
    return torch.mean(torch.maximum(qs * e, (qs - 1.0) * e))

class QuantileCNN(nn.Module):
    def __init__(self, n_feat, n_q=3, ch=32):
        super().__init__()
        self.net = nn.Sequential(
            nn.Conv1d(n_feat, ch, 5, padding=2), nn.ReLU(),
            nn.Conv1d(ch, ch, 5, padding=2), nn.ReLU(),
            nn.AdaptiveAvgPool1d(1), nn.Flatten(),
            nn.Linear(ch, 64), nn.ReLU(), nn.Linear(64, n_q))
    def forward(self, x):                              # x: (B, T, F)
        out = self.net(x.transpose(1, 2))
        return torch.sort(out, dim=1).values           # enforce non-crossing quantiles

def train(model, X, y, epochs=30, lr=1e-3, bs=256):
    X = torch.tensor(X, dtype=torch.float32)
    y = torch.tensor(y, dtype=torch.float32)
    opt = torch.optim.Adam(model.parameters(), lr=lr)
    for _ in range(epochs):
        perm = torch.randperm(len(X))
        for i in range(0, len(X), bs):
            idx = perm[i:i + bs]
            opt.zero_grad()
            loss = pinball(model(X[idx]), y[idx])
            loss.backward()
            opt.step()
    return model

def split_conformal(pred_cal, y_cal, pred_test, alpha=0.1):
    """Symmetric interval around a point prediction; calibration units must be disjoint from training units."""
    s = np.abs(np.asarray(y_cal) - np.asarray(pred_cal))
    n = len(s)
    k = min(int(np.ceil((n + 1) * (1 - alpha))), n)
    qhat = np.sort(s)[k - 1]
    return pred_test - qhat, pred_test + qhat
```

Conformal guarantees assume exchangeability. Windows from the same unit are strongly dependent, so calibration should use whole held-out units and the coverage should be verified empirically.

### Hybrid and Digital-Twin-Based Estimation

Hybrid prognostics combine physical structure with data-driven adaptation:

- **Parameter tracking:** a physics-based twin has its damage parameters (friction, stiffness loss, wear coefficient, internal resistance) estimated online by a filter. The tracked parameter acts as the HI, and the model propagates it to EOL under the planned load.
- **Residual learning:** a learned model predicts the discrepancy between the physical model and measurements, correcting systematic bias.
- **Simulation-augmented learning:** the twin generates synthetic degradation data covering rare failure modes, which pretrains ML models later adapted to real data.
- **Constrained learning:** ML predictions are constrained or penalized to respect physical facts (irreversible wear, bounded rates).

A digital twin also enables **what-if RUL**: running the same asset state through alternative load profiles to quantify how derating or rescheduling extends life.

### Uncertainty Quantification and Calibration

| Source | Typical treatment |
| --- | --- |
| Measurement noise | Filtering, explicit observation-noise model |
| Process variability (random degradation increments) | Stochastic process models |
| Unit-to-unit variability | Random effects, hierarchical Bayesian models |
| Parameter uncertainty | Posterior distributions, bootstrap |
| Model-form uncertainty | Model ensembles, Bayesian model averaging |
| Future load and environment | Scenario-based prediction, load forecasting |
| Threshold definition | Probabilistic threshold |
| Data quality (drift, sensor faults, missing data) | Sensor validation, imputation, quality flags |

**Calibration checks.** A forecast is calibrated if its stated probabilities match observed frequencies. Practical diagnostics are:

- **Interval coverage:** the fraction of true RULs falling inside nominal intervals (for example 90%) across many units and time points.
- **Probability Integral Transform (PIT):** if the predictive CDF is $F_t$, then $F_t(\text{RUL}_{true})$ should be uniform on $[0,1]$. A U-shaped histogram signals overconfidence, and a hump-shaped one signals underconfidence.
- **Sharpness:** among calibrated forecasts, narrower intervals are better.
- **Proper scoring rules** such as the Continuous Ranked Probability Score (CRPS), which rewards both calibration and sharpness.

### Evaluation Metrics

Let $d_i=\widehat{\text{RUL}}_i-\text{RUL}^{*}_i$, where positive $d_i$ means a late (optimistic) prediction.

$$\text{RMSE}=\sqrt{\frac{1}{n}\sum_i d_i^2},\qquad \text{MAE}=\frac{1}{n}\sum_i|d_i|$$

**Asymmetric score** (used in the 2008 PHM data challenge), penalizing late predictions more heavily:

$$s=\sum_i\begin{cases}e^{-d_i/13}-1,& d_i<0\\ e^{d_i/10}-1,& d_i\ge0\end{cases}$$

**Prognostic-specific metrics** (as formalized by Saxena and colleagues) evaluate predictions over the life of a unit:

| Metric | Definition |
| --- | --- |
| Prognostic Horizon (PH) | The span $t_{EOL}-t_i$, where $t_i$ is the first time from which predictions remain within an accuracy band $\pm\alpha$ of the true RUL (optionally with probability at least $\beta$) |
| $\alpha$–$\lambda$ accuracy | At time $t_\lambda=t_P+\lambda(t_{EOL}-t_P)$, is $(1-\alpha)\,\text{RUL}^{*}\le\widehat{\text{RUL}}\le(1+\alpha)\,\text{RUL}^{*}$? |
| Relative Accuracy (RA) | $\text{RA}_\lambda=1-\frac{\left|\text{RUL}^{*}(t_\lambda)-\widehat{\text{RUL}}(t_\lambda)\right|}{\text{RUL}^{*}(t_\lambda)}$ |
| Convergence | How quickly the error metric improves as more data accumulate (qualitatively, steeper is better) |

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 430" width="760" height="430" role="img">
<title>RUL prediction versus true RUL with alpha-bound cone (svg_diagram)</title>
<rect x="0" y="0" width="760" height="430" fill="#ffffff" />
<text x="380" y="24" text-anchor="middle" font-family="sans-serif" font-size="16" font-weight="bold" fill="#222222">RUL Prediction Accuracy and Prognostic Horizon (svg_diagram)</text>
<polygon points="80,50 700,350 80,150" fill="#aed6f1" fill-opacity="0.45" stroke="#2874a6" stroke-width="1" stroke-dasharray="5,4" />
<line x1="80" y1="350" x2="725" y2="350" stroke="#333333" stroke-width="2" marker-end="url(#ar)" />
<line x1="80" y1="350" x2="80" y2="40" stroke="#333333" stroke-width="2" marker-end="url(#ar)" />
<text x="400" y="376" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#222222">Time t (EOL at t = T)</text>
<text x="26" y="200" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#222222" transform="rotate(-90 26 200)">Remaining useful life</text>
<text x="70" y="104" text-anchor="end" font-family="sans-serif" font-size="12" fill="#222222">T</text>
<text x="70" y="354" text-anchor="end" font-family="sans-serif" font-size="12" fill="#222222">0</text>
<text x="700" y="368" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#222222">EOL</text>
<line x1="80" y1="100" x2="700" y2="350" stroke="#1e8449" stroke-width="2.5" />
<polyline points="80,40 150,110 220,175 290,170 360,222 430,236 500,274 570,296 640,327 700,350" fill="none" stroke="#c0392b" stroke-width="2" />
<line x1="80" y1="0" x2="80" y2="0" stroke="#c0392b" />
<line x1="150" y1="74" x2="150" y2="146" stroke="#c0392b" stroke-width="1.5" />
<line x1="220" y1="144" x2="220" y2="206" stroke="#c0392b" stroke-width="1.5" />
<line x1="290" y1="144" x2="290" y2="196" stroke="#c0392b" stroke-width="1.5" />
<line x1="360" y1="200" x2="360" y2="244" stroke="#c0392b" stroke-width="1.5" />
<line x1="430" y1="219" x2="430" y2="253" stroke="#c0392b" stroke-width="1.5" />
<line x1="500" y1="261" x2="500" y2="287" stroke="#c0392b" stroke-width="1.5" />
<line x1="570" y1="288" x2="570" y2="304" stroke="#c0392b" stroke-width="1.5" />
<line x1="640" y1="323" x2="640" y2="331" stroke="#c0392b" stroke-width="1.5" />
<circle cx="80" cy="40" r="3.5" fill="#c0392b" />
<circle cx="150" cy="110" r="3.5" fill="#c0392b" />
<circle cx="220" cy="175" r="3.5" fill="#c0392b" />
<circle cx="290" cy="170" r="3.5" fill="#c0392b" />
<circle cx="360" cy="222" r="3.5" fill="#c0392b" />
<circle cx="430" cy="236" r="3.5" fill="#c0392b" />
<circle cx="500" cy="274" r="3.5" fill="#c0392b" />
<circle cx="570" cy="296" r="3.5" fill="#c0392b" />
<circle cx="640" cy="327" r="3.5" fill="#c0392b" />
<circle cx="700" cy="350" r="3.5" fill="#c0392b" />
<line x1="150" y1="60" x2="150" y2="350" stroke="#7f8c8d" stroke-width="1.2" stroke-dasharray="4,4" />
<line x1="150" y1="398" x2="700" y2="398" stroke="#333333" stroke-width="1.5" marker-start="url(#arb)" marker-end="url(#ar)" />
<text x="425" y="418" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#222222">Prognostic horizon (PH): predictions stay inside the cone</text>
<line x1="470" y1="48" x2="500" y2="48" stroke="#1e8449" stroke-width="2.5" />
<text x="506" y="52" font-family="sans-serif" font-size="12" fill="#222222">True RUL</text>
<line x1="470" y1="68" x2="500" y2="68" stroke="#c0392b" stroke-width="2" />
<text x="506" y="72" font-family="sans-serif" font-size="12" fill="#222222">Predicted RUL with interval</text>
<rect x="470" y="80" width="30" height="12" fill="#aed6f1" fill-opacity="0.6" stroke="#2874a6" stroke-dasharray="3,3" />
<text x="506" y="91" font-family="sans-serif" font-size="12" fill="#222222">Accuracy cone (+/-20% of true RUL)</text>
</svg>

**Example**

```python
import numpy as np

def rmse(pred, true):
    pred, true = np.asarray(pred, float), np.asarray(true, float)
    return float(np.sqrt(np.mean((pred - true) ** 2)))

def phm08_score(pred, true):
    d = np.asarray(pred, float) - np.asarray(true, float)
    return float(np.sum(np.where(d < 0, np.exp(-d / 13.0) - 1.0, np.exp(d / 10.0) - 1.0)))

def alpha_lambda(t, rul_pred, t_p, t_eol, alpha=0.2, lambdas=(0.25, 0.5, 0.75)):
    t, rul_pred = np.asarray(t, float), np.asarray(rul_pred, float)
    out = {}
    for lam in lambdas:
        t_l = t_p + lam * (t_eol - t_p)
        i = int(np.argmin(np.abs(t - t_l)))
        true = t_eol - t[i]
        out[lam] = bool((1 - alpha) * true <= rul_pred[i] <= (1 + alpha) * true)
    return out

def prognostic_horizon(t, rul_pred, t_eol, alpha=0.2):
    """Earliest time after which all predictions stay within +/- alpha of true RUL."""
    t, rul_pred = np.asarray(t, float), np.asarray(rul_pred, float)
    true = t_eol - t
    ok = np.abs(rul_pred - true) <= alpha * true
    for i in range(len(t)):
        if ok[i:].all():
            return t_eol - t[i]
    return 0.0

def interval_coverage(lo, hi, y):
    lo, hi, y = map(np.asarray, (lo, hi, y))
    return float(np.mean((y >= lo) & (y <= hi)))

def crps_samples(samples, y):
    s = np.sort(np.asarray(samples, float))
    n = len(s)
    term1 = np.mean(np.abs(s - y))
    i = np.arange(1, n + 1)
    mean_pair = 2.0 * np.sum((2 * i - n - 1) * s) / (n * n)      # E|X - X'|
    return float(term1 - 0.5 * mean_pair)
```

**Evaluation protocol guidance**

- Report metrics at several life fractions, not only at the final window, since early-life accuracy determines the usable lead time.
- Use leave-one-unit-out or grouped cross-validation, and keep an untouched test set of units.
- Report both accuracy (RMSE, score) and probabilistic quality (coverage, CRPS).
- Treat the asymmetric score as one lens: its constants (13 and 10) encode one particular cost preference and should be replaced by application-specific costs where known.

### Benchmark Datasets

| Dataset | Domain | Notes |
| --- | --- | --- |
| NASA C-MAPSS (FD001 to FD004) | Simulated turbofan engines | 21 sensors and 3 operating settings; subsets differ in number of operating conditions and fault modes; test trajectories are truncated with provided true RUL |
| NASA IMS bearing | Run-to-failure bearings | Periodic high-rate vibration snapshots from long tests |
| IEEE PHM 2012 (PRONOSTIA / FEMTO-ST) | Accelerated bearing degradation | Vibration and temperature under multiple operating conditions |
| XJTU-SY bearings | Run-to-failure bearings | Multiple speeds and loads |
| NASA and CALCE battery datasets | Li-ion cells | Cycling with capacity and impedance measurements |
| NASA milling | Tool wear | Force, vibration, acoustic emission with flank-wear labels |

File layouts, sample counts, and licensing should be verified against current dataset documentation before use.

### From RUL to Maintenance Decisions

A RUL distribution has value only when it changes a decision. Let $R$ be the true remaining life with predictive CDF $F$, and let $\tau$ be the planned time until intervention. Under linear costs, with earliness cost $c_e$ per unit of unused life and lateness cost $c_l$ per unit of time spent beyond failure (downtime, damage), the expected cost is

$$J(\tau)=c_e\,\mathbb{E}\left[(R-\tau)^{+}\right]+c_l\,\mathbb{E}\left[(\tau-R)^{+}\right]$$

Setting $dJ/d\tau=0$ gives the critical-ratio rule:

$$F(\tau^{*})=\frac{c_e}{c_e+c_l}$$

so the optimal intervention time is a **quantile of the RUL distribution**, not its mean. If failure is far more costly than early replacement, $\tau^{*}$ falls in the lower tail (for example the 5th percentile). A complementary trigger is a risk threshold on a planning horizon $\tau_{lead}$ (the time needed to order parts and schedule crew):

$$\text{schedule maintenance when}\quad P(\text{RUL}\le\tau_{lead})\ge p^{*}$$

Both rules assume the cost structure is known and that the RUL forecast is calibrated. With a miscalibrated forecast, optimizing against it yields systematically poor decisions.

### Deployment in Industry 4.0 Systems

**Tiered architecture**

| Tier | Typical RUL-related functions |
| --- | --- |
| Edge (gateway or PLC-adjacent IPC) | High-rate acquisition, feature and HI computation, lightweight filters (Kalman, EWMA), anomaly checks |
| Fog (plant server) | Per-asset RUL updates, fleet statistics, model serving |
| Cloud | Fleet-level training, population priors, hyperparameter search, model registry |
| Enterprise (MES, ERP, CMMS) | Work-order generation, spare-parts planning, scheduling |

**Interoperability.** RUL and HI values can be published as OPC UA variables (with engineering units, ranges, and status codes), as MQTT messages with a stable schema, or as an Asset Administration Shell submodel so that MES, ERP, and CMMS systems consume them uniformly. Include asset identifier, timestamp, model version, assumptions (threshold and load scenario), and quality flags.

```json
{
  "assetId": "pump-017",
  "timestamp": "2026-10-24T08:15:00Z",
  "rul": {"p05": 112.0, "p50": 164.0, "p95": 231.0, "unit": "h"},
  "assumptions": {"threshold": "hi>=1.0", "loadScenario": "nominal-duty"},
  "hi": {"name": "fused_health", "value": 0.62},
  "modelVersion": "wiener-bayes-2.3.1",
  "quality": "GOOD"
}
```

**Operational concerns**

| Concern | Practice |
| --- | --- |
| Maintenance resets | Detect interventions from CMMS records. Treat a full renewal as a new life and a partial repair as a state update, not as continued degradation |
| Concept drift | Monitor input and HI distributions, re-baseline after retrofits, and trigger retraining on drift |
| Label scarcity | Use censored likelihoods, simulation, transfer learning, and population priors |
| Data quality | Sensor-fault detection, imputation, clock synchronization |
| Latency and bandwidth | Compute HI at the edge, quantize or prune ML models, send features rather than raw waveforms |
| Security and integrity | Authenticated, encrypted transport; signed model artifacts; tamper-evident logging |
| Governance | Version models, thresholds, and assumptions; keep audit trails of maintenance decisions made from RUL |
| Closed-loop learning | Log actual failures, replacements, and removals so that parameters and priors improve with time |

### End-to-End Workflow Example

**Example**

Scenario: a fleet of motor-driven pumps monitored with bearing-housing accelerometers; a subset of the fleet has failed historically.

1. **Define failure:** EOL is the fused HI reaching 1.0 (calibrated so that 1.0 corresponds to a vibration severity requiring replacement), with threshold uncertainty $\sigma_w$ estimated from historical failures.
2. **Build the HI:** extract time, envelope, and wavelet features; normalize for speed and load; select features by monotonicity, trendability, and prognosability; fuse with a distance-based or reconstruction-based index; smooth.
3. **Detect FPT:** trigger prognosis after several consecutive HI values exceed a healthy-baseline percentile.
4. **Fit the population prior:** estimate $(\mu_0,\tau_0,\sigma^2)$ of a Wiener degradation model across historical units.
5. **Update online:** for each new observation, update the unit's drift posterior and compute the predictive RUL density.
6. **Cross-check:** run a particle filter or similarity-based estimate in parallel and flag disagreement beyond the stated intervals.
7. **Decide:** compute the cost-optimal quantile $F^{-1}\left(\frac{c_e}{c_e+c_l}\right)$ and compare it with the parts-and-crew lead time.
8. **Publish:** send quantiles, assumptions, and model version to the CMMS and digital twin.
9. **Learn:** after the replacement, record outcome and inspection findings, check forecast calibration, and refit population parameters.

**Output**

A dashboard showing the fused HI against its threshold, a fan chart of RUL quantiles narrowing as the unit approaches EOL, and an advisory event such as "plan bearing replacement within the next maintenance window" generated when the decision quantile falls below the lead time.

### Common Pitfalls and Best Practices

- **Undefined EOL:** a RUL without an explicit threshold, failure mode, and load assumption is not interpretable or comparable.
- **Data leakage:** split by unit. Random window splits inflate accuracy because adjacent windows are nearly identical.
- **Ignoring censoring:** discarding units that did not fail biases lifetime models toward short lives.
- **Unobservable early-life labels:** use capped RUL targets and begin prediction at a credible FPT.
- **Overconfident intervals:** plug-in parameter estimates omit parameter and model-form uncertainty. Check coverage on held-out units.
- **Threshold misuse:** alarm limits from healthy statistics are not EOL thresholds.
- **Operating-condition confounding:** a HI that follows load or speed will produce spurious RUL changes. Normalize or condition on regime.
- **Extrapolating non-monotone HIs:** features such as kurtosis often rise and then fall. Use fused or smoothed HIs, or models that allow noise.
- **Optimizing the wrong metric:** minimizing RMSE is not the same as minimizing cost. Late predictions are typically more expensive than early ones.
- **Stale models:** maintenance actions, retrofits, and new operating regimes change degradation behavior. Monitor and retrain.
- **Opaque alerts:** keep physically interpretable indicators available so maintenance engineers can verify a prediction.

Statements about typical behavior, parameter magnitudes, and recommended settings are general patterns. Actual behavior varies with machine design, sensor placement, operating regime, and data quality, and all models should be validated on the target asset class.

**Conclusion**

Remaining Useful Life estimation converts condition data and degradation knowledge into a probabilistic forecast of when an asset will stop fulfilling its function. Reliable estimates depend on a clear EOL definition, an informative health indicator, a model family matched to data availability and physics, honest uncertainty quantification, and evaluation that covers accuracy, timeliness, and calibration. Their value is realized when the forecast is tied to a cost-aware decision rule and deployed across the edge, fog, and enterprise layers of a CPS, with maintenance outcomes fed back to improve the models.

**Related Topics**

- Health indicator construction, feature selection, and fusion
- Change-point detection and First Predicting Time estimation
- Survival analysis: Cox models, AFT models, and joint longitudinal-survival models
- Bayesian hierarchical models and fleet-level learning
- Particle filtering, parameter estimation, and sequential Monte Carlo methods
- Physics-informed neural networks and digital-twin model updating
- Transfer learning and domain adaptation for prognostics
- Conformal prediction and uncertainty calibration for time series
- Maintenance optimization: condition-based and predictive policies, cost models, spare-parts planning
- Battery state-of-health estimation and second-life assessment
- Standards: ISO 13374, ISO 13381-1, ISO 17359, IEEE 1856
- OPC UA information models and Asset Administration Shell for health data exchange
- Federated learning for privacy-preserving fleet prognostics
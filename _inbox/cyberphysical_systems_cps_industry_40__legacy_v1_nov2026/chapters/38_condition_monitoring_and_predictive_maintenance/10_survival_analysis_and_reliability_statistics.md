## Survival Analysis and Reliability Statistics


### Introduction and Scope

In a Cyber-Physical System (CPS), physical assets such as motors, bearings, pumps, robots, batteries, and power modules fail at random times. Survival analysis and reliability statistics provide the mathematical framework for describing, estimating, and forecasting those times. They answer questions that sensor-based condition monitoring alone cannot: how likely is an asset to survive another 500 hours, how many spare units should be stocked, how do load and temperature shift life, and what is the right preventive replacement interval.

Two refreshers on concepts used throughout:

- **Remaining Useful Life (RUL):** the time from the present until an asset reaches End of Life (EOL), written $\text{RUL}(t)=T-t$ for a random failure time $T$ conditioned on survival to $t$.
- **Health Indicator (HI):** a scalar or low-dimensional quantity derived from sensor data that tracks progression from healthy operation toward failure. In survival models, HI-derived features enter as covariates.

The field has two overlapping traditions. Reliability engineering focuses on lifetime distributions, life testing, system reliability, and repairable-system models. Survival analysis (from biostatistics) focuses on censored time-to-event data, nonparametric estimation, and regression with covariates. Both rely on the same core objects and the same likelihood machinery.

**Key Points**

- Lifetime data are almost always **censored**: many units are still running, were removed for preventive replacement, or were lost to follow-up. Ignoring censoring biases lifetime estimates toward short lives.
- Four equivalent functions characterize a lifetime distribution: density $f(t)$, reliability (survival) $S(t)$, hazard $h(t)$, and cumulative hazard $H(t)$.
- Parametric models (Weibull, lognormal, exponential) extrapolate and need little data. Nonparametric estimators (Kaplan–Meier, Nelson–Aalen) make no shape assumption. Semiparametric regression (Cox) adds covariates without specifying the baseline hazard.
- Population-level survival models give a fleet baseline and fallback RUL. Covariates, time-varying sensor features, and joint models make the prediction individual.
- Repairable systems need counting-process models (NHPP, renewal), not lifetime distributions of a single failure.

### Position in the CPS and Industry 4.0 Architecture

Survival and reliability models sit at the statistical end of the prognostics spectrum. They consume failure and censoring records from maintenance systems (CMMS), operating profiles from the control system, and optionally features computed at the edge.

```mermaid
flowchart LR
    A["CMMS: failures, repairs, removals"] --> D["Data preparation: durations, event flags, censoring"]
    B["Sensors and edge HI/features"] --> D
    C["Operating profile: load, temperature, duty cycle"] --> D
    D --> E["Model fitting: KM, Weibull, Cox, AFT, joint models"]
    E --> F["Reliability and conditional RUL distribution"]
    F --> G["Decisions: replacement age, spares, warranty, risk"]
    G --> H["Outcome logging: new failures and censoring"]
    H --> D
    F --> I["Digital twin and dashboards"]
```

| Layer | Survival and reliability role |
| --- | --- |
| Edge | Compute covariates and HI features, evaluate simple hazard models cheaply |
| Fog / plant server | Per-asset conditional RUL and risk scores |
| Cloud | Fleet-level model fitting, accelerated-life analysis, population priors |
| Enterprise (MES, ERP, CMMS) | Spare-parts planning, replacement scheduling, warranty and risk reporting |

### Core Functions and Relationships

Let $T\ge0$ be the failure time with CDF $F(t)=P(T\le t)$ and density $f(t)$.

$$S(t)=P(T>t)=1-F(t),\qquad h(t)=\lim_{\Delta t\to0}\frac{P(t\le T<t+\Delta t\mid T\ge t)}{\Delta t}=\frac{f(t)}{S(t)}$$



$$H(t)=\int_0^t h(s)\,ds,\qquad S(t)=e^{-H(t)},\qquad f(t)=h(t)\,e^{-H(t)}$$

| Function | Symbol | Interpretation |
| --- | --- | --- |
| Probability density | $f(t)$ | Failure intensity per unit time, unconditional |
| Reliability / survival | $S(t)$ | Probability of surviving beyond $t$ |
| Hazard rate | $h(t)$ | Instantaneous failure rate given survival to $t$ |
| Cumulative hazard | $H(t)$ | Integrated hazard, $-\ln S(t)$ |
| Mean Time To Failure | MTTF | $\int_0^\infty S(t)\,dt$ |
| Mean Residual Life | MRL$(t)$ | $\dfrac{1}{S(t)}\int_t^\infty S(s)\,ds$ |
| $B_p$ life ($L_p$) | $t_p$ | Time by which a fraction $p$ has failed, $S(t_p)=1-p$ |

**Conditional reliability** (the survival-analysis form of RUL) for an asset that has survived to age $t$:

$$P(\text{RUL}>u\mid T>t)=\frac{S(t+u)}{S(t)}=\exp\left(-\int_t^{t+u}h(s)\,ds\right)$$

The **bathtub curve** describes a hazard that decreases early (infant mortality), is roughly constant (useful life, random failures), and increases late (wear-out). Real assets seldom show all three phases for a single failure mode, and a population mixing several modes can produce composite shapes. Treat the bathtub as a conceptual aid, not an empirical law [Inference].

### Censoring and Truncation

| Mechanism | Description | Typical source |
| --- | --- | --- |
| Right censoring | Failure not observed by end of follow-up | Units still operating, removed preventively |
| Type I censoring | Test stops at a fixed time | Time-limited life tests |
| Type II censoring | Test stops after $r$ failures | Failure-count-limited tests |
| Random (independent) censoring | Removal times vary independently of failure | Fleet data with staggered installation |
| Left censoring | Failure occurred before observation began | Found-failed on first inspection |
| Interval censoring | Failure known only to lie within $(L,R]$ | Periodic inspections |
| Left truncation (delayed entry) | Unit enters the dataset only after surviving to age $a_i$ | Fleet data with installed base of different ages |

**Informative censoring.** Standard methods assume censoring is independent of the failure process given the covariates. In maintenance data this often fails: units are frequently removed *because* their condition looks bad, so censoring carries information about imminent failure. Naive analysis then overstates reliability. Competing-risks or joint modeling, or explicit modeling of the maintenance policy, is required in such cases.

**Left truncation** is easy to miss. If a plant installed units years ago and only started logging recently, the dataset contains only survivors up to the logging start. The risk set for a unit must begin at its age at entry, otherwise survival is overestimated.

### Likelihood for Censored and Truncated Data

For observation $i$ with time $t_i$ and event indicator $\delta_i\in\{0,1\}$ (1 = failure):

$$\mathcal{L}(\boldsymbol{\theta})=\prod_{i:\delta_i=1}f(t_i;\boldsymbol{\theta})\ \prod_{i:\delta_i=0}S(t_i;\boldsymbol{\theta}),\qquad \ell(\boldsymbol{\theta})=\sum_i\left[\delta_i\ln h(t_i;\boldsymbol{\theta})-H(t_i;\boldsymbol{\theta})\right]$$

For interval-censored units, the contribution is $S(L_i)-S(R_i)$. With left truncation at entry age $a_i$, each contribution is divided by $S(a_i)$, equivalent to subtracting $H(a_i)$ in the log-likelihood.

### Nonparametric Estimation

#### Kaplan–Meier Estimator

At distinct failure times $t_{(1)}<\dots<t_{(k)}$, with $d_j$ failures and $n_j$ units at risk just before $t_{(j)}$:

$$\hat{S}(t)=\prod_{t_{(j)}\le t}\left(1-\frac{d_j}{n_j}\right)$$

Greenwood's variance formula gives the standard error:

$$\widehat{\text{Var}}\left[\hat{S}(t)\right]=\hat{S}(t)^2\sum_{t_{(j)}\le t}\frac{d_j}{n_j(n_j-d_j)}$$

Pointwise confidence intervals are better constructed on the log-log scale to stay within $[0,1]$. The Kaplan–Meier curve is a step function, and it is undefined beyond the largest observed time if that observation is censored. The median survival time is the first time the curve drops to 0.5 or below.

#### Nelson–Aalen Estimator

$$\hat{H}(t)=\sum_{t_{(j)}\le t}\frac{d_j}{n_j}$$

It estimates the cumulative hazard directly and is convenient for diagnosing hazard shape and for hazard-based plots.

#### Comparing Groups: Log-Rank Test

The log-rank test compares survival curves of two or more groups (for example two bearing suppliers). It weights all failure times equally and is most powerful under proportional hazards. Weighted variants (Gehan–Breslow, Fleming–Harrington) emphasize early or late differences. A significant result indicates a difference in survival experience, and the test does not quantify the effect size, which is the job of a regression model.

### Parametric Lifetime Distributions

| Distribution | $S(t)$ | Hazard shape | Typical use |
| --- | --- | --- | --- |
| Exponential($\lambda$) | $e^{-\lambda t}$ | Constant | Random failures, electronics useful life |
| Weibull($\eta,\beta$) | $\exp\left(-(t/\eta)^\beta\right)$ | Monotone decreasing, constant, or increasing | Mechanical wear-out, general-purpose |
| Lognormal($\mu,\sigma$) | $1-\Phi\left(\frac{\ln t-\mu}{\sigma}\right)$ | Rises then falls | Fatigue, crack growth, repair times |
| Gamma | Upper incomplete gamma | Monotone | Cumulative-damage interpretations |
| Log-logistic | $\left(1+(t/\alpha)^\beta\right)^{-1}$ | Non-monotone (for $\beta>1$) | Heavy-tailed lifetimes |
| Gompertz | $\exp\left(-\frac{b}{c}(e^{ct}-1)\right)$ | Exponentially increasing | Aging populations |
| Inverse Gaussian | Closed form via $\Phi$ | Non-monotone | First-passage times of drifted Brownian motion |
| Three-parameter Weibull | $\exp\left(-\left(\frac{t-\gamma}{\eta}\right)^\beta\right)$, $t>\gamma$ | Shifted | Failure-free period $\gamma$ |

#### The Weibull Distribution in Detail

$$f(t)=\frac{\beta}{\eta}\left(\frac{t}{\eta}\right)^{\beta-1}e^{-(t/\eta)^\beta},\qquad h(t)=\frac{\beta}{\eta}\left(\frac{t}{\eta}\right)^{\beta-1},\qquad t_p=\eta\left[-\ln(1-p)\right]^{1/\beta}$$



$$\text{MTTF}=\eta\,\Gamma\left(1+\frac{1}{\beta}\right),\qquad \eta=\text{characteristic life}\ (S(\eta)=e^{-1}\approx0.368)$$

The shape $\beta$ indicates the regime: $\beta<1$ decreasing hazard, $\beta=1$ constant hazard (exponential), $\beta>1$ increasing hazard (wear-out). Values of $\beta$ near 1.0 to 1.5 are often associated with random and early-wear failures and larger values with strong wear-out, but these are patterns and not rules, and the interpretation should be confirmed with the failure physics [Inference].

**Conditional RUL quantile and mean residual life** for an asset that has survived to age $t$, with $x=(t/\eta)^\beta$:

$$u_p=\eta\left[x-\ln(1-p)\right]^{1/\beta}-t,\qquad \text{MRL}(t)=\eta\,e^{x}\,\Gamma\left(1+\tfrac{1}{\beta},x\right)-t$$

where $\Gamma(a,x)$ is the non-regularized upper incomplete gamma function.

#### Weibull Probability Plot

Taking logarithms twice linearizes the CDF:

$$\ln\left(-\ln(1-F(t))\right)=\beta\ln t-\beta\ln\eta$$

Plotting $\ln t$ against $\ln(-\ln(1-\hat{F}))$ gives a straight line if the Weibull model fits, with slope $\beta$. Median ranks (for example Benard's approximation $\hat{F}_i\approx\frac{i-0.3}{n+0.4}$) provide plotting positions for complete samples. Systematic curvature suggests a three-parameter Weibull, a mixture of failure modes, or a different distribution. Probability-plot regression is convenient but, for censored data, maximum likelihood is generally preferred for its efficiency and well-defined uncertainty [Inference].

### Parameter Estimation and Inference

**Maximum likelihood estimation (MLE).** Maximize $\ell(\boldsymbol{\theta})$ numerically. Confidence intervals come from the observed Fisher information (Wald intervals), from profile likelihood (generally more reliable in small samples), or from bootstrap. Weibull MLE with few failures can be heavily biased, and intervals computed under small failure counts are often too narrow, so the number of observed failures (not the number of units) governs the precision.

**Bayesian estimation.** A prior on $(\eta,\beta)$ from handbook data, earlier generations of the product, or physics knowledge is combined with the likelihood. This is valuable when failures are rare. Posterior samples (MCMC or variational approximations) propagate parameter uncertainty into the RUL distribution, avoiding the overconfidence of plug-in estimates.

**Model selection.** Compare candidate distributions using AIC/BIC on the censored likelihood, probability plots, and goodness-of-fit checks against Kaplan–Meier. Lifetime distributions that fit the center of the data equally well can differ markedly in their lower tail, which is the region that matters for safety and warranty. Extrapolating to small failure fractions (for example $B_1$ life) from distributions fitted on mid-range data carries large model risk.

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
    t, event = np.asarray(t, float), np.asarray(event, int)
    res = minimize(weibull_nll, x0=np.log([t.mean(), 1.5]),
                   args=(t, event), method="Nelder-Mead")
    return tuple(np.exp(res.x))                                       # (eta, beta)

def bootstrap_weibull(t, event, n_boot=300, seed=0):
    rng = np.random.default_rng(seed)
    n, out = len(t), []
    for _ in range(n_boot):
        idx = rng.integers(0, n, n)
        if event[idx].sum() < 3:                                       # too few failures to fit
            continue
        out.append(fit_weibull(t[idx], event[idx]))
    return np.array(out)

def mean_residual_life(age, eta, beta):
    x = (age / eta) ** beta
    a = 1.0 + 1.0 / beta
    return eta * np.exp(x) * gamma_fn(a) * gammaincc(a, x) - age      # Gamma(a,x)=gamma(a)*gammaincc(a,x)

def conditional_rul_quantile(age, p, eta, beta):
    x = (age / eta) ** beta
    return eta * (x - np.log1p(-p)) ** (1.0 / beta) - age

rng = np.random.default_rng(3)
life = 1000.0 * rng.weibull(2.5, 60)              # true eta=1000 h, beta=2.5
cens = rng.uniform(600.0, 1400.0, 60)             # removal times (random right censoring)
t_obs = np.minimum(life, cens)
event = (life <= cens).astype(int)

eta, beta = fit_weibull(t_obs, event)
boot = bootstrap_weibull(t_obs, event)
print(f"eta={eta:.0f} h, beta={beta:.2f}, failures={event.sum()}")
print("Bootstrap 90% CI eta:", np.percentile(boot[:, 0], [5, 95]).round(0))
print("Bootstrap 90% CI beta:", np.percentile(boot[:, 1], [5, 95]).round(2))
print("MRL at 600 h:", round(mean_residual_life(600.0, eta, beta), 1))
print("RUL 5/50/95 % at 600 h:", [round(conditional_rul_quantile(600.0, p, eta, beta), 1)
                                   for p in (0.05, 0.5, 0.95)])
```

**Output**

With the true parameters ($\eta=1000$ h, $\beta=2.5$) the MRL at 600 h is approximately 438 h. The fitted values scatter around the true ones, and the exact printout depends on the random seed and the censoring draw. The bootstrap intervals show the parameter uncertainty that a single plug-in estimate hides, and the conditional RUL distribution is right-skewed, so its median lies below its mean.

### Regression Models with Covariates

#### Cox Proportional Hazards (PH) Model

$$h(t\mid\mathbf{z})=h_0(t)\exp\left(\boldsymbol{\beta}^{\top}\mathbf{z}\right)$$

The baseline hazard $h_0(t)$ is left unspecified. Coefficients are estimated by maximizing the **partial likelihood**, which depends only on the order of failures:

$$\mathcal{L}_p(\boldsymbol{\beta})=\prod_{i:\delta_i=1}\frac{\exp(\boldsymbol{\beta}^{\top}\mathbf{z}_i)}{\sum_{j\in R(t_i)}\exp(\boldsymbol{\beta}^{\top}\mathbf{z}_j)}$$

where $R(t_i)$ is the risk set at $t_i$. The hazard ratio for a one-unit increase in covariate $z_k$ is $e^{\beta_k}$. Ties are handled with the Breslow or Efron approximations (Efron is generally more accurate). A baseline hazard estimate (Breslow estimator) then enables absolute survival predictions:

$$\hat{S}(t\mid\mathbf{z})=\exp\left(-\hat{H}_0(t)\,e^{\boldsymbol{\beta}^{\top}\mathbf{z}}\right)$$

**Assumption checks.** Proportional hazards means the effect of a covariate is constant over time. Check with scaled Schoenfeld residuals (a trend against time signals violation) and log-minus-log survival plots. Remedies are stratification on the offending covariate, adding time interactions, or switching to an AFT model. Also check linearity of continuous covariates (martingale residuals) and influential observations (dfbeta residuals).

#### Extended Cox Model with Time-Varying Covariates

Condition-monitoring features change over time, so the covariate vector becomes $\mathbf{z}(t)$:

$$h(t\mid\mathbf{z}(t))=h_0(t)\exp\left(\boldsymbol{\beta}^{\top}\mathbf{z}(t)\right)$$

Data are arranged in a counting-process (start, stop] format, with one row per interval over which the covariates are constant. Two caveats are important. First, covariates must be *external* or at least *predictable*: internal covariates such as an HI that is itself affected by the unit's survival status (it is undefined after failure) violate the assumptions, and the resulting survival predictions are not valid probabilities of future survival. Second, covariate values for future times are unknown, so the extended Cox model gives the instantaneous hazard now, but not a proper RUL distribution unless future covariates are modeled. Joint models address this.

#### Accelerated Failure Time (AFT) Models

$$\ln T=\mathbf{x}^{\top}\boldsymbol{\gamma}+\sigma\,\epsilon$$

The covariates act multiplicatively on time, so $S(t\mid\mathbf{x})=S_0\left(t\,e^{-\mathbf{x}^{\top}\boldsymbol{\gamma}}\right)$. With Weibull errors the AFT and PH forms coincide (the Weibull is the only distribution that belongs to both families). With log-normal or log-logistic errors, AFT models give time-ratio interpretations that engineers often find more natural ("a 10 K increase shortens life by a factor of …"). Parametric AFT models extrapolate beyond the observed time range, while Cox models do not.

| Model | Effect of covariates | Baseline | Extrapolation | Interpretation |
| --- | --- | --- | --- | --- |
| Cox PH | Multiplies hazard | Nonparametric | No | Hazard ratios |
| Weibull PH/AFT | Multiplies hazard / scales time | Weibull | Yes | Hazard or time ratios |
| Log-normal / log-logistic AFT | Scales time | Parametric | Yes | Time ratios |
| Additive hazards (Aalen) | Adds to hazard | Nonparametric | No | Excess hazard rates |
| Proportional odds | Multiplies odds of failure | Nonparametric or parametric | Depends | Odds ratios |

#### Stratified and Frailty Models

**Stratified Cox** gives each stratum (for example plant or supplier) its own baseline hazard while sharing coefficients. **Frailty models** introduce an unobserved multiplicative random effect $v_i$ (commonly gamma-distributed):

$$h_i(t)=v_i\,h_0(t)\exp\left(\boldsymbol{\beta}^{\top}\mathbf{z}_i\right)$$

They capture unexplained unit-to-unit heterogeneity or clustering (several pumps in the same plant sharing environmental exposure). Ignoring heterogeneity makes the population hazard look flatter than individual hazards, because the more fragile units fail first and survivors are selected for robustness.

**Example**

```python
import numpy as np
import pandas as pd
from lifelines import KaplanMeierFitter, CoxPHFitter, WeibullAFTFitter
from lifelines.statistics import logrank_test

rng = np.random.default_rng(10)
n = 400
temp = rng.normal(70, 8, n)                        # operating temperature, degC
load = rng.uniform(0.4, 1.0, n)                    # normalized load
# True model: Weibull AFT, life shortens with temperature and load
scale = 1500.0 * np.exp(-0.03 * (temp - 70) - 1.2 * (load - 0.7))
life = scale * rng.weibull(2.2, n)
cens = rng.uniform(300, 1800, n)                   # independent random right censoring
df = pd.DataFrame({
    "T": np.minimum(life, cens),
    "E": (life <= cens).astype(int),
    "temp": temp, "load": load,
    "hot": (temp > 70).astype(int),
})

km = KaplanMeierFitter().fit(df["T"], df["E"], label="all")
print("KM median survival:", km.median_survival_time_)

a, b = df[df.hot == 1], df[df.hot == 0]
lr = logrank_test(a["T"], b["T"], a["E"], b["E"])
print("Log-rank p-value hot vs cool:", lr.p_value)

cph = CoxPHFitter().fit(df[["T", "E", "temp", "load"]], duration_col="T", event_col="E")
cph.print_summary(decimals=3)
cph.check_assumptions(df[["T", "E", "temp", "load"]], p_value_threshold=0.05)   # Schoenfeld-based test

aft = WeibullAFTFitter().fit(df[["T", "E", "temp", "load"]], duration_col="T", event_col="E")
aft.print_summary(decimals=3)

# Conditional RUL for a unit that survived 600 h under a given covariate profile
x = pd.DataFrame({"temp": [78.0], "load": [0.9]})
print("Conditional median remaining life at 600 h:",
      aft.predict_median(x, conditional_after=np.array([600.0])).values)
```

The library calls shown (`lifelines`) reflect its commonly documented API, and function signatures or output formats may vary between versions. The Cox and Weibull AFT coefficients should have opposite signs, since a factor that raises hazard shortens life.

### Time-to-Event with Sensors: Joint Models and Landmarking

Condition-monitoring signals are *internal* time-varying covariates measured with error. Two principled ways to use them for dynamic prediction:

**Joint longitudinal-survival models.** A longitudinal submodel describes the HI trajectory with subject-specific random effects, and a survival submodel links the hazard to the *true* (error-free) trajectory $m_i(t)$:

$$y_i(t)=m_i(t)+\varepsilon_i(t),\quad m_i(t)=\mathbf{x}_i(t)^{\top}\boldsymbol{\beta}+\mathbf{w}_i(t)^{\top}\mathbf{b}_i,\qquad h_i(t)=h_0(t)\exp\left(\boldsymbol{\gamma}^{\top}\mathbf{z}_i+\alpha\,m_i(t)\right)$$

with $\mathbf{b}_i\sim\mathcal{N}(0,D)$ and association parameter $\alpha$. The model gives individualized conditional survival $P(T_i>t+u\mid T_i>t,\,\mathcal{Y}_i(t))$, updated each time a new measurement arrives, and it handles measurement error and informative dropout (failure ends the HI series). Computation is heavier than for the two-stage alternatives, and the separation into submodels needs care to be correctly specified.

**Landmarking.** At each landmark time $s$, select units still at risk, summarize their history up to $s$ (last value, slope, features) into fixed covariates, and fit a Cox model for the horizon $(s,s+w]$. It is simpler than joint modeling and robust to longitudinal-model misspecification, at the cost of statistical efficiency and a separate model per landmark (often smoothed by stacking landmarks with a time-dependent coefficient).

**Machine-learning survival models.** Random survival forests, gradient-boosted survival models, and deep survival networks (for example DeepSurv with a neural Cox log-risk, discrete-time hazard networks, and Weibull-output heads) accept high-dimensional features. They require the same attention to censoring, unit-wise data splitting, and calibration as classical models.

### Reliability Engineering Extensions

#### Accelerated Life Testing (ALT)

ALT subjects units to elevated stress (temperature, voltage, vibration, load) to induce failures quickly, then extrapolates to use conditions through a life-stress relationship.

| Stress type | Life-stress model | Form |
| --- | --- | --- |
| Temperature | Arrhenius | $L=A\exp\left(\dfrac{E_a}{k_BT}\right)$ |
| Non-thermal mechanical or electrical stress | Inverse power law | $L=\dfrac{K}{V^{n}}$ |
| Temperature plus humidity | Peck | $L=A\,\text{RH}^{-n}\exp\left(\dfrac{E_a}{k_BT}\right)$ |
| Thermal cycling (solder, interconnects) | Coffin–Manson | $N_f=A(\Delta T)^{-n}$ |
| Temperature and non-thermal stress | Eyring / generalized Eyring | Combined form |

The **acceleration factor** between use stress and test stress for Arrhenius is

$$\text{AF}=\exp\left[\frac{E_a}{k_B}\left(\frac{1}{T_{use}}-\frac{1}{T_{test}}\right)\right]$$

with temperatures in kelvin and $E_a$ in eV ($k_B=8.617\times10^{-5}$ eV/K). A usual validity condition is that the failure mechanism does not change between test and use stress, which should be verified by failure analysis. Extrapolation far from the tested stress range is a major source of error, and rules of thumb such as "life halves per 10 K" are approximations [Inference].

#### System Reliability

For $n$ independent components with reliabilities $R_i(t)$:

| Structure | System reliability |
| --- | --- |
| Series | $R_s=\prod_{i=1}^{n}R_i$ |
| Parallel (active redundancy) | $R_s=1-\prod_{i=1}^{n}(1-R_i)$ |
| $k$-out-of-$n$ identical, independent | $R_s=\sum_{j=k}^{n}\binom{n}{j}R^{j}(1-R)^{n-j}$ |
| Standby with perfect switching, exponential | Sum of Erlang terms (rate $\lambda$ per unit) |

Independence is a strong assumption. Common-cause failures (shared power supply, shared environment, software bugs) reduce the benefit of redundancy, and the beta-factor model is one standard way to represent them. Complex architectures use reliability block diagrams, fault trees, and Markov or Petri-net models.

```mermaid
flowchart LR
    IN["Input"] --> A["Sensor A"]
    A --> B1["Controller 1"]
    A --> B2["Controller 2"]
    B1 --> C["Actuator"]
    B2 --> C
    C --> OUT["Output"]
```

In the structure above, the sensor and actuator are in series with a parallel pair of controllers, giving $R_s=R_A\left[1-(1-R_{B})^2\right]R_C$ for identical controllers.

#### Repairable Systems

A repairable system can fail many times, so the object of interest is the failure *count* process $N(t)$ with intensity $\lambda(t)$, not a single lifetime distribution.

| Model | Assumption on repair | Key quantity |
| --- | --- | --- |
| Renewal process | Repair restores "as good as new" | Renewal function $M(t)=\mathbb{E}[N(t)]$ |
| Homogeneous Poisson process (HPP) | Constant intensity | $\lambda$; MTBF $=1/\lambda$ |
| Non-homogeneous Poisson process (NHPP) | Repair restores "as bad as old", intensity varies | $\lambda(t)$, $\Lambda(t)=\int_0^t\lambda(s)ds$ |
| Generalized renewal / virtual age | Imperfect repair | Rejuvenation parameter $q\in[0,1]$ |

The **power-law NHPP** (Crow-AMSAA) has $\Lambda(t)=(t/\theta)^{\beta}$ and $\lambda(t)=\frac{\beta}{\theta}(t/\theta)^{\beta-1}$. Here $\beta>1$ means the failure rate is increasing (deterioration), $\beta<1$ means reliability growth, and $\beta=1$ reduces to the HPP. A key distinction: this $\beta$ describes the system failure *intensity* over time, and is not the same as the Weibull shape of a single component's lifetime. The **Mean Cumulative Function (MCF)** is the nonparametric estimator of $\Lambda(t)$ for fleets with differing observation windows, and a visibly concave or convex MCF is a quick graphical test for trend.

Two common errors: applying MTBF to a system with a trend (the number is then meaningless), and fitting a lifetime distribution to inter-failure times of a repairable system with trend (inter-failure times are not i.i.d. in that case).

#### Availability, MTBF, and Related Measures

$$A_{ss}=\frac{\text{MTBF}}{\text{MTBF}+\text{MTTR}},\qquad \text{(steady-state availability, exponential failures and repairs)}$$

where MTTR is the Mean Time To Repair. Inherent availability excludes logistics and administrative delays, and operational availability includes them. MTBF is a population statistic derived from a constant-failure-rate assumption, and a quoted MTBF of 100,000 hours does not mean an individual unit lasts that long, since for an exponential lifetime only about 63% of units fail before the MTBF.

#### Competing Risks

An asset can fail through different modes (bearing wear, insulation breakdown, seal leakage). When the cause matters, model **cause-specific hazards** $h_k(t)$, with overall hazard $h(t)=\sum_k h_k(t)$ and the cumulative incidence function (CIF):

$$\text{CIF}_k(t)=\int_0^t h_k(u)\,S(u)\,du$$

Treating other causes as ordinary censoring and applying Kaplan–Meier to one cause overestimates its incidence (since $1-\hat{S}$ ignores that units removed by other causes could not fail from this one). Use the Aalen–Johansen estimator for cumulative incidence, and Fine–Gray models when directly modeling the subdistribution hazard is the target.

### Maintenance Optimization from Lifetime Models

**Age-replacement policy.** Replace at age $\tau$ (preventively) or at failure (correctively). With preventive cost $c_p$ and failure cost $c_f>c_p$, the long-run cost rate per unit time is

$$C(\tau)=\frac{c_p\,S(\tau)+c_f\,F(\tau)}{\int_0^{\tau}S(t)\,dt}$$

A finite optimal $\tau^*$ exists if the hazard is increasing enough, and the Weibull case requires $\beta>1$. For $\beta\le1$ (constant or decreasing hazard), preventive age-based replacement does not pay, and corrective replacement (or condition-based action) is the economic choice.

**Condition-based hazard threshold.** With a conditional hazard or conditional failure probability from a covariate or joint model, intervene when the predicted risk over the lead time $\tau_{lead}$ crosses a threshold:

$$\text{act when}\quad P(\text{RUL}\le\tau_{lead}\mid\text{data})\ge p^{*},\qquad p^{*}\approx\frac{c_p}{c_f}\ \ \text{(one-period approximation)}$$

**Spare-parts sizing.** If failures of $N$ units within the lead time are approximately Poisson with mean $\Lambda=\sum_i H_i(\tau_{lead})$, the stock level $s$ meeting a service level $\alpha$ is the smallest $s$ with $P(\text{Poisson}(\Lambda)\le s)\ge\alpha$. Correlated failures (a shared stress event) make the Poisson assumption optimistic.

**Example**

```python
import numpy as np
from scipy.optimize import minimize_scalar
from scipy.integrate import quad
from scipy.stats import poisson

def age_replacement_cost_rate(tau, eta, beta, cp, cf):
    S = lambda t: np.exp(-(t / eta) ** beta)
    denom, _ = quad(S, 0.0, tau)
    return (cp * S(tau) + cf * (1.0 - S(tau))) / denom

def optimal_age(eta, beta, cp, cf, upper_mult=5.0):
    res = minimize_scalar(lambda tau: age_replacement_cost_rate(tau, eta, beta, cp, cf),
                          bounds=(1e-3 * eta, upper_mult * eta), method="bounded")
    return res.x, res.fun

def spares_needed(ages, eta, beta, lead, service_level=0.95):
    """Expected failures within lead time from conditional hazard, then Poisson quantile."""
    H = lambda t: (t / eta) ** beta
    lam = float(np.sum([H(a + lead) - H(a) for a in ages]))
    return int(poisson.ppf(service_level, lam)), lam

eta, beta, cp, cf = 1000.0, 2.5, 1.0, 10.0
tau_star, rate = optimal_age(eta, beta, cp, cf)
print(f"Optimal replacement age: {tau_star:.0f} h, cost rate: {rate:.5f} per h")
rate_rtf = cf / (eta * np.exp(__import__('math').lgamma(1 + 1 / beta)))     # run-to-failure: cf / MTTF
print(f"Run-to-failure cost rate: {rate_rtf:.5f} per h")

ages = np.random.default_rng(2).uniform(200, 900, 40)    # current ages of 40 installed units
print("Spares for 95% service over 100 h:", spares_needed(ages, eta, beta, 100.0))
```

**Output**

For $\eta=1000$ h, $\beta=2.5$, and a failure-to-preventive cost ratio of 10, the optimal age lies well below the characteristic life, and the cost rate under age replacement is lower than the run-to-failure cost rate $c_f/\text{MTTF}$. Exact values depend on the numerical optimizer and are illustrative only. If $\beta$ is reduced toward 1, the optimum moves to the upper search bound, reflecting that preventive replacement no longer pays.

### Reliability Testing and Demonstration

**Zero-failure (success-run) test.** To demonstrate reliability $R$ at confidence $C$ with $n$ units tested to the target life and no failures:

$$n\ge\frac{\ln(1-C)}{\ln R}$$

For example, $R=0.90$ and $C=0.90$ requires $n=22$ units. With a Weibull model and a known shape $\beta$, the sample size can be reduced by testing longer than the target life (test-time extension): $n\ge\frac{\ln(1-C)}{\ln R}\,\cdot\,\left(\frac{t_{target}}{t_{test}}\right)^{\beta}$. This reduction depends on the assumed $\beta$ and is only as reliable as that assumption.

**Exponential demonstration (chi-square bound).** For a constant failure rate with total accumulated test time $T_{tot}$ and $r$ failures, the one-sided lower confidence bound on MTBF at confidence $C$ is

$$\text{MTBF}_L=\frac{2\,T_{tot}}{\chi^2_{C,\ 2r+2}}\quad\text{(time-terminated test)}$$

Number of failures matters more than number of units: dozens of units with zero failures give a bound, but not an estimate.

### Evaluation of Survival Models

Standard regression metrics (RMSE) do not apply directly because of censoring.

| Metric | Purpose | Notes |
| --- | --- | --- |
| Concordance index (C-index) | Discrimination: is higher predicted risk associated with earlier failure? | Harrell's version depends on the censoring distribution. Uno's C and time-dependent AUC are less sensitive |
| Time-dependent ROC / AUC | Discrimination at horizon $t$ | Choose the horizon from the decision lead time |
| Brier score and Integrated Brier Score (IBS) | Combined calibration and discrimination | Requires inverse-probability-of-censoring weights |
| Calibration plot | Predicted vs. observed survival probability at horizon $t$ | Compare predicted risk deciles with Kaplan–Meier estimates per decile |
| Log-likelihood / AIC / BIC | Model comparison within a family | Same data required |
| Coverage of RUL intervals | Honesty of uncertainty | Evaluate over held-out units and landmark times |

Practical rules: split by unit (not by rows in counting-process format, which would leak the same unit into train and test), compute preprocessing statistics on training units only, and report discrimination *and* calibration. A model can rank units correctly (high C-index) while its absolute probabilities are badly miscalibrated, which matters when probabilities feed cost-based decisions.

**Example**

```python
import numpy as np

def harrell_c(time, event, risk):
    """O(n^2) Harrell concordance for right-censored data (higher risk = earlier failure)."""
    time, event, risk = map(np.asarray, (time, event, risk))
    conc = ties = comp = 0
    n = len(time)
    for i in range(n):
        if event[i] != 1:
            continue
        mask = time > time[i]                              # comparable pairs: i fails first
        comp += mask.sum()
        conc += (risk[i] > risk[mask]).sum()
        ties += (risk[i] == risk[mask]).sum()
    return (conc + 0.5 * ties) / comp if comp else np.nan

def km_curve(time, event):
    order = np.argsort(time)
    t, e = np.asarray(time)[order], np.asarray(event)[order]
    uniq = np.unique(t[e == 1])
    s, out = 1.0, []
    for u in uniq:
        n_risk = (t >= u).sum()
        d = ((t == u) & (e == 1)).sum()
        s *= 1.0 - d / n_risk
        out.append((u, s))
    return np.array(out)

def km_at(curve, t):
    k = curve[curve[:, 0] <= t]
    return 1.0 if len(k) == 0 else float(k[-1, 1])

def calibration_at(time, event, pred_surv_at_t, t, groups=5):
    """Mean predicted S(t) vs Kaplan-Meier S(t) in risk-ordered groups."""
    idx = np.argsort(pred_surv_at_t)
    rows = []
    for g in np.array_split(idx, groups):
        km = km_curve(np.asarray(time)[g], np.asarray(event)[g])
        rows.append((float(np.mean(np.asarray(pred_surv_at_t)[g])), km_at(km, t)))
    return rows        # list of (predicted, observed) pairs; close to the diagonal if calibrated
```

### Data Preparation and Quality for Lifetime Analysis

| Issue | Consequence | Practice |
| --- | --- | --- |
| Missing event dates, inconsistent work-order coding | Wrong durations and event flags | Standardize failure codes, reconcile CMMS with SCADA records, audit sample |
| Confusing calendar time with usage time | Poor model fit | Use the true wear driver: operating hours, cycles, distance, energy throughput |
| Mixed failure modes in one dataset | Bimodal or mixture behavior, curved Weibull plot | Separate by mode, or fit competing-risks or mixture models |
| Replacement without failure (preventive) | Informative censoring | Record the reason for removal, and model the maintenance policy where possible |
| Left truncation of installed base | Overestimated reliability | Use delayed-entry risk sets |
| Maintenance restoring partial condition | Violation of i.i.d. lifetimes | Use repairable-system or virtual-age models |
| Time-varying covariates measured at different rates | Misaligned records | Use counting-process format, last-observation-carried-forward with caution, or joint models |
| Small number of failures | Wide intervals, unstable shape estimate | Bayesian priors, pooled fleet data, physics-informed constraints |
| Heterogeneous fleet | Mixed baselines | Stratify, add frailty or random effects |

### End-to-End Workflow Example

**Example**

Scenario: a fleet of 300 conveyor-drive gearmotors across five plants. Failures and removals are in the CMMS, operating hours and load are in SCADA, and a gateway computes a vibration HI.

1. **Define the event and clock:** failure is an unplanned stop attributed to a gearbox or motor mode, and the clock is operating hours (not calendar days).
2. **Assemble data:** build one record per unit with duration, event flag, entry age (for left truncation), plant, supplier, mean load, ambient temperature, and removal reason.
3. **Explore nonparametrically:** Kaplan–Meier by supplier and plant, log-rank tests, Nelson–Aalen plots to inspect hazard shape, and an MCF plot if units are repaired and returned to service.
4. **Fit parametric baselines:** Weibull and log-normal on censored data, with probability plots and AIC. Select the model by fit in the lower tail relevant to the decision.
5. **Add covariates:** Cox PH and Weibull AFT with load, temperature, and supplier. Check Schoenfeld residuals and stratify if proportionality fails.
6. **Incorporate condition data:** fit a joint longitudinal-survival model or a landmark Cox model with the vibration HI, and compare against the covariate-only model by time-dependent AUC and calibration at the planning horizon.
7. **Check informative censoring:** compare removal reasons, and run a sensitivity analysis treating preventive removals as censored versus as near-failures.
8. **Decide:** compute the optimal age (or the risk threshold $p^*\approx c_p/c_f$), and size spares from the conditional hazard sums over the lead time.
9. **Deploy:** publish conditional RUL quantiles and risk scores to the CMMS and digital twin with model version and assumptions.
10. **Learn:** log new failures and removals, re-fit periodically, and monitor calibration for drift.

**Output**

A dashboard showing per-unit conditional survival over the next lead time, a ranked list of units by risk, a spare-parts recommendation with service level, and an advisory event such as "schedule gearbox replacement for unit GM-114 within the next planned stop" when predicted risk crosses the cost-based threshold.

Typical delivery payload:

```json
{
  "assetId": "gearmotor-114",
  "timestamp": "2026-10-24T08:15:00Z",
  "survival": {
    "model": "weibull-aft-with-covariates",
    "ageHours": 6120.0,
    "pFailWithin": {"horizonHours": 500.0, "probability": 0.083},
    "rul": {"p05": 410.0, "p50": 2350.0, "p95": 5100.0, "unit": "h"}
  },
  "assumptions": {"event": "unplanned stop (gearbox or motor)", "loadScenario": "nominal-duty"},
  "modelVersion": "surv-aft-3.2.0",
  "quality": "GOOD"
}
```

### Deployment in Industry 4.0 Systems

| Concern | Practice |
| --- | --- |
| Data sources | Integrate CMMS failure and removal records with SCADA/MES usage data, aligning asset identifiers and time bases |
| Interoperability | Publish risk and RUL quantiles through OPC UA variables, MQTT messages with a stable schema, or an Asset Administration Shell submodel |
| Model refresh | Refit as failures accumulate, since each failure adds disproportionate information. Monitor calibration drift |
| Maintenance resets | Detect repairs from CMMS, treat renewals as new lives and partial repairs through virtual-age models |
| Heterogeneous fleets | Hierarchical or frailty models to share strength across plants |
| Privacy and data sharing | Federated or pooled-summary approaches across sites or OEM and operator, where raw failure data cannot be shared |
| Governance | Version models, threshold choices, and assumptions. Keep audit trails of decisions made from risk scores |
| Security and integrity | Authenticated, encrypted transport, signed model artifacts, tamper-evident logging |
| Safety-critical use | Regulated sectors have domain-specific reliability and certification requirements, and these vary by regulator and industry |

### Common Pitfalls and Best Practices

- **Ignoring censoring:** discarding unfailed units, or treating censoring times as failure times, biases lifetimes downward.
- **Informative censoring:** removals triggered by poor condition make reliability look better than it is. Record removal reasons and test sensitivity.
- **Missed left truncation:** an installed base logged only recently contains survivors only. Use delayed-entry risk sets.
- **Mixing failure modes:** a single Weibull fitted to mixed modes yields a misleading shape. Separate modes or use competing-risks.
- **Confusing the Weibull shape with the NHPP trend parameter:** they describe different things (single-lifetime hazard versus repairable-system intensity).
- **MTBF misuse:** MTBF is not a guaranteed life, and it is meaningless under a trend.
- **Few failures, many units:** precision depends on the failure count. Report intervals and use informative priors.
- **Extrapolating beyond data:** lifetime and accelerated-life extrapolation, especially to the lower tail, is highly model-dependent.
- **Proportional hazards by default:** test the assumption, and use stratification, time-varying effects, or AFT models when it fails.
- **Treating internal sensor covariates as external:** extended Cox with an HI that dies with the unit does not give valid survival probabilities. Use joint models or landmarking.
- **Data leakage:** split by unit, not by row, in counting-process datasets.
- **Evaluating only discrimination:** check calibration too, since cost-based decisions use absolute probabilities.
- **Independence assumptions in systems:** common-cause failures reduce the benefit of redundancy.

Statements about typical shape-parameter ranges, parameter magnitudes, and recommended settings are general patterns. Actual behavior varies with asset design, failure mechanism, operating regime, and data quality, and every model should be validated on the target asset class.

**Conclusion**

Survival analysis and reliability statistics give condition monitoring and predictive maintenance their probabilistic foundation. Censored-data estimation (Kaplan–Meier, Nelson–Aalen, maximum likelihood), parametric lifetime models (Weibull, log-normal), regression with covariates (Cox, AFT, frailty), and dynamic models that exploit sensor histories (joint models, landmarking) together convert maintenance records and condition data into calibrated risk and conditional RUL distributions. System reliability, repairable-system, competing-risk, and accelerated-life methods extend the toolkit to realistic industrial structures, and cost-based replacement and spares rules turn the statistics into decisions. Reliable results depend on correct handling of censoring and truncation, appropriate separation of failure modes, calibrated uncertainty, and continuous feedback of outcomes in the Industry 4.0 data infrastructure.

**Related Topics**

- Health indicator construction, selection, and fusion
- Remaining Useful Life estimation and prognostic metrics
- Physics-based and data-driven prognostics
- Joint longitudinal-survival models and dynamic prediction
- Bayesian reliability and hierarchical models
- Accelerated life testing design and degradation-based reliability (accelerated degradation testing)
- Fault tree analysis, reliability block diagrams, and Markov reliability models
- FMEA/FMECA and reliability-centered maintenance (RCM)
- Maintenance optimization: condition-based, predictive, and opportunistic policies
- Spare-parts inventory and logistics optimization
- Conformal prediction and calibration of risk forecasts
- Deep survival models and machine-learning survival analysis
- Standards: IEC 61649 (Weibull analysis), IEC 60300 series (dependability management), MIL-HDBK-217 and FIDES (electronics reliability prediction), ISO 13381-1, ISO 14224 (reliability and maintenance data collection)
- OPC UA information models and Asset Administration Shell for reliability data exchange
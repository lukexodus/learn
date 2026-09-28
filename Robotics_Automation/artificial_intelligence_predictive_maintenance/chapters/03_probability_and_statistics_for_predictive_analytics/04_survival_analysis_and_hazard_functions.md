## Survival Analysis and Hazard Functions


### Overview

Survival analysis is the branch of statistics concerned with modeling time-to-event data, originally developed for medical and actuarial applications but directly applicable to predictive maintenance under the name "reliability engineering," where the event of interest is component or equipment failure. Its defining feature is principled handling of **censoring** — the common situation where some units in a dataset have not yet failed by the time data is analyzed, a near-universal condition in operational fleets where most machines remain in service.

### Core Concepts

**Key Points**

- **Survival time ($T$)**: the random variable representing time until the event of interest (failure) occurs.
- **Survival function**: $S(t) = P(T > t)$, the probability that a unit survives beyond time $t$.
- **Cumulative distribution function**: $F(t) = P(T \le t) = 1 - S(t)$, the probability of failure by time $t$.
- **Probability density function**: $f(t) = -\frac{dS(t)}{dt}$, the instantaneous unconditional failure rate.
- **Censoring**: occurs when the exact event time is not observed — most commonly **right-censoring**, where a unit is still operating (has not failed) when observation ends.

### The Hazard Function

The **hazard function** $h(t)$ represents the instantaneous risk of failure at time $t$, given survival up to that point:

$$h(t) = \lim_{\Delta t \to 0} \frac{P(t \le T < t+\Delta t \mid T \ge t)}{\Delta t} = \frac{f(t)}{S(t)}$$

The **cumulative hazard function**:

$$H(t) = \int_0^t h(u)\,du = -\ln S(t)$$

so that $S(t) = e^{-H(t)}$ — a relationship that lets survival, hazard, and cumulative hazard be derived from one another.

Below is an SVG diagram illustrating the relationship between the survival function and the bathtub-shaped hazard function:

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 460 240">
<text x="10" y="20" font-family="sans-serif" font-size="14" font-weight="bold">Survival vs. Hazard Function (svg_diagram)</text>
<line x1="40" y1="110" x2="430" y2="110" stroke="#333" stroke-width="1" />
<line x1="40" y1="110" x2="40" y2="40" stroke="#333" stroke-width="1" />
<path d="M 40 45 Q 200 55 430 105" fill="none" stroke="#4a90d9" stroke-width="2.5" />
<text x="330" y="60" font-family="sans-serif" font-size="10" fill="#4a90d9">S(t): survival probability</text>
<line x1="40" y1="220" x2="430" y2="220" stroke="#333" stroke-width="1" />
<line x1="40" y1="220" x2="40" y2="140" stroke="#333" stroke-width="1" />
<path d="M 40 165 Q 90 215 150 218 L 300 218 Q 370 215 430 155" fill="none" stroke="#c0392b" stroke-width="2.5" />
<text x="300" y="150" font-family="sans-serif" font-size="10" fill="#c0392b">h(t): hazard (bathtub shape)</text>
</svg>

### The Bathtub Curve

The hazard function for mechanical/electronic equipment classically exhibits three phases:

| Phase | Hazard Behavior | Cause |
| --- | --- | --- |
| Infant mortality | Decreasing hazard | Manufacturing defects, installation errors |
| Useful life | Roughly constant hazard | Random external stresses, memoryless failure mode |
| Wear-out | Increasing hazard | Cumulative fatigue, material degradation |

[Inference] Many predictive maintenance programs focus specifically on detecting the transition into the wear-out phase, since this is where sensor-based monitoring of gradually accumulating degradation (rather than random constant-rate failure) offers the most actionable early-warning signal, though the specific shape and timing of this transition is equipment- and failure-mode-specific and should be established from actual fleet failure data rather than assumed universally.

### Parametric Survival Models

**Exponential Model** (constant hazard, $h(t) = \lambda$):

$$S(t) = e^{-\lambda t}$$

Appropriate only for the constant-hazard "useful life" phase; the memoryless property means remaining life expectancy does not depend on age already accumulated — rarely realistic for wear-out-dominated mechanical failure modes.

**Weibull Model** (flexible hazard shape):

$$S(t) = e^{-(t/\lambda)^k}, \qquad h(t) = \frac{k}{\lambda}\left(\frac{t}{\lambda}\right)^{k-1}$$

The shape parameter $k$ determines hazard behavior: $k<1$ decreasing (infant mortality), $k=1$ constant (reduces to exponential), $k>1$ increasing (wear-out) — making Weibull the standard general-purpose parametric choice in reliability engineering.

```python
from lifelines import WeibullFitter

wf = WeibullFitter()
wf.fit(durations=time_to_failure, event_observed=failure_indicator)
print(wf.lambda_, wf.rho_)  # scale and shape parameters
wf.plot_survival_function()
```

[Fact] The `lifelines` Python library's `WeibullFitter` is documented to fit both the shape ($\rho$) and scale ($\lambda$) parameters of a Weibull distribution to time-to-event data via maximum likelihood, explicitly incorporating right-censored observations into the likelihood rather than discarding them.

### Non-Parametric Estimation: Kaplan-Meier

The **Kaplan-Meier estimator** provides a non-parametric estimate of the survival function directly from censored data, without assuming any particular distributional form:

$$\hat{S}(t) = \prod_{t_i \le t} \left(1 - \frac{d_i}{n_i}\right)$$

where $d_i$ is the number of failures at time $t_i$ and $n_i$ is the number of units still at risk (not yet failed or censored) just before $t_i$.

```python
from lifelines import KaplanMeierFitter

kmf = KaplanMeierFitter()
kmf.fit(durations=time_to_failure, event_observed=failure_indicator, label="Bearing Failures")
kmf.plot_survival_function()

median_survival_time = kmf.median_survival_time_
```

**Comparing Survival Curves Across Groups**

```python
# Compare survival curves for two different bearing manufacturers
from lifelines.statistics import logrank_test

results = logrank_test(
    durations_A, durations_B,
    event_observed_A=events_A, event_observed_B=events_B
)
print(results.p_value)
```

[Fact] The log-rank test is documented as a non-parametric hypothesis test comparing survival distributions between two or more groups, testing the null hypothesis that the groups have identical survival functions, without requiring a specific parametric assumption about the underlying distribution.

Below is a Mermaid diagram (fenced per specification) illustrating a survival analysis workflow for comparing component reliability:

```mermaid
flowchart TD
    A[Collect Time-to-Failure Data with Censoring Flags] --> B[Kaplan-Meier Estimation per Group]
    B --> C[Visualize Survival Curves]
    C --> D[Log-Rank Test: Compare Groups]
    D --> E{Significant Difference?}
    E -->|Yes| F[Investigate Group-Specific Failure Mode]
    E -->|No| G[Treat Groups as Statistically Equivalent]
    A --> H[Fit Parametric Model: Weibull/Exponential]
    H --> I[Extract Hazard Function Shape]
    I --> J[Identify Bathtub Curve Phase]
```

### The Cox Proportional Hazards Model

The **Cox model** relates covariates (e.g., operating temperature, load, maintenance history) to the hazard function without requiring a specific baseline hazard distribution:

$$h(t|\mathbf{x}) = h_0(t)\exp(\boldsymbol{\beta}^T\mathbf{x})$$

where $h_0(t)$ is an unspecified baseline hazard and $\boldsymbol{\beta}$ are coefficients estimated via partial likelihood. The **proportional hazards assumption** requires that the ratio of hazards between any two covariate profiles remains constant over time.

```python
from lifelines import CoxPHFitter

cph = CoxPHFitter()
cph.fit(df, duration_col="time_to_failure", event_col="failure_observed",
        formula="avg_temperature + avg_vibration + operating_load")

cph.print_summary()  # hazard ratios and significance for each covariate
cph.check_assumptions(df)  # tests the proportional hazards assumption
```

**Interpreting Hazard Ratios**: a coefficient exp($\beta$) $= 1.5$ for `avg_vibration` means a one-unit increase in average vibration is associated with a 50% increase in the instantaneous hazard of failure, holding other covariates constant.

[Fact] The Cox proportional hazards model is documented as a semi-parametric model because it leaves the baseline hazard $h_0(t)$ unspecified while still parametrically modeling the effect of covariates via $\exp(\boldsymbol{\beta}^T\mathbf{x})$, and the proportional hazards assumption should be explicitly checked (e.g., via Schoenfeld residuals) rather than assumed to hold.

### Time-Varying Covariates

Sensor readings change continuously over a machine's operating life, motivating extensions of the Cox model to incorporate time-varying covariates rather than only a fixed baseline measurement:

```python
from lifelines import CoxTimeVaryingFitter

ctv = CoxTimeVaryingFitter()
ctv.fit(long_format_df, id_col="machine_id", event_col="failure",
        start_col="start", stop_col="stop",
        formula="vibration_rms + temperature")
```

This requires restructuring data into "long format," where each machine contributes multiple rows representing intervals during which its covariates remained constant, directly reflecting how vibration and temperature readings evolve throughout a machine's monitored lifetime rather than being fixed at a single baseline value.

### Remaining Useful Life (RUL) Estimation via Survival Models

**Key Points**

Survival models provide RUL estimates through the **conditional survival function**, the probability of surviving an additional duration $\Delta t$ given survival to current age $t$:

$$P(T > t+\Delta t \mid T > t) = \frac{S(t+\Delta t)}{S(t)}$$

```python
# Estimate probability of surviving another 30 days given current age of 200 days
current_age = 200
horizon = 30
prob_survive_horizon = wf.survival_function_at_times([current_age + horizon]).values[0] / \
                        wf.survival_function_at_times([current_age]).values[0]
```

Expected remaining life can be computed by integrating the conditional survival function over future time, though [Unverified] this integral-based expectation is most reliable when the fitted parametric or semi-parametric model's assumptions (e.g., proportional hazards, or a specific Weibull shape) genuinely hold for the equipment and failure mode in question, and should be validated against held-out failure data rather than trusted purely on goodness-of-fit to historical data.

### Common Pitfalls

- **Ignoring censoring / treating censored observations as failures or dropping them**: discarding still-operating units or incorrectly treating them as having failed at the observation cutoff systematically biases survival estimates, typically underestimating true reliability.
- **Applying the exponential model's memoryless assumption to wear-out failure modes**: assuming constant hazard for mechanical components experiencing genuine fatigue/wear-out produces systematically incorrect RUL estimates that don't account for increasing risk with age.
- **Violating the proportional hazards assumption without checking**: applying a standard Cox model when hazard ratios between groups genuinely change over time (a violated proportional hazards assumption) can produce misleading covariate effect estimates; this should be tested rather than assumed.
- **Confusing hazard rate with probability of failure**: the hazard function is an instantaneous rate (which can technically exceed 1), not a probability, and conflating the two in communication with non-technical stakeholders can cause misinterpretation.
- **Small sample sizes with rare failure events**: reliability datasets in predictive maintenance often have few observed failures relative to many censored (still-operating) units, which can make parameter estimates for parametric models (especially Weibull shape parameter) unstable and highly sensitive to individual observations.

**Related Topics**

- Probability Theory Fundamentals
- Bayesian Inference Fundamentals
- Hypothesis Testing and Confidence Intervals
- Remaining Useful Life Estimation Techniques
- Reliability Engineering and Failure Mode Analysis
- Time-Series Modeling for Degradation Trajectories
## Stochastic Processes for Degradation Modeling

### Overview

Stochastic degradation modeling treats the deterioration of a physical asset as a random process evolving over time, rather than a deterministic curve. This is the mathematical backbone of most modern Predictive Maintenance (PdM) systems, because it lets an engineer answer probabilistic questions like "what is the probability this bearing survives another 500 hours?" instead of only deterministic ones like "when will this bearing fail?".

A degradation process is typically represented as $\{X(t), t \geq 0\}$, where $X(t)$ is a measurable health indicator (wear depth, crack length, capacity fade, vibration RMS, etc.) and failure is defined as the first time $X(t)$ crosses a critical threshold $D$.

### Key Points

- Degradation is modeled as a continuous-time stochastic process, not a fixed function of time.
- Failure time is a random variable derived from the process via a threshold-crossing (first-passage) definition.
- The three dominant model families are Gamma processes, Wiener (Brownian motion with drift) processes, and Inverse Gaussian processes.
- Model choice depends on whether degradation is monotonic (e.g., wear, corrosion) or can reverse (e.g., vibration signatures, some fatigue measures).
- These models feed directly into Remaining Useful Life (RUL) estimation, one of the central outputs of a PdM system.

### Why Stochastic Over Deterministic Models

**Key Points**

- Deterministic models (e.g., a fixed linear wear rate) cannot represent unit-to-unit variability or sensor noise.
- Stochastic models separate two sources of uncertainty: temporal uncertainty (randomness in how degradation accumulates over time) and population uncertainty (heterogeneity between different units of the same asset class).
- This separation allows for both individual RUL prediction and fleet-level reliability analysis using the same underlying model.

### The General Degradation Framework

A general degradation-threshold model defines failure time $T$ as the first-passage time:

$$T = \inf\{t \geq 0 : X(t) \geq D\}$$

where:

- $X(t)$: cumulative degradation at time $t$
- $D$: critical degradation threshold (soft failure threshold)
- $T$: random failure time (a derived quantity, not directly modeled)

The engineering task is to choose a process for $X(t)$ whose increments plausibly match the physical degradation mechanism observed in sensor data.

### Wiener Process (Brownian Motion with Drift)

**Key Points**

- Appropriate when degradation can locally increase or decrease (non-monotonic), such as noisy vibration or temperature-based indicators.
- Defined as:

$$X(t) = X(0) + \mu t + \sigma B(t)$$

where $\mu$ is the drift rate, $\sigma$ is the diffusion (volatility) coefficient, and $B(t)$ is standard Brownian motion.

- Increments $X(t+\Delta t) - X(t)$ are normally distributed: $\mathcal{N}(\mu \Delta t, \sigma^2 \Delta t)$.
- The first-passage time to threshold $D$ follows an **Inverse Gaussian distribution**, which has a closed-form density — this is a well-documented, standard analytical result, not an inference.

**Example**

For a lithium-ion battery's capacity fade indicator $X(t)$ with $\mu = 0.02$ %/day and $\sigma = 0.05$, the probability density of first-passage time to an 80% capacity threshold ($D=20$ cumulative fade units) is:

$$f_T(t) = \frac{D}{\sigma\sqrt{2\pi t^3}} \exp\left(-\frac{(D - \mu t)^2}{2\sigma^2 t}\right)$$

```python
import numpy as np

def simulate_wiener_degradation(mu, sigma, dt, n_steps, threshold, n_paths=1000):
    """Simulate degradation paths and estimate failure times via threshold crossing."""
    increments = np.random.normal(mu * dt, sigma * np.sqrt(dt), size=(n_paths, n_steps))
    paths = np.cumsum(increments, axis=1)

    failure_times = np.full(n_paths, np.nan)
    for i in range(n_paths):
        crossed = np.where(paths[i] >= threshold)[0]
        if crossed.size > 0:
            failure_times[i] = crossed[0] * dt
    return paths, failure_times

paths, failure_times = simulate_wiener_degradation(
    mu=0.02, sigma=0.05, dt=1.0, n_steps=2000, threshold=20.0
)
print(f"Median simulated RUL: {np.nanmedian(failure_times):.1f} time units")
```

### Gamma Process

**Key Points**

- The standard choice when degradation is strictly monotonic (wear, corrosion loss, crack growth, insulation degradation) — a Gamma process has almost-surely non-negative, non-decreasing increments, which the Wiener process cannot guarantee.
- Defined by independent increments over disjoint intervals $[t_1, t_2]$ that follow a Gamma distribution:

$$X(t_2) - X(t_1) \sim \text{Gamma}(\alpha(t_2) - \alpha(t_1), \beta)$$

where $\alpha(t)$ is a monotonic shape function (often $\alpha(t) = a t^b$) and $\beta$ is the scale (rate) parameter.

- Because the Gamma distribution has no simple closed-form first-passage-time density, RUL is typically computed as the complement of the CDF at the threshold: $P(T > t) = P(X(t) < D)$, which the Gamma CDF gives directly.

**Example**

```python
import numpy as np
from scipy.stats import gamma

def gamma_process_reliability(a, b, beta, D, t_grid):
    """
    Reliability function R(t) = P(X(t) < D) for a Gamma degradation process
    with shape function alpha(t) = a * t^b.
    """
    shape_t = a * t_grid**b
    reliability = gamma.cdf(D, a=shape_t, scale=1/beta)
    return reliability

t_grid = np.linspace(0.01, 500, 200)
R_t = gamma_process_reliability(a=0.5, b=1.0, beta=0.8, D=20.0, t_grid=t_grid)
# R_t[k] approximates P(unit survives beyond t_grid[k])
```

### Inverse Gaussian Process

**Key Points**

- Used as a direct model (not merely a derived first-passage distribution) when monotonic degradation with independent increments is observed but a closed-form RUL distribution is desired without simulation.
- Increments follow: $X(t_2) - X(t_1) \sim \text{IG}(\mu(\Delta\Lambda), \lambda(\Delta\Lambda)^2)$ where $\Lambda(t)$ is a mean-value function.
- Offers an analytical advantage over the Gamma process: the first-passage time distribution to a fixed threshold is itself in closed form.

### Comparison of the Three Core Processes

| Property | Wiener | Gamma | Inverse Gaussian |
| --- | --- | --- | --- |
| Monotonic increments | No | Yes | Yes |
| Closed-form FPT distribution | Yes (Inverse Gaussian) | No (numerical/simulation) | Yes |
| Typical use case | Vibration, noisy sensor drift | Wear, corrosion, crack growth | Wear with analytical RUL need |
| Increment distribution | Normal | Gamma | Inverse Gaussian |

### Incorporating Unit-to-Unit Heterogeneity

**Key Points**

- Fleets of nominally identical assets rarely degrade at the same rate due to manufacturing variability, usage patterns, or environmental exposure.
- A common approach is to treat one or more process parameters (commonly the drift $\mu$ in a Wiener process) as a random variable drawn from a population distribution, producing a **random-effects** or **mixed-effects** stochastic model.
- For a Wiener process: $\mu \sim \mathcal{N}(\mu_0, \sigma_\mu^2)$, where $(\mu_0, \sigma_\mu^2)$ are population-level hyperparameters estimated from historical run-to-failure data, and unit-specific $\mu$ is updated online (commonly via a Kalman filter or Bayesian updating) as new condition-monitoring data arrives.
- This produces a personalized RUL distribution per unit that narrows as more sensor data accumulates. [Inference: the degree of narrowing depends heavily on signal-to-noise ratio and sampling frequency, and can vary substantially across applications.]

### Covariate-Driven (Non-Stationary) Extensions

**Key Points**

- Real assets rarely degrade under constant conditions. Load, temperature, and duty cycle influence the degradation rate.
- Covariates are typically incorporated by making the drift/shape parameter a function of observed operating conditions, e.g., $\mu(t) = \mu_0 \cdot \exp(\gamma^T z(t))$ where $z(t)$ is a vector of time-varying covariates (temperature, load, RPM) and $\gamma$ are estimated coefficients — structurally analogous to a Cox proportional hazards formulation but applied to the degradation rate rather than the hazard rate directly.
- This allows the same stochastic process framework to answer "how much faster will this asset degrade under increased load?"

### Process Flow: From Sensor Data to RUL Distribution

```mermaid
flowchart TD
    A[Raw sensor stream] --> B[Feature extraction / health indicator construction]
    B --> C[Select degradation process family]
    C --> D{Monotonic degradation?}
    D -->|Yes| E[Gamma or Inverse Gaussian process]
    D -->|No| F[Wiener process with drift]
    E --> G[Estimate population parameters from historical run-to-failure data]
    F --> G
    G --> H[Online parameter update per unit via Bayesian/Kalman filtering]
    H --> I[Compute first-passage-time distribution to threshold D]
    I --> J[RUL distribution output]
```

### Estimation Workflow

- **Step 1 — Health Indicator Construction:** Derive a scalar or low-dimensional degradation indicator from raw multivariate sensor data (e.g., via PCA, autoencoder latent variable, or a physics-based wear metric).
- **Step 2 — Model Selection:** Choose the process family based on whether the indicator is monotonic and whether historical run-to-failure datasets are available for population-level fitting.
- **Step 3 — Parameter Estimation:** Fit process parameters via Maximum Likelihood Estimation (MLE) on historical degradation paths, or Bayesian estimation when incorporating prior engineering knowledge.
- **Step 4 — Threshold Definition:** Define $D$ from physical failure criteria, regulatory limits, or historical failure-point data.
- **Step 5 — Online Updating:** As new observations arrive for a specific unit, update unit-specific parameters using recursive Bayesian filtering.
- **Step 6 — RUL Distribution Output:** Report the full first-passage-time distribution (not just a point estimate) to support risk-based maintenance scheduling.

### Model Diagnostics and Validation

**Key Points**

- Residual analysis: increments should match the assumed distribution (e.g., QQ-plots of Wiener increments against Normal quantiles).
- Backtesting: hold out complete run-to-failure histories and evaluate whether the predicted RUL distribution brackets the true observed failure time with correct coverage (e.g., 90% prediction intervals should contain the true failure time roughly 90% of the time across held-out units).
- Calibration metrics such as the Prediction Interval Coverage Probability (PICP) and Prognostics Horizon are standard in the PdM literature for this purpose.

### Common Pitfalls

- Assuming a Wiener process for inherently monotonic degradation mechanisms (e.g., crack growth), which permits self-healing that is physically implausible for such mechanisms.
- Fitting population parameters from too few run-to-failure histories, producing poorly calibrated uncertainty bounds. [Inference: the minimum sample size needed for stable calibration is application-dependent and is not governed by a single universal rule of thumb.]
- Ignoring covariate effects when operating conditions vary significantly across the asset's life, leading to systematically biased RUL estimates.
- Defining the failure threshold $D$ arbitrarily rather than from validated physical or safety criteria.

**Next Steps**

- Wiener Process First-Passage Time Derivation and the Inverse Gaussian Distribution
- Gamma Process Parameter Estimation via Maximum Likelihood
- Bayesian Updating and Particle Filtering for Online RUL Estimation
- Markov and Hidden Markov Models for Discrete-State Degradation
- Proportional Hazards and Covariate Modeling in Reliability Analysis
- Extreme Value Theory for Rare Failure Event Modeling
- Copula-Based Multivariate Degradation Modeling for Multi-Sensor Systems
## Bayesian Inference Fundamentals


### Overview

Bayesian inference provides a framework for updating beliefs about unknown quantities as new evidence arrives, formalized through Bayes' theorem applied iteratively to combine prior knowledge with observed data. In predictive maintenance, Bayesian methods are particularly well-suited to problems involving rare failure events, sequential sensor updates over a machine's operating life, and principled uncertainty quantification in remaining-useful-life estimates — settings where the frequentist assumption of unlimited repeated sampling is often a poor fit for a single machine's unique degradation trajectory.

### Bayesian vs. Frequentist Perspectives

**Key Points**

| Aspect | Frequentist | Bayesian |
| --- | --- | --- |
| Parameters | Fixed, unknown constants | Random variables with probability distributions |
| Probability | Long-run frequency of repeated events | Degree of belief, updatable with evidence |
| Inference output | Point estimate + confidence interval | Full posterior distribution |
| Prior information | Not formally incorporated | Explicitly incorporated via a prior distribution |

[Inference] The Bayesian framework is often considered particularly natural for predictive maintenance because engineering judgment, manufacturer specifications, and historical fleet-wide failure data can be formally encoded as priors and combined with a specific machine's sensor evidence, rather than treating each machine's analysis in isolation as pure frequentist methods often do; however, the appropriate choice between frameworks depends on the specific problem, available prior information, and computational constraints rather than one being universally superior.

### Bayes' Theorem Recap

$$P(\theta|D) = \frac{P(D|\theta)P(\theta)}{P(D)} = \frac{P(D|\theta)P(\theta)}{\int P(D|\theta')P(\theta')\,d\theta'}$$

where:

- $P(\theta)$ is the **prior**: belief about parameter $\theta$ before observing data.
- $P(D|\theta)$ is the **likelihood**: probability of observing data $D$ given parameter value $\theta$.
- $P(\theta|D)$ is the **posterior**: updated belief about $\theta$ after observing data.
- $P(D)$ is the **evidence** (marginal likelihood): a normalizing constant ensuring the posterior integrates to 1.

Since $P(D)$ does not depend on $\theta$, this is often written proportionally:

$$P(\theta|D) \propto P(D|\theta)P(\theta)$$

### Conjugate Priors

A **conjugate prior** is one where the posterior distribution belongs to the same family as the prior, enabling closed-form updates without numerical integration.

**Beta-Binomial Model (Fault Rate Estimation)**

For estimating a binary fault probability $\theta$ (e.g., probability a component fails within its warranty period) with a Beta prior:

$$\theta \sim \text{Beta}(\alpha, \beta)$$

After observing $k$ failures in $n$ trials:

$$\theta | D \sim \text{Beta}(\alpha + k, \beta + n - k)$$

```python
from scipy import stats

# Prior belief: based on historical fleet data, expect ~2% failure rate
# Beta(2, 98) has mean 2/100 = 0.02
alpha_prior, beta_prior = 2, 98

# Observe new data: 5 failures out of 150 units
k, n = 5, 150
alpha_post = alpha_prior + k
beta_post = beta_prior + (n - k)

posterior = stats.beta(alpha_post, beta_post)
posterior_mean = posterior.mean()
credible_interval = posterior.interval(0.95)
```

**Gamma-Poisson Model (Failure Rate Estimation)**

For estimating a failure rate $\lambda$ (failures per unit time) with a Gamma prior:

$$\lambda \sim \text{Gamma}(\alpha, \beta)$$

After observing $k$ failures over time $T$:

$$\lambda | D \sim \text{Gamma}(\alpha + k, \beta + T)$$

```python
# Prior: expect roughly 1 failure per 1000 operating hours
alpha_prior, beta_prior = 1, 1000

# Observe: 3 failures over 2500 operating hours
k, T = 3, 2500
alpha_post = alpha_prior + k
beta_post = beta_prior + T

posterior_rate = stats.gamma(alpha_post, scale=1/beta_post)
```

Below is an SVG diagram illustrating how a prior distribution is updated to a posterior after observing data:

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 460 220">
<text x="10" y="20" font-family="sans-serif" font-size="14" font-weight="bold">Prior to Posterior Update (svg_diagram)</text>
<line x1="30" y1="180" x2="430" y2="180" stroke="#333" stroke-width="1" />
<path d="M 30 170 Q 100 100 170 170" fill="#4a90d9" fill-opacity="0.2" stroke="#4a90d9" stroke-width="2" />
<text x="60" y="195" font-family="sans-serif" font-size="10" fill="#4a90d9">Prior: broad belief</text>
<path d="M 250 175 Q 320 40 390 175" fill="#27ae60" fill-opacity="0.3" stroke="#27ae60" stroke-width="2" />
<text x="290" y="195" font-family="sans-serif" font-size="10" fill="#1e8449">Posterior: narrower, updated</text>
<path d="M 150 60 L 220 60" stroke="#333" stroke-width="1.5" marker-end="url(#arrow3)" />
<text x="150" y="50" font-family="sans-serif" font-size="9">+ observed data (likelihood)</text>
</svg>

### Point Estimates from the Posterior

| Estimate | Definition | Property |
| --- | --- | --- |
| Posterior mean | $E[\theta|D]$ | Minimizes expected squared error |
| Posterior median | 50th percentile of posterior | Minimizes expected absolute error |
| MAP (Maximum a Posteriori) | $\arg\max_\theta P(\theta|D)$ | Mode of the posterior; reduces to MLE with a uniform (flat) prior |

**Credible Intervals vs. Confidence Intervals**

A 95% **credible interval** directly states: "given the observed data and prior, there is a 95% probability the parameter lies in this interval" — a more intuitive interpretation than the frequentist confidence interval, though this direct probability statement is conditional on the chosen prior being an appropriate representation of belief.

### Sequential Bayesian Updating

A defining strength of the Bayesian approach is natural sequential updating: today's posterior becomes tomorrow's prior as new sensor data arrives, without needing to reprocess the full historical dataset from scratch.

```python
# Sequential updating as new operational data arrives, e.g., weekly batches
current_alpha, current_beta = alpha_prior, beta_prior

for week_failures, week_trials in weekly_data:
    current_alpha += week_failures
    current_beta += (week_trials - week_failures)

# Posterior after all weeks is Beta(current_alpha, current_beta)
final_posterior = stats.beta(current_alpha, current_beta)
```

This structure directly supports online/streaming predictive maintenance systems, where a machine's estimated fault probability is continuously refined as new sensor readings and inspection outcomes accumulate, rather than requiring periodic full retraining on the entire historical dataset.

### Bayesian Linear Regression

Extends ordinary least squares by placing a prior over regression coefficients, yielding a posterior distribution over coefficients (and hence over predictions) rather than single point estimates:

$$p(\mathbf{w}|X,\mathbf{y}) \propto p(\mathbf{y}|X,\mathbf{w})p(\mathbf{w})$$

With a Gaussian prior $\mathbf{w} \sim \mathcal{N}(0, \tau^2 I)$ and Gaussian likelihood, the posterior is also Gaussian (conjugate), and the MAP estimate coincides exactly with **Ridge regression** — the regularization strength $\lambda$ in Ridge corresponds directly to the ratio of noise variance to prior variance. This connection illustrates how L2 regularization can be interpreted as implicitly encoding a Gaussian prior belief that coefficients are small.

### Gaussian Processes for Uncertainty-Aware RUL Estimation

A **Gaussian Process (GP)** is a Bayesian non-parametric model defining a distribution over functions, providing both a point prediction and a calibrated uncertainty estimate at each input — valuable for remaining-useful-life (RUL) prediction, where the confidence of a prediction (e.g., "50 days ± 5" vs. "50 days ± 30") can be as operationally important as the point estimate itself.

```python
from sklearn.gaussian_process import GaussianProcessRegressor
from sklearn.gaussian_process.kernels import RBF, WhiteKernel

kernel = RBF(length_scale=1.0) + WhiteKernel(noise_level=0.1)
gp = GaussianProcessRegressor(kernel=kernel)
gp.fit(X_train, y_train)  # X: cumulative degradation features, y: observed RUL

mean_prediction, std_prediction = gp.predict(X_test, return_std=True)
```

[Inference] Because GP-based uncertainty estimates naturally widen in regions with sparse training data (e.g., degradation patterns not well-represented in historical failure records), they are generally considered useful for flagging predictions that should be treated with lower confidence, though this benefit typically comes at higher computational cost than simpler point-estimate models, which can limit scalability to very large sensor datasets.

Below is a Mermaid diagram (fenced per specification) illustrating a Bayesian sequential monitoring pipeline:

```mermaid
flowchart TD
    A[Prior Belief: Fleet-wide historical failure rate] --> B[Observe New Sensor/Inspection Data]
    B --> C[Compute Likelihood of Data Given Candidate Fault States]
    C --> D[Apply Bayes Theorem: Update to Posterior]
    D --> E[Posterior Becomes New Prior]
    E --> B
    D --> F[Extract Point Estimate + Credible Interval]
    F --> G{Posterior Fault Probability Exceeds Threshold?}
    G -->|Yes| H[Trigger Maintenance Action]
    G -->|No| I[Continue Monitoring, Await Next Observation]
```

### Markov Chain Monte Carlo (MCMC) for Non-Conjugate Models

When no conjugate prior exists (common for complex hierarchical or non-linear models), the posterior lacks a closed form and must be approximated via sampling methods such as MCMC.

```python
import pymc as pm

with pm.Model() as model:
    # Prior on failure rate
    lam = pm.Gamma("lam", alpha=1, beta=1000)
    # Likelihood
    obs = pm.Poisson("obs", mu=lam * exposure_hours, observed=observed_failures)
    # Sample from the posterior
    trace = pm.sample(2000, tune=1000)

posterior_summary = pm.summary(trace)
```

[Fact] MCMC methods (such as the No-U-Turn Sampler used by default in PyMC) are documented to generate samples from the posterior distribution by constructing a Markov chain whose stationary distribution is the target posterior, making them applicable even when the posterior has no closed-form analytical solution.

### Hierarchical Bayesian Models for Fleet-Wide Data

Hierarchical (multi-level) models allow partial pooling of information across multiple machines, balancing individual machine-specific estimates against fleet-wide trends — particularly valuable when individual machines have limited failure history but belong to a larger fleet with more collective data.

```python
with pm.Model() as hierarchical_model:
    # Fleet-wide hyperpriors
    mu_fleet = pm.Normal("mu_fleet", mu=0, sigma=1)
    sigma_fleet = pm.HalfNormal("sigma_fleet", sigma=1)

    # Machine-specific parameters, drawn from the fleet-wide distribution
    machine_effect = pm.Normal("machine_effect", mu=mu_fleet, sigma=sigma_fleet, shape=n_machines)

    # Likelihood per machine using its own effect plus shared structure
    obs = pm.Normal("obs", mu=machine_effect[machine_idx], sigma=1, observed=vibration_data)
```

[Inference] Partial pooling in hierarchical models is generally expected to produce more stable estimates for machines with sparse individual data (by "borrowing strength" from the fleet-wide distribution) compared to treating each machine in complete isolation, though the degree of pooling appropriate depends on how genuinely similar the machines in the fleet are, which is itself often uncertain and worth validating.

### Common Pitfalls

- **Choosing an inappropriate or overly informative prior without justification**: a strong prior that conflicts with the data can dominate the posterior inappropriately, especially with small sample sizes; prior choices should be documented and, where feasible, sensitivity-tested.
- **Misinterpreting credible intervals as identical to confidence intervals**: while numerically similar in some simple cases with weak priors, the two have fundamentally different interpretations, and conflating them can lead to miscommunication with stakeholders.
- **Ignoring MCMC convergence diagnostics**: using MCMC samples without checking convergence diagnostics (e.g., R-hat statistics, trace plots) can silently yield posterior estimates from a chain that has not properly explored the posterior distribution.
- **Overpooling in hierarchical models**: excessive pooling can wash out genuine machine-to-machine differences that are operationally important (e.g., ignoring that one specific machine has a genuinely different failure mode from the fleet average).
- **Using conjugate-prior shortcuts inappropriately**: applying a Beta-Binomial or Gamma-Poisson model implicitly assumes underlying independence and stationarity assumptions (e.g., constant failure rate) that may not hold for equipment with time-varying degradation, requiring more flexible non-conjugate models instead.

**Related Topics**

- Probability Theory Fundamentals
- Hypothesis Testing and Confidence Intervals
- Reliability Engineering and Survival Analysis
- Gaussian Processes for Remaining Useful Life Estimation
- Anomaly Detection Using Probabilistic Models
- Uncertainty Quantification in Machine Learning Predictions
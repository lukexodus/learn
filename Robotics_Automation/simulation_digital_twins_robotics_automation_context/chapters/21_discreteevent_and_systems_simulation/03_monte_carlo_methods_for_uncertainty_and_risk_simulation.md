## Monte Carlo methods for uncertainty and risk simulation


### Overview

Monte Carlo (MC) simulation is a computational technique that estimates numerical results by repeated random sampling. Rather than solving a system analytically, a Monte Carlo method draws a large number of random samples from input probability distributions, propagates each sample through a model, and aggregates the resulting outputs into a distribution of possible outcomes. In production, logistics, and robotics contexts, Monte Carlo methods are used to quantify uncertainty in system performance — project completion time, throughput under variable demand, failure probability, cost overrun risk — when analytical solutions are intractable or the system involves complex, nonlinear interactions between many uncertain variables.

### Core Principle

Given a system output $Y = f(X_1, X_2, \ldots, X_n)$ where $X_1, \ldots, X_n$ are uncertain input variables with known (or assumed) probability distributions, Monte Carlo simulation estimates the distribution of $Y$ by:

1. Drawing $N$ independent samples of the input vector $(X_1, \ldots, X_n)$ from their respective distributions.
2. Evaluating $Y_i = f(X_1^{(i)}, \ldots, X_n^{(i)})$ for each sample $i = 1, \ldots, N$.
3. Treating the resulting set $\{Y_1, \ldots, Y_N\}$ as an empirical approximation of $Y$'s true distribution.

The estimated mean converges to the true expected value as $N \to \infty$ by the Law of Large Numbers:

$$\hat{\mu}_Y = \frac{1}{N}\sum_{i=1}^{N} Y_i \xrightarrow{N \to \infty} E[Y]$$

The standard error of this estimate shrinks proportionally to $1/\sqrt{N}$:

$$\text{SE}(\hat{\mu}_Y) = \frac{\sigma_Y}{\sqrt{N}}$$

This $1/\sqrt{N}$ convergence rate is a defining, and limiting, characteristic of naive Monte Carlo: quadrupling the number of samples only halves the estimation error, which motivates the variance-reduction techniques discussed below.

### Monte Carlo Simulation Workflow

```mermaid
flowchart TD
    A[Define system model<br/>Y = f(X1, ..., Xn)] --> B[Specify probability<br/>distributions for inputs]
    B --> C[Draw N random samples<br/>from input distributions]
    C --> D[Evaluate model f<br/>for each sample]
    D --> E[Collect N output values]
    E --> F[Compute summary statistics:<br/>mean, variance, percentiles]
    F --> G[Construct output distribution<br/>/ confidence intervals]
    G --> H{Sufficient precision?}
    H -- No --> C
    H -- Yes --> I[Report results:<br/>risk metrics, sensitivity]
```

### Random Variate Generation

Monte Carlo simulation depends on generating samples from specified probability distributions:

- **Inverse transform sampling**: For a distribution with cumulative distribution function (CDF) $F(x)$, draw $U \sim \text{Uniform}(0,1)$ and compute $X = F^{-1}(U)$. This works directly whenever $F^{-1}$ has a closed form (e.g., exponential, uniform, Weibull).
- **Acceptance-rejection sampling**: Used when $F^{-1}$ has no closed form; samples are drawn from a simpler proposal distribution and accepted or rejected based on a comparison with the target density.
- **Library-based sampling**: In practice, most implementations rely on well-tested library functions (`numpy.random`, `scipy.stats`) rather than implementing inverse-transform or rejection sampling from scratch.

### Common Input Distributions in Production/Logistics Risk Models

| Distribution | Typical Use |
| --- | --- |
| Triangular | Expert-elicited estimates with min/most-likely/max (common when historical data is scarce) |
| PERT (Beta-PERT) | Similar to triangular but with smoother, less extreme tail weighting |
| Normal | Symmetric variation around a mean (e.g., measurement or process noise) |
| Lognormal | Multiplicative processes, always-positive quantities (e.g., task duration, cost) |
| Exponential | Time between failures, interarrival times |
| Weibull | Equipment failure/reliability modeling with time-varying failure rates |
| Discrete/empirical | Sampling directly from historical observed data when a parametric fit is unreliable |

### Example: Monte Carlo Schedule/Cost Risk Simulation

```python
import numpy as np

rng = np.random.default_rng(seed=42)
N = 100_000

# Task durations (days) as triangular distributions: (min, mode, max)
task_a = rng.triangular(3, 5, 9, N)
task_b = rng.triangular(2, 4, 7, N)
task_c = rng.triangular(4, 6, 12, N)   # parallel path with task_b

# Critical path: A -> max(B, C) -> ... (simplified two-path convergence)
project_duration = task_a + np.maximum(task_b, task_c)

# Cost model: base cost with lognormal multiplicative overrun risk
base_cost = 250_000
cost_overrun_factor = rng.lognormal(mean=0.0, sigma=0.15, size=N)
total_cost = base_cost * cost_overrun_factor

mean_duration = project_duration.mean()
p50_duration = np.percentile(project_duration, 50)
p90_duration = np.percentile(project_duration, 90)
prob_cost_over_300k = (total_cost > 300_000).mean()

print(f"Mean duration: {mean_duration:.2f} days")
print(f"P50 duration: {p50_duration:.2f} days")
print(f"P90 duration: {p90_duration:.2f} days")
print(f"P(cost > $300k): {prob_cost_over_300k:.3f}")
```

**Key Points**:

- Using `np.maximum(task_b, task_c)` correctly models a schedule convergence point (the project cannot proceed until both parallel tasks finish), a nonlinearity that closed-form formulas handle poorly but Monte Carlo captures naturally.
- Reporting percentiles (P50, P90) rather than only the mean is standard practice in risk simulation, since decision-makers typically care about tail risk (e.g., "what duration are we 90% confident we won't exceed") rather than only the expected value.
- Fixing the random seed (`seed=42`) makes results reproducible across runs — essential for auditability and debugging, though production risk-reporting typically also reports results across multiple independent seeds to confirm stability of the percentile estimates.

### Variance Reduction Techniques

Because naive Monte Carlo converges at only $1/\sqrt{N}$, variance-reduction techniques are used to achieve the same precision with fewer samples:

- **Antithetic variates**: For each sample $U$, also evaluate the model at $1-U$ (its mirror), inducing negative correlation between paired outputs and reducing variance of the averaged estimate when the model response is monotonic in the input.
- **Control variates**: Use a correlated variable with a known expected value to reduce estimator variance by subtracting off the (scaled) deviation of the control variable from its known mean.
- **Stratified sampling**: Partition the input distribution into strata and sample proportionally from each, ensuring the full range of the distribution is represented rather than relying on random chance to cover it.
- **Latin Hypercube Sampling (LHS)**: A stratification technique applied across multiple input dimensions simultaneously, ensuring each input variable's range is evenly sampled across its marginal distribution while preserving multivariate randomness — widely used in engineering risk simulation because it typically achieves better coverage than simple random sampling at the same sample size.
- **Importance sampling**: Concentrates sampling effort in regions of the input space that contribute most to the quantity of interest (e.g., the tail region driving a rare failure event), then reweights results to correct for the biased sampling distribution — particularly valuable for estimating small failure probabilities that naive Monte Carlo would rarely sample.
- **Common random numbers (CRN)**: When comparing two or more system configurations via simulation, using the same underlying random number streams across configurations reduces the variance of the *difference* between their outputs, improving the precision of comparative conclusions.

### Correlated Inputs

Real-world risk variables are often correlated (e.g., a supplier delay increasing both schedule duration and cost simultaneously). Ignoring correlation and sampling inputs independently typically underestimates joint tail risk. Common approaches:

- **Cholesky decomposition**: For jointly normal (or normal-copula-transformed) inputs, a covariance matrix $\Sigma$ is decomposed as $\Sigma = LL^T$, and correlated samples are generated as $X = \mu + LZ$ where $Z$ is a vector of independent standard normal draws.
- **Copulas**: More general dependency structures (beyond linear correlation) can be modeled using copula functions, separating the marginal distributions of each variable from their joint dependency structure — useful when tail dependence (extreme values co-occurring) matters more than average correlation.

### Sensitivity Analysis from Monte Carlo Output

A key secondary output of Monte Carlo simulation is identifying which input variables drive the most output uncertainty:

- **Tornado diagrams**: Rank input variables by the magnitude of their correlation (or regression coefficient) with the output, visualized as a horizontal bar chart.
- **Rank correlation (Spearman's) analysis**: Measures monotonic (not necessarily linear) association between each input and the output across the simulated sample set, robust to nonlinear model relationships.
- **Sobol indices / variance-based sensitivity analysis**: Decomposes total output variance into contributions attributable to each input variable individually and to their interactions, providing a more rigorous (though more computationally expensive) sensitivity measure than simple correlation.

### Convergence Diagnostics

- **Running mean plot**: Plotting the cumulative sample mean against sample count visually confirms whether the estimate has stabilized.
- **Confidence interval width tracking**: Monitoring how the width of the estimated confidence interval shrinks as $N$ increases, stopping once the interval is narrow enough for the decision at hand.
- **Batch means method**: Dividing a single long run into batches and comparing batch-level statistics, useful for detecting whether the sample size is sufficient without requiring fully independent replications.

[Inference] The required number of samples for a given precision target depends heavily on the underlying output variance and the rarity of any tail event being estimated; for typical production/schedule risk quantities, tens of thousands of samples are often sufficient for stable percentile estimates, while rare-event probability estimation (e.g., failure probabilities below 1%) generally requires substantially more samples or dedicated variance-reduction/importance-sampling techniques to achieve comparable relative precision.

### Applications in Production, Logistics, and Robotics Risk Simulation

- **Project schedule risk (Monte Carlo schedule simulation)**: Propagating task-duration uncertainty through a project network to estimate overall completion-date distributions, commonly used alongside critical path method (CPM) scheduling.
- **Supply chain risk**: Modeling uncertain lead times, demand variability, and supplier disruption probabilities to estimate stockout risk or total supply chain cost distributions.
- **Reliability and failure-probability estimation**: Sampling component failure-time distributions (often Weibull-based) to estimate system-level reliability, mean time between failures, or maintenance cost distributions for robotic equipment fleets.
- **Capacity and throughput risk under demand uncertainty**: Combining Monte Carlo-sampled demand scenarios with discrete-event or queueing models to characterize the distribution of achievable throughput or required buffer capacity.
- **Cost estimation and contingency planning**: Estimating total project or operations cost distributions to set statistically justified contingency reserves (e.g., "the P80 cost estimate") rather than relying on single-point deterministic estimates.
- **Robot task-time uncertainty propagation**: Sampling variability in individual robotic operation durations (pick time, travel time, inspection time) to estimate overall cycle-time distributions for a multi-step automated process.

### Monte Carlo vs. Discrete-Event Simulation

| Aspect | Monte Carlo Simulation | Discrete-Event Simulation |
| --- | --- | --- |
| Time representation | Typically static/single-pass (no simulated clock) | Explicit simulated clock and event sequencing |
| Primary use | Propagating input uncertainty into output distributions | Modeling dynamic system behavior over time |
| Typical output | Distribution of a scalar or small set of outcome metrics | Time-series/state-trajectory behavior plus aggregate statistics |
| Combination | Often used to generate stochastic *inputs* to a DES model (e.g., random service times) | Can itself be viewed as a specialized, sequential form of Monte Carlo sampling over event outcomes |

In practice the two are frequently combined: a discrete-event simulation already performs Monte Carlo-style random sampling internally (for interarrival times, service times, failure events), and Monte Carlo analysis is layered on top of DES output across many replications to characterize the uncertainty of aggregate performance metrics such as throughput or utilization.

### Common Pitfalls

- **Treating point estimates as certain**: Presenting only a mean or single deterministic value discards the risk information that is the entire purpose of Monte Carlo analysis.
- **Ignoring input correlation**: Sampling correlated variables independently understates joint tail risk, often the risk of greatest practical concern (e.g., simultaneous cost and schedule overruns).
- **Insufficient sample size for tail estimates**: Rare-event probabilities require disproportionately more samples than mean estimates for comparable relative precision; naive Monte Carlo is an inefficient tool for very rare events without importance sampling.
- **Misspecified input distributions**: Choosing a distribution shape (e.g., normal for an inherently right-skewed, always-positive cost variable) that does not match the real underlying process distorts output risk estimates, especially in the tails.
- **Confusing simulation precision with model accuracy**: A very large sample size reduces sampling error but does not correct for a fundamentally wrong model structure or badly calibrated input distributions — "garbage in, garbage out" applies regardless of $N$.

### Related Topics

- Discrete-event simulation fundamentals
- Queueing theory for production and logistics systems
- Project schedule risk analysis and critical path method
- Variance reduction techniques (importance sampling, Latin Hypercube Sampling)
- Reliability engineering and Weibull failure modeling
- Sensitivity analysis and Sobol variance decomposition
- Bayesian uncertainty quantification methods
- Digital twin uncertainty propagation for robotic systems
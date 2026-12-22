## Monte Carlo Simulation


### Purpose and Forensic Context

**Monte Carlo simulation** is a computational technique that estimates the distribution of an uncertain quantity by repeatedly drawing random inputs from specified probability distributions, evaluating a deterministic model on each draw, and summarizing the resulting outputs. In place of a single point estimate, it yields a full distribution, including percentiles, tail probabilities, and confidence bounds.

In financial accounting and forensic work, Monte Carlo methods are used for:

1. **Damages and lost-profit quantification.** Propagate uncertainty in growth rates, margins, discount rates, and event duration into a distribution of loss estimates, rather than reporting a single number.
2. **Business and intangible asset valuation.** Model uncertain cash flows, terminal values, and discount rates (e.g., for contingent consideration, earn-outs, stock options, and impairment testing).
3. **Hypothesis testing without closed-form distributions.** Build empirical null distributions for test statistics (permutation tests, bootstrap, parametric simulation), for example to test whether the digit pattern of a ledger departs from what random chance would produce.
4. **Audit sampling design and evaluation.** Simulate the performance of monetary-unit sampling plans, estimate the probability of failing to detect a material misstatement, and calibrate sample sizes.
5. **Fraud-risk and loss modeling.** Estimate aggregate loss distributions from frequency and severity components (operational risk, insurance recoveries, litigation reserves).
6. **Stress testing and sensitivity analysis.** Quantify how conclusions change when assumptions change, supporting defensible expert opinions.

**Key Points**

- Monte Carlo output is only as credible as the input distributions and the dependence structure among inputs. The method does not remove assumption risk; it makes it explicit and testable.
- A simulation result expresses *uncertainty under stated assumptions*. It is not proof of any fact about what actually occurred.
- In litigation settings, every distributional assumption must be traceable to evidence, documented, and subjected to sensitivity analysis.

---

### Mathematical Foundations

#### Core Idea: Estimating an Expectation by Sampling

Suppose we want $\theta = E[g(X)]$, where $X$ is a random vector with density $f$ and $g$ is a function (a valuation model, a damages formula, a test statistic). The Monte Carlo estimator draws $X_1, \dots, X_N$ independently from $f$ and computes:

$$\hat{\theta}_N = \frac{1}{N}\sum_{i=1}^{N} g(X_i)$$

#### Law of Large Numbers and Central Limit Theorem

By the **strong law of large numbers**, $\hat{\theta}_N \to \theta$ almost surely as $N \to \infty$, provided $E|g(X)| < \infty$. If $\sigma^2 = \mathrm{Var}(g(X)) < \infty$, the **central limit theorem** gives:

$$\sqrt{N}\,(\hat{\theta}_N - \theta) \xrightarrow{d} \mathcal{N}(0,\sigma^2)$$

The **standard error** of the estimator is estimated by:

$$\mathrm{SE}(\hat{\theta}_N) = \frac{s}{\sqrt{N}}, \qquad s^2 = \frac{1}{N-1}\sum_{i=1}^{N}\left(g(X_i)-\hat{\theta}_N\right)^2$$

An approximate 95% confidence interval for $\theta$ is $\hat{\theta}_N \pm 1.96\,\mathrm{SE}$.

**Key Points**

- The error shrinks at rate $O(1/\sqrt{N})$, independent of the dimension of $X$. Halving the standard error requires quadrupling $N$.
- The standard error describes *simulation (numerical) error*, not model or input uncertainty. A large $N$ makes the estimate precise but does not make the model correct.

#### Estimating Probabilities and Quantiles

A probability $p = P(g(X) > c)$ is the expectation of an indicator:

$$\hat{p}_N = \frac{1}{N}\sum_{i=1}^{N}\mathbf{1}\{g(X_i) > c\}, \qquad \mathrm{SE}(\hat{p}_N)=\sqrt{\frac{\hat{p}_N(1-\hat{p}_N)}{N}}$$

For rare events (small $p$), the relative error $\sqrt{(1-p)/(Np)}$ becomes large, so far more draws or variance-reduction techniques are required. Empirical quantiles (e.g., the 5th and 95th percentiles) are obtained by sorting the simulated outputs; their precision is lower in the tails.

#### Required Number of Simulations

To estimate a mean to within a half-width $\varepsilon$ at 95% confidence:

$$N \ge \left(\frac{1.96\,s}{\varepsilon}\right)^2$$

where $s$ is estimated from a pilot run. For tail percentiles or small probabilities, use the binomial standard error above to size $N$.

---

### Random Number Generation and Sampling Methods

#### Pseudo-Random Number Generators (PRNGs)

Simulation relies on deterministic algorithms that produce sequences statistically similar to uniform random numbers on $[0,1)$. Common generators include the Mersenne Twister (MT19937), PCG, and Philox/Threefry (counter-based, suited to parallel work). Always **record the generator type and the seed** so that results can be reproduced.

#### Inverse Transform Sampling

If $U \sim \mathrm{Uniform}(0,1)$ and $F$ is a cumulative distribution function with inverse $F^{-1}$, then $X = F^{-1}(U)$ has distribution $F$. For example, an exponential variable with rate $\lambda$:

$$X = -\frac{1}{\lambda}\ln(1-U)$$

#### Acceptance-Rejection Sampling

To sample from a density $f$ that is hard to invert, find a proposal density $q$ and constant $M$ such that $f(x) \le M q(x)$. Draw $Y \sim q$ and $U \sim \mathrm{Uniform}(0,1)$; accept $Y$ if $U \le f(Y)/(M q(Y))$. The acceptance probability is $1/M$.

#### Box-Muller Transform

Two independent standard normal variables can be generated from two independent uniforms $U_1, U_2$:

$$Z_1 = \sqrt{-2\ln U_1}\cos(2\pi U_2), \qquad Z_2 = \sqrt{-2\ln U_1}\sin(2\pi U_2)$$

#### Markov Chain Monte Carlo (MCMC)

When the target distribution is known only up to a normalizing constant (common in Bayesian inference), MCMC constructs a Markov chain whose stationary distribution is the target. The **Metropolis-Hastings** acceptance probability for moving from $x$ to a proposed $x'$ is:

$$\alpha(x,x') = \min\left(1,\; \frac{\pi(x')\,q(x\mid x')}{\pi(x)\,q(x'\mid x)}\right)$$

MCMC samples are *dependent*, so effective sample size is smaller than the number of draws; convergence diagnostics (trace plots, Gelman-Rubin $\hat{R}$, autocorrelation) are required.

---

### Common Input Distributions in Accounting Applications

| Distribution | Typical Use | Notes |
| --- | --- | --- |
| Normal | Symmetric errors, small percentage changes | Allows negative values; unsuitable for strictly positive quantities |
| Lognormal | Prices, revenues, asset values, claim sizes | Positive and right-skewed; $\ln X \sim \mathcal{N}(\mu,\sigma^2)$ |
| Triangular | Expert estimates (min, most likely, max) | Simple; bounded; commonly used when data are scarce |
| PERT / Beta-PERT | Expert estimates with smoother shape | Bounded; less weight in the extremes than triangular |
| Uniform | Complete ignorance within bounds | Often overstates uncertainty |
| Beta | Rates and proportions (collection rates, margins) | Bounded on $[0,1]$ |
| Poisson / Negative Binomial | Counts of events (errors, claims, fraud incidents) | Negative binomial handles overdispersion |
| Exponential / Weibull | Time to event, duration | Weibull allows changing hazard |
| Gamma / Pareto / Generalized Pareto | Severity with heavy tails | Pareto tails require care; moments may not exist |
| Bernoulli / Binomial | Error occurrence in sampled items | Used in audit sampling simulation |
| Empirical (resampled) | Historical data | Avoids parametric assumptions; bounded by observed range |

The lognormal mean and variance are:

$$E[X]=e^{\mu+\sigma^2/2}, \qquad \mathrm{Var}(X)=\left(e^{\sigma^2}-1\right)e^{2\mu+\sigma^2}$$

When calibrating a lognormal to a target arithmetic mean $m$ and standard deviation $s$:

$$\sigma^2=\ln\left(1+\frac{s^2}{m^2}\right), \qquad \mu=\ln m-\frac{\sigma^2}{2}$$



---

### Modeling Dependence Between Inputs

Treating correlated inputs as independent usually *understates* the spread of the output (when positively correlated terms are summed) and misrepresents tail risk. Revenue growth and margin, or interest rates and discount rates, are rarely independent.

#### Correlated Normals via Cholesky Decomposition

Given a correlation matrix $\Sigma = LL^{\top}$ (with $L$ lower triangular) and independent standard normals $\mathbf{Z}$:

$$\mathbf{X} = \boldsymbol{\mu} + L\,\mathbf{Z}$$

yields $\mathbf{X}\sim\mathcal{N}(\boldsymbol{\mu},\Sigma)$.

#### Copulas

A **copula** $C$ separates marginal distributions from the dependence structure. By Sklar's theorem:

$$F(x_1,\dots,x_d)=C\big(F_1(x_1),\dots,F_d(x_d)\big)$$

Procedure for a Gaussian copula: (1) draw correlated normals using the Cholesky factor, (2) map them to uniforms with the standard normal CDF $\Phi$, (3) transform the uniforms through the inverse CDFs of the desired marginals. A **t-copula** adds tail dependence, so extreme outcomes cluster together more than under a Gaussian copula.

**Key Points**

- Rank correlation (Spearman) is more robust than Pearson correlation when marginals are non-normal.
- Correlation matrices must be positive semi-definite; hand-edited matrices often are not, and require repair (e.g., nearest-PSD adjustment).
- Where correlation evidence is weak, run the simulation under several plausible correlation settings and report the range.

---

### The Monte Carlo Workflow

```mermaid
flowchart TD
    A["Define question and output metric"] --> B["Build deterministic model g(X)"]
    B --> C["Identify uncertain inputs"]
    C --> D["Fit/select distributions from evidence"]
    D --> E["Specify correlations or copula"]
    E --> F["Set seed, N, and RNG"]
    F --> G["Draw N input vectors"]
    G --> H["Evaluate model for each draw"]
    H --> I["Summarize: mean, percentiles, probabilities"]
    I --> J{"Converged? SE acceptable?"}
    J -- "No" --> K["Increase N or apply variance reduction"]
    K --> G
    J -- "Yes" --> L["Sensitivity analysis and validation"]
    L --> M["Document assumptions and report"]
```

#### Step Detail

1. **Define the question and the output metric.** For example: "What is the distribution of lost profits attributable to the breach over 2024-2028?"
2. **Build and verify the deterministic model.** Test it with fixed, known inputs before introducing randomness; reconcile to the underlying financial data.
3. **Identify uncertain inputs and rank them by influence.** Do not randomize quantities that are known or contractually fixed.
4. **Assign distributions with evidential support.** Use historical data, benchmarks, contracts, and management or expert estimates; record the source of each.
5. **Specify dependence.** Use correlations or copulas for linked drivers.
6. **Choose $N$ and the seed.** Common practice is 10,000 to 1,000,000 draws depending on the precision needed.
7. **Run, summarize, and check convergence.** Plot the running mean and running percentiles against $N$.
8. **Test sensitivity and validate.** Compare with deterministic scenarios and, where possible, historical outcomes.
9. **Document and report.** Present the distribution and assumptions, not just one number.

---

### Variance Reduction Techniques

| Technique | Idea | Benefit |
| --- | --- | --- |
| Antithetic variates | Pair each draw $U$ with $1-U$ | Reduces variance when $g$ is monotone |
| Control variates | Subtract a correlated quantity with known expectation | Large reduction if correlation is high |
| Stratified sampling | Partition the input space and sample each stratum | Ensures coverage of the range |
| Latin Hypercube Sampling (LHS) | One draw per equal-probability interval for each variable | Efficient for smooth models, many inputs |
| Quasi-Monte Carlo (Sobol, Halton) | Low-discrepancy sequences | Faster convergence than $1/\sqrt{N}$ for smooth integrands (error bounds are dimension-dependent) |
| Importance sampling | Sample from a distribution emphasizing the region of interest, reweight | Efficient for rare events and tail probabilities |
| Common random numbers | Use the same random draws when comparing scenarios | Reduces variance in *differences* between scenarios |

#### Control Variate Estimator

If $h(X)$ has known mean $\mu_h$:

$$\hat{\theta}_{cv}=\frac{1}{N}\sum_{i=1}^{N}\left[g(X_i)-c\,\big(h(X_i)-\mu_h\big)\right], \qquad c^{*}=\frac{\mathrm{Cov}(g,h)}{\mathrm{Var}(h)}$$

The variance reduction factor is $1-\rho_{g,h}^2$.

#### Importance Sampling Estimator

With target density $f$ and proposal density $q$:

$$\hat{\theta}_{IS}=\frac{1}{N}\sum_{i=1}^{N} g(X_i)\,\frac{f(X_i)}{q(X_i)}, \qquad X_i\sim q$$

The proposal $q$ must have support wherever $f\,g \neq 0$, and heavy tails in the weights can make the estimator unstable.

---

### Bootstrap and Resampling Methods

Resampling methods are Monte Carlo procedures that treat the observed data as the population.

#### Nonparametric Bootstrap

1. Given sample $x_1,\dots,x_n$, draw $n$ values *with replacement* to form a bootstrap sample.
2. Compute the statistic of interest $\hat{\theta}^{*}_b$.
3. Repeat for $b=1,\dots,B$ (commonly $B \ge 2{,}000$).
4. Use the distribution of $\hat{\theta}^{*}_b$ to estimate standard errors and confidence intervals (percentile, BCa).

$$\widehat{\mathrm{SE}}_{boot}=\sqrt{\frac{1}{B-1}\sum_{b=1}^{B}\left(\hat{\theta}^{*}_b-\bar{\theta}^{*}\right)^2}$$

#### Block Bootstrap for Time-Dependent Data

For serially dependent data (e.g., monthly revenue), resampling single observations destroys autocorrelation. The **moving-block** or **stationary bootstrap** resamples contiguous blocks to preserve temporal structure.

#### Permutation Tests

To test whether two groups differ (e.g., error rates before and after a control change), repeatedly shuffle group labels, recompute the test statistic, and compute the p-value as the fraction of permuted statistics at least as extreme as the observed one:

$$\hat{p}=\frac{1+\sum_{b=1}^{B}\mathbf{1}\{T^{*}_b\ge T_{obs}\}}{B+1}$$

The "+1" terms prevent reporting a p-value of exactly zero.

#### Parametric Bootstrap and Simulated Null Distributions

When a statistic has no tractable distribution, simulate data under the null model, compute the statistic for each simulated dataset, and compare the observed value with this empirical null. This is the standard approach for goodness-of-fit tests of digit distributions, where the observed statistic is compared against many simulated datasets generated under the hypothesized digit probabilities.

**Key Points**

- The bootstrap performs poorly for extreme statistics (minimum, maximum) and very small samples.
- Resampling quantifies sampling variability only; it cannot correct biased or unrepresentative data.

---

### Forensic and Accounting Applications

#### 1. Damages and Lost-Profit Simulation

A but-for model projects what profits would have been absent the wrongful act. Uncertain inputs typically include baseline revenue growth, incremental margin, duration of impact, mitigation, and the discount rate.

$$PV=\sum_{t=1}^{T}\frac{R_{0}\,(1+g)^{t}\,m - A_t}{(1+r)^{t}}$$

where $R_0$ is base-period revenue, $g$ the growth rate, $m$ the incremental margin, $A_t$ actual profit contribution, and $r$ the discount rate.

**Example**

Assume a distributor lost a contract. Inputs are modeled as follows:

| Input | Distribution | Parameters |
| --- | --- | --- |
| Base revenue $R_0$ | Fixed | $5.0 million |
| Growth rate $g$ | Triangular | min 1%, mode 4%, max 8% |
| Incremental margin $m$ | PERT | min 18%, mode 24%, max 30% |
| Loss duration $T$ | Discrete | 3, 4, or 5 years (probabilities 0.3, 0.5, 0.2) |
| Discount rate $r$ | Normal, truncated | mean 10%, sd 1.5%, floor 5% |
| Mitigation fraction | Beta | $\alpha=2,\beta=8$ (mean 20%) |

Correlation: growth and margin, $\rho = 0.4$. After $N = 50{,}000$ draws, the analyst reports the mean, median, 5th-95th percentile range, and the probability that damages exceed a settlement benchmark. The output is a distribution of present values, not a single figure. [Inference: for a model of this form, the output would typically be right-skewed because duration and growth compound.]

#### 2. Valuation Uncertainty

Monte Carlo propagates uncertainty in cash-flow forecasts, terminal growth, and weighted average cost of capital (WACC) through a discounted cash flow model. A key forensic point is **terminal growth versus discount rate coupling**. In the Gordon growth formula,

$$TV=\frac{CF_{T}(1+g_{T})}{r-g_{T}}$$

draws where $r - g_T$ is near zero or negative produce explosive or meaningless values. Constrain the joint distribution (for example, enforce $g_T < r - \delta$) and document the constraint.

#### 3. Audit Sampling Simulation

Monetary-unit sampling (MUS) plans can be evaluated by simulating populations with known misstatement patterns and measuring how often a plan detects a material misstatement. For attribute sampling, the probability of observing zero errors in a sample of size $n$ when the true deviation rate is $p$ is:

$$P(\text{no deviations found})=(1-p)^{n}$$

(binomial approximation for large populations). Simulation extends this to cases without simple formulas (stratified populations, tainting patterns, overstatement and understatement together).

**Example.** To test a plan with $n=60$ against a true deviation rate of 5%, simulate 100,000 samples; the proportion with zero deviations should approximate $(0.95)^{60} \approx 0.046$, confirming the plan's detection power is about 95% against a 5% rate.

#### 4. Frequency-Severity Aggregate Loss Models

Aggregate loss over a period is:

$$S=\sum_{i=1}^{N}X_i, \qquad N\sim\text{Poisson}(\lambda)\ \text{or}\ \text{NegBin},\quad X_i\sim\text{Lognormal or GPD}$$

Simulation yields the distribution of $S$, from which tail measures follow:

$$\mathrm{VaR}_{\alpha}(S)=\inf\{s: P(S\le s)\ge\alpha\}, \qquad \mathrm{ES}_{\alpha}(S)=E\left[S\mid S\ge \mathrm{VaR}_{\alpha}\right]$$

Used for litigation reserves, insurance recovery analysis, and quantifying fraud exposure.

#### 5. Testing Whether Patterns Are Consistent with Chance

To judge whether an observed pattern in ledger data (such as an excess of round-number payments or repeated amounts) is unusual, simulate many datasets of the same size under a null model and examine where the observed statistic falls in the simulated distribution. The simulated p-value is the share of null datasets at least as extreme as the observed data.

#### 6. Earnings Management and Threshold Analysis

Compare the observed frequency of results just above a reporting threshold (e.g., small profits versus small losses) with a simulated or smoothed reference distribution. A discontinuity at the threshold is a risk indicator. [Inference: the pattern is consistent with, but not proof of, threshold-driven earnings management.]

---

### Worked Example: Hand-Computable Simulation

**Scenario.** A forensic accountant estimates the present value of a two-year loss. Year-1 loss $A\sim\mathrm{Uniform}(100,200)$ ($ thousands), Year-2 loss $B\sim\mathrm{Uniform}(80,160)$, independent, discount rate fixed at 10%. The model is:

$$PV = \frac{A}{1.10}+\frac{B}{1.10^{2}}$$

**Analytical check.**

$$E[A]=150,\quad E[B]=120$$



$$E[PV]=\frac{150}{1.10}+\frac{120}{1.21}=136.364+99.174=235.537$$



$$\mathrm{Var}(PV)=\frac{\mathrm{Var}(A)}{1.21}+\frac{\mathrm{Var}(B)}{1.4641}=\frac{833.33}{1.21}+\frac{533.33}{1.4641}\approx 688.72+364.26=1052.98$$

so $\mathrm{SD}(PV)\approx 32.45$.

**Five illustrative draws** (arbitrary uniform numbers, not from a real generator):

| Draw | $U_A$ | $U_B$ | $A=100+100U_A$ | $B=80+80U_B$ | $PV$ |
| --- | --- | --- | --- | --- | --- |
| 1 | 0.20 | 0.90 | 120.0 | 152.0 | 109.09 + 125.62 = 234.71 |
| 2 | 0.75 | 0.10 | 175.0 | 88.0 | 159.09 + 72.73 = 231.82 |
| 3 | 0.50 | 0.50 | 150.0 | 120.0 | 136.36 + 99.17 = 235.54 |
| 4 | 0.95 | 0.80 | 195.0 | 144.0 | 177.27 + 119.01 = 296.28 |
| 5 | 0.05 | 0.30 | 105.0 | 104.0 | 95.45 + 85.95 = 181.40 |

The mean of these five values is about 235.95, close to the analytical 235.54. With only five draws, the standard error is large ($\approx 32.45/\sqrt{5}\approx 14.5$); the agreement here is partly luck. With $N = 100{,}000$, the standard error falls to about $0.10$.

**Key Points**

- Whenever an analytical answer exists, use it to validate the simulation code.
- Reporting the mean *and* the percentile range conveys both the central estimate and the uncertainty.

---

### Worked Example: Python Implementation

The following code simulates a damages model with correlated inputs using a Gaussian copula. API details may vary by library version.

```python
import numpy as np
from scipy import stats

rng = np.random.default_rng(seed=20240615)   # record the seed
N = 100_000

# --- 1. Correlated uniforms via Gaussian copula (growth, margin) ---
rho = 0.4
corr = np.array([[1.0, rho],
                 [rho, 1.0]])
L = np.linalg.cholesky(corr)
Z = rng.standard_normal((N, 2)) @ L.T
U = stats.norm.cdf(Z)                        # uniforms with Gaussian dependence

# --- 2. Marginals from inverse CDFs ---
# Growth ~ Triangular(min=0.01, mode=0.04, max=0.08)
a, c, b = 0.01, 0.04, 0.08
growth = stats.triang.ppf(U[:, 0], c=(c - a) / (b - a), loc=a, scale=b - a)

# Margin ~ Beta-PERT(0.18, 0.24, 0.30) implemented as scaled Beta
lo, mode, hi = 0.18, 0.24, 0.30
alpha_p = 1 + 4 * (mode - lo) / (hi - lo)
beta_p  = 1 + 4 * (hi - mode) / (hi - lo)
margin = lo + (hi - lo) * stats.beta.ppf(U[:, 1], alpha_p, beta_p)

# Independent inputs
duration = rng.choice([3, 4, 5], size=N, p=[0.3, 0.5, 0.2])
disc = np.clip(rng.normal(0.10, 0.015, N), 0.05, None)      # floor at 5%
mitig = rng.beta(2, 8, N)                                    # mean 0.20

# --- 3. Deterministic model g(X) ---
R0 = 5_000_000.0
def present_value(g, m, T, r, mit):
    pv = 0.0
    for t in range(1, 6):
        active = (T >= t)
        lost = R0 * (1 + g) ** t * m * (1 - mit)
        pv += np.where(active, lost / (1 + r) ** t, 0.0)
    return pv

pv = present_value(growth, margin, duration, disc, mitigation if (mitigation:=mitig) is not None else mitig)

# --- 4. Summaries ---
mean = pv.mean()
se = pv.std(ddof=1) / np.sqrt(N)
pcts = np.percentile(pv, [5, 25, 50, 75, 95])
print(f"Mean PV      : {mean:,.0f}  (MC SE {se:,.0f})")
print(f"5/25/50/75/95: {np.round(pcts, 0)}")
print(f"P(PV > 3.0M) : {(pv > 3_000_000).mean():.3f}")

# --- 5. Convergence check: running mean ---
running = np.cumsum(pv) / np.arange(1, N + 1)
print("Running mean at N=1k, 10k, 100k:", running[[999, 9_999, N - 1]].round(0))

# --- 6. Simple sensitivity: rank correlation of each input with output ---
inputs = {"growth": growth, "margin": margin, "duration": duration,
          "discount": disc, "mitigation": mitig}
for name, x in inputs.items():
    print(f"{name:10s} Spearman rho = {stats.spearmanr(x, pv).correlation:+.3f}")
```

**Notes**

- Seeding the generator and saving the seed in the workpapers makes the run reproducible; changing the seed should shift results only within the reported Monte Carlo standard error.
- The loop over years is vectorized across draws, which is far faster than looping over simulations.
- For parallel runs, use independent streams (e.g., `SeedSequence.spawn`) rather than reusing one seed.

---

### Worked Example: Simulated p-Value for a Digit-Frequency Statistic

This sketch computes a simulated null distribution for a chi-square statistic comparing observed leading-digit counts with the Benford first-digit distribution.

```python
import numpy as np

rng = np.random.default_rng(42)
digits = np.arange(1, 10)
p0 = np.log10(1 + 1 / digits)               # Benford first-digit probabilities

observed = np.array([310, 170, 130, 90, 80, 70, 60, 50, 40])   # illustrative counts
n = observed.sum()

def chi2_stat(counts):
    expected = n * p0
    return ((counts - expected) ** 2 / expected).sum()

t_obs = chi2_stat(observed)

B = 20_000
sim = rng.multinomial(n, p0, size=B)        # B datasets under the null
t_sim = np.array([chi2_stat(row) for row in sim])

p_value = (1 + (t_sim >= t_obs).sum()) / (B + 1)
print(f"Observed statistic: {t_obs:.2f}, simulated p-value: {p_value:.4f}")
```

**Notes**

- With large $n$, almost any real dataset shows "significant" departures; assess magnitude (e.g., mean absolute deviation) alongside the p-value.
- A low p-value indicates a departure from the null model, not fraud. Naturally occurring data may legitimately deviate from the assumed distribution.

---

### Output Analysis and Reporting

#### Summary Statistics to Report

| Statistic | Interpretation |
| --- | --- |
| Mean | Expected value under the assumptions |
| Median | Central outcome; robust to skew |
| Standard deviation | Spread of outcomes |
| Percentiles (5th, 25th, 75th, 95th) | Range of plausible outcomes |
| $P(\text{outcome} > \text{threshold})$ | Probability of exceeding a benchmark (e.g., settlement offer) |
| VaR / Expected Shortfall | Tail loss measures |
| Monte Carlo standard error | Numerical precision of the estimate |

#### Sensitivity Analysis

- **Tornado diagram data.** Vary each input between its low and high percentile (e.g., 10th and 90th) while holding others at base values; rank by output swing.
- **Rank correlation (Spearman).** Correlate each input with the output across all draws.
- **Regression-based importance.** Regress standardized output on standardized inputs; compare coefficients.
- **Variance-based (Sobol) indices.** Decompose output variance into input contributions:

$$S_i=\frac{\mathrm{Var}\big(E[Y\mid X_i]\big)}{\mathrm{Var}(Y)}$$

#### Convergence and Stability Checks

- Plot running mean and key percentiles against $N$.
- Rerun with several seeds; results should agree within Monte Carlo error.
- Increase $N$ until the standard error is small relative to the decision-relevant precision.

---

### Validation, Assumptions, and Limitations

#### Model Validation

- **Verification.** Does the code implement the intended model? Test with degenerate (zero-variance) inputs, hand-calculated cases, and cases with known analytical solutions.
- **Validation.** Does the model reflect reality? Back-test against historical outcomes where available.
- **Input validation.** Check fitted distributions with goodness-of-fit tests (Kolmogorov-Smirnov, Anderson-Darling) and Q-Q plots. Goodness-of-fit tests have limited power on small samples.

#### Common Pitfalls

- **Garbage in, garbage out.** Arbitrary distributions produce authoritative-looking but unsupported results.
- **Ignoring correlation.** Independence assumptions can badly understate tail outcomes.
- **Unbounded distributions.** Normal draws can generate negative revenues or margins above 100%; apply truncation or choose bounded distributions, and document it.
- **False precision.** A tight Monte Carlo standard error does not mean the *estimate* is accurate. Model uncertainty usually dominates numerical error.
- **Too few draws for tails.** Estimating a 99.9th percentile from 1,000 draws is unreliable.
- **Expert-estimate bias.** Triangular or PERT inputs built from subjective ranges inherit anchoring and overconfidence (ranges are often too narrow).
- **Double counting uncertainty.** Randomizing both an input and a derived quantity that depends on it can inflate variance.
- **Parameter uncertainty ignored.** Treating fitted parameters as exact understates uncertainty; consider a bootstrap or Bayesian treatment of parameters.
- **Black-box presentation.** Opposing experts and courts may challenge opaque models; keep the model transparent and reproducible.

#### Evidentiary and Documentation Considerations

- Document every input distribution with its evidentiary source and rationale.
- Record software, version, random seed, number of draws, and any truncation or constraints.
- Present base-case, deterministic scenarios alongside the simulated distribution to allow comparison.
- Provide sensitivity analysis showing which assumptions drive the conclusion.
- Maintain a clear boundary between statistical results and inferences about intent or causation.
- Retain code and outputs so that an independent expert can reproduce the analysis. Admissibility standards (e.g., *Daubert*, Federal Rule of Evidence 702) generally look at testability, error rates, peer acceptance, and reliable application; behavior of any specific court may vary.

---

### Method Selection Guide

| Situation | Suggested Approach |
| --- | --- |
| Uncertain inputs through a deterministic model | Standard Monte Carlo with documented distributions |
| Correlated drivers | Cholesky or copula-based sampling |
| Small probability or tail event | Importance sampling, more draws, extreme-value fits |
| Expensive model, many inputs | Latin Hypercube or Sobol quasi-random sampling |
| Statistic with no known distribution | Bootstrap, permutation test, simulated null |
| Time-dependent data | Block or stationary bootstrap; simulate from a fitted time series model |
| Posterior inference with unnormalized density | MCMC (Metropolis-Hastings, Hamiltonian Monte Carlo) |
| Comparing two scenarios | Common random numbers |
| Frequency and severity of losses | Compound distribution simulation |

---

**Key Points**

- Monte Carlo simulation turns uncertain assumptions into a distribution of outcomes, which is more informative and more honest than a single-point estimate.
- Simulation error falls with $1/\sqrt{N}$; model and input error must be addressed through evidence, validation, and sensitivity analysis.
- Dependence structure, bounded or heavy-tailed distributions, and parameter uncertainty materially affect results and deserve explicit treatment.
- Reproducibility (seed, version, documentation) and transparent assumptions are essential in adversarial and regulatory settings.
- Resampling methods (bootstrap, permutation) extend the same logic to hypothesis testing and interval estimation without distributional formulas.

**Conclusion**

Monte Carlo simulation provides a flexible, general-purpose framework for quantifying uncertainty in damages, valuations, audit risk, and fraud-detection statistics. Used with evidence-based inputs, appropriate dependence modeling, variance control, and rigorous documentation, it supports defensible expert conclusions. Its results describe outcomes under stated assumptions; they do not by themselves establish what actually happened or why.

**Related Topics**

- Bootstrap and Permutation Methods for Forensic Hypothesis Testing
- Copulas and Dependence Modeling
- Discounted Cash Flow Valuation and Sensitivity Analysis
- Frequency-Severity Models and Operational Loss Distributions
- Extreme Value Theory and Heavy-Tailed Distributions
- Bayesian Inference and Markov Chain Monte Carlo
- Monetary-Unit Sampling and Audit Sampling Risk
- Benford's Law and Digital Analysis
- Damages Quantification and But-For Modeling
- Expert Testimony Standards and Admissibility of Quantitative Evidence
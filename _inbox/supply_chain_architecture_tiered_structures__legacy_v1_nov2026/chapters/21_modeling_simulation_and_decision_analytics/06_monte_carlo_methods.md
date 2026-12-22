## Monte Carlo Methods


### Definition and Scope

**Monte Carlo (MC) methods** estimate quantities that are hard to compute analytically by drawing random samples from probability distributions, evaluating a model on each sample, and aggregating the results statistically. The approach was developed in the 1940s at Los Alamos by Ulam, von Neumann, Metropolis, and colleagues, and it is now standard in operations, finance, engineering, and risk analysis.

In supply chain architecture, the uncertain inputs are quantities such as demand, supplier lead times, yields, prices, transport times, and disruption events across the tiers (Tier-n suppliers, Tier-1 suppliers, the OEM or focal firm, distribution, customers). The model maps those inputs to outcomes such as cost, profit, service level, stockout probability, or end-to-end lead time. Monte Carlo turns a model that is deterministic for one input vector into a **distribution of outcomes**, so decisions can be judged on averages, percentiles, and tail risk instead of a single point forecast.

**Typical questions**

- What is the expected profit and the downside risk of an order quantity under uncertain demand?
- What is the probability that end-to-end lead time across several tiers exceeds the promised delivery time?
- How much does ignoring correlation between suppliers understate tail risk?
- Which uncertain inputs drive most of the variance in total cost?
- How many scenarios are needed so an optimization model is not overfit to a few demand samples?

**Why MC suits supply chains**

- Networks have many interacting random inputs, so closed-form distributions of outputs are rarely available.
- Outcomes are often nonlinear (min and max operations for stockouts, capacity limits, batch rules), which breaks formulas based on averages.
- The error of an MC estimate shrinks at a rate of $1/\sqrt{n}$ **regardless of the number of input dimensions**, which makes it practical for high-dimensional problems.

**Related simulation methods.** A discrete event simulation of a supply chain, run with independent replications, is itself a Monte Carlo experiment whose model is event logic. This item concentrates on the sampling, estimation, variance reduction, and risk-analysis machinery that applies to any stochastic model.

### Mathematical Foundations

**Basic estimator.** To estimate $\theta = E[g(X)]$ where $X$ is a random input vector, draw independent samples $X_1,\dots,X_n$ from the input distribution and compute

$$\hat{\theta}_n = \frac{1}{n}\sum_{i=1}^{n} g(X_i)$$

**Law of large numbers.** $\hat{\theta}_n \to \theta$ as $n \to \infty$ (almost surely), so the estimator is consistent. It is also unbiased for any finite $n$.

**Central limit theorem and confidence intervals.** With $\sigma^2 = \operatorname{Var}(g(X))$ finite, the standard error is $\sigma/\sqrt{n}$, estimated by $s/\sqrt{n}$ where $s$ is the sample standard deviation. An approximate $100(1-\alpha)\%$ confidence interval is

$$\hat{\theta}_n \pm z_{1-\alpha/2}\,\frac{s}{\sqrt{n}}$$

For small $n$, use the Student $t$ quantile instead of $z$.

**Required sample size.** To reach a half-width $e$ at confidence level $1-\alpha$,

$$n \ge \left(\frac{z_{1-\alpha/2}\,\sigma}{e}\right)^2$$

**Example**

- The first worked example below implies $\sigma \approx 645$ for a profit outcome.
- For a 95% half-width of $e = 1$ currency unit: $n \ge (1.96 \times 645 / 1)^2 \approx 1.6$ million samples.
- Because $n$ scales with $1/e^2$, halving the error requires four times as many samples.

**Probabilities.** A probability $p = P(A)$ is estimated by the fraction of samples where event $A$ occurs, with standard error $\sqrt{p(1-p)/n}$. The **relative** standard error is approximately

$$\frac{\sqrt{(1-p)/(np)}}{1} \approx \frac{1}{\sqrt{np}} \quad \text{(small } p\text{)}$$

so rare events need very large $n$, which motivates importance sampling.

**Quantiles.** The sample $p$-quantile has asymptotic variance $\dfrac{p(1-p)}{n\,f(q_p)^2}$, where $f$ is the output density at the true quantile. Tail quantiles (where $f$ is small) therefore need many more samples than means.

### Random Number Generation and Sampling

**Pseudo-random generators.** Simulations use deterministic algorithms (for example, Mersenne Twister or PCG-family generators) that produce sequences statistically similar to independent uniform $U(0,1)$ draws. Fixed seeds make runs reproducible.

**Generating non-uniform samples**

| Method | Idea | Typical use |
| --- | --- | --- |
| **Inverse transform** | If $U \sim U(0,1)$ then $F^{-1}(U)$ has cdf $F$ | Exponential, Weibull, empirical distributions, any distribution with a quantile function |
| **Acceptance-rejection** | Propose from an easy density $h$ with $f \le M h$, accept with probability $f(x)/(M h(x))$ | Distributions with no closed-form inverse |
| **Box-Muller and related** | Transform pairs of uniforms into normals | Normal demand and error terms |
| **Composition and mixtures** | Pick a component, then sample from it | Demand regimes, disrupted versus normal states |
| **Library routines** | Built-in samplers for common families | Gamma, lognormal, Poisson, binomial |

**Good practice**

- Use **separate random streams** for independent sources (demand, lead times, disruptions), so changing one part of a model does not shift random numbers used elsewhere.
- Use **common random numbers (CRN)** when comparing policies, so each policy sees the same demand and lead-time draws and differences reflect the policy, not luck.
- Record seeds and software versions for reproducibility.

### Input Modeling for Supply Chains

| Quantity | Common choices | Notes |
| --- | --- | --- |
| Demand (per period) | Normal (when the coefficient of variation is small), negative binomial, Poisson, lognormal, empirical | Normal can produce negative values, so truncate or use a positive distribution when $\sigma/\mu$ is large |
| Lead time | Gamma, lognormal, Weibull, empirical | Positive and right-skewed, with possible lower bounds |
| Yield or defect rate | Beta, binomial | Bounded between 0 and 1 |
| Disruption occurrence | Bernoulli or Poisson process | Rare events, with per-period probability or rate |
| Disruption duration or delay | Lognormal, Weibull, empirical | Heavy tails are common |
| Prices and exchange rates | Lognormal, geometric Brownian motion, mean-reverting processes | Often with trend or seasonality |
| No data | Triangular or PERT (min, mode, max) | Placeholder, so flag sensitivity |

**Parameterizing by mean and coefficient of variation.** A gamma distribution with mean $m$ and coefficient of variation $CV$ has shape $k = 1/CV^2$ and scale $\theta = m\,CV^2$, which makes it easy to vary variability while holding the mean fixed.

**Two kinds of uncertainty**

- **Aleatory (inherent randomness):** day-to-day variation in demand and lead times, represented by the input distributions.
- **Epistemic (parameter or model uncertainty):** imperfect knowledge of the distribution parameters or the distribution family itself. It can be handled with an outer sampling loop over parameters (for example, from bootstrap or Bayesian posterior samples) around the inner loop of aleatory samples.

**Dependence between inputs.** Independent sampling understates joint risk when inputs move together (suppliers in the same region, shared ports, common raw materials).

- **Multivariate normal:** sample $Z = L\varepsilon$, where $\Sigma = LL^\top$ is the Cholesky factorization of the covariance matrix and $\varepsilon$ is a vector of independent standard normals.
- **Gaussian copula:** draw correlated normals, convert them to uniforms with the normal cdf $\Phi$, then apply the inverse cdf of any marginal distribution: $X_j = F_j^{-1}(\Phi(Z_j))$. This preserves each marginal while imposing rank correlation.
- **Tail dependence:** the Gaussian copula has asymptotically zero tail dependence for correlation below 1. When joint extreme events are the concern, consider copulas with tail dependence (such as the Student-$t$ copula) or explicit common-cause event models.
- **Rank-correlation methods** (such as Iman-Conover) can impose a target rank correlation on already-sampled marginals.

### The Monte Carlo Workflow

```mermaid
flowchart TD
    A["Define the decision and the output metric"] --> B["Identify uncertain inputs"]
    B --> C["Fit distributions and dependence structure"]
    C --> D["Build the model: output = f of inputs and decisions"]
    D --> E["Draw n samples of the inputs using seeded random streams"]
    E --> F["Evaluate the model on each sample"]
    F --> G["Estimate means, percentiles, probabilities, risk measures with confidence intervals"]
    G --> H{"Precision sufficient?"}
    H -- "No" --> I["Increase n or apply variance reduction"]
    I --> E
    H -- "Yes" --> J["Sensitivity analysis and scenario comparison"]
    J --> K["Decision and documentation of assumptions"]
```

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 390" width="760" height="390" role="img" aria-label="Monte Carlo pipeline from input distributions to output distribution (svg_diagram)">
<rect width="760" height="390" fill="#ffffff" stroke="#cccccc" />
<text x="380" y="26" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#222222">Monte Carlo Pipeline (svg_diagram)</text>
<g stroke="#7a9cc0" stroke-width="1.3" fill="#eef5fb">
<rect x="25" y="55" width="190" height="80" />
<rect x="25" y="150" width="190" height="80" />
<rect x="25" y="245" width="190" height="80" />
</g>
<g font-family="Arial, sans-serif" font-size="11" fill="#222222" text-anchor="middle">
<text x="120" y="72" font-weight="bold">Demand (Normal)</text>
<text x="120" y="167" font-weight="bold">Lead time (Gamma)</text>
<text x="120" y="262" font-weight="bold">Disruption delay (Lognormal)</text>
</g>
<g fill="none" stroke="#2a6fa8" stroke-width="2">
<path d="M60,125 C80,125 90,80 120,80 C150,80 160,125 180,125" />
<path d="M60,220 C70,170 90,170 105,185 C125,205 155,215 180,220" />
<path d="M60,315 C65,270 80,270 95,290 C115,310 150,312 180,315" />
</g>
<g stroke="#444444" stroke-width="1.8" fill="none">
<line x1="215" y1="95" x2="268" y2="165" marker-end="url(#arrMC)" />
<line x1="215" y1="190" x2="268" y2="190" marker-end="url(#arrMC)" />
<line x1="215" y1="285" x2="268" y2="215" marker-end="url(#arrMC)" />
<line x1="430" y1="190" x2="478" y2="190" marker-end="url(#arrMC)" />
</g>
<rect x="270" y="140" width="160" height="100" fill="#fdf6ec" stroke="#c9a15a" stroke-width="1.5" />
<g font-family="Arial, sans-serif" font-size="12" fill="#222222" text-anchor="middle">
<text x="350" y="170" font-weight="bold">Model f(x)</text>
<text x="350" y="190" font-size="11">evaluated once per</text>
<text x="350" y="206" font-size="11">random draw</text>
<text x="350" y="224" font-size="11">repeated n times</text>
</g>

<text x="605" y="62" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="`#222222`">Output distribution</text>

<g fill="`#cfe8cf`" stroke="`#333333`" stroke-width="1">

<rect x="490" y="270" width="22" height="20" />

<rect x="512" y="245" width="22" height="45" />

<rect x="534" y="210" width="22" height="80" />

<rect x="556" y="180" width="22" height="110" />

<rect x="578" y="190" width="22" height="100" />

<rect x="600" y="220" width="22" height="70" />

<rect x="622" y="245" width="22" height="45" />

<rect x="644" y="262" width="22" height="28" />

<rect x="666" y="274" width="22" height="16" />

<rect x="688" y="282" width="22" height="8" />

</g>

<line x1="485" y1="290" x2="725" y2="290" stroke="`#555555`" stroke-width="1.5" />

<line x1="645" y1="100" x2="645" y2="290" stroke="`#b03a2e`" stroke-width="2" stroke-dasharray="6,4" />

<text x="645" y="94" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="`#b03a2e`">P95 / promised limit</text>

<text x="605" y="312" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="`#555555`">outcome (cost, lead time, profit)</text>

<g font-family="Arial, sans-serif" font-size="12" fill="#222222">
<text x="40" y="358">Loop: sample inputs, run the model, store the output, repeat, then estimate means, percentiles,</text>
<text x="40" y="376">probabilities, and risk measures with confidence intervals.</text>
</g>
</svg>

### Risk Measures and Output Statistics

| Measure | Definition | Use |
| --- | --- | --- |
| Mean | $\bar{x} = \frac{1}{n}\sum x_i$ | Expected cost or profit |
| Standard deviation | Spread of outcomes | Variability |
| Percentiles | $P_5, P_{50}, P_{95}, P_{99}$ | Planning ranges and service promises |
| Exceedance probability | $P(Y > t)$ | Probability of missing a deadline or budget |
| **Value at Risk (VaR)** | The $\alpha$-quantile of the loss distribution | Loss level not exceeded with probability $\alpha$ |
| **Conditional VaR (CVaR)** | $\text{CVaR}_\alpha = E[L \mid L \ge \text{VaR}_\alpha]$ | Average loss in the worst $(1-\alpha)$ tail |
| Histogram or empirical cdf | Full distribution | Communicating risk profiles |

**Notes**

- For a profit outcome, the lower tail is the risk, so VaR and CVaR are computed on the worst fraction of profits (equivalently, on the loss $L = -\text{profit}$).
- CVaR accounts for how bad the tail is, while VaR only locates its boundary. CVaR is also convex in the decision variables for linear loss models, which makes it convenient in optimization.
- Tail estimates need large $n$, so report their confidence intervals or run a convergence check.

### Worked Example 1: Newsvendor Decision with Risk Analysis

**Problem:** a firm orders $Q$ units before demand $D$ is known, at unit cost $c = 4$, and sells at price $p = 10$. Unsold units are salvaged at $s = 1$. Demand is Normal with mean 500 and standard deviation 100. Profit is

$$\pi(Q, D) = p\,\min(Q, D) + s\,\max(Q - D,\, 0) - cQ$$

**Analytic benchmark.** The profit-maximizing quantity satisfies $F(Q^*) = (p - c)/(p - s)$ (the critical ratio), so $Q^* = \mu + \sigma\,\Phi^{-1}\!\left(\frac{p-c}{p-s}\right)$. The expected profit uses the normal loss function: with $z = (Q-\mu)/\sigma$, the expected overage is $E[(Q-D)^+] = \sigma\,[z\Phi(z) + \varphi(z)]$, and $E[\pi] = p\,(Q - E[(Q-D)^+]) + s\,E[(Q-D)^+] - cQ$.

**Monte Carlo plan:** compare a sample-average search over $Q$ with the analytic values, using the **same** demand samples for every $Q$ (common random numbers), then profile the risk at the analytic optimum.

**Example**

```python
import numpy as np
from scipy.stats import norm

# Newsvendor: unit cost c, price p, salvage s; demand ~ Normal(mu, sigma)
c, p, s = 4.0, 10.0, 1.0
mu, sigma = 500.0, 100.0

def profit(Q, D):
    return p * np.minimum(Q, D) + s * np.maximum(Q - D, 0.0) - c * Q

# Analytic benchmark
cr = (p - c) / (p - s)
Q_star = mu + sigma * norm.ppf(cr)
def exp_profit(Q):
    z = (Q - mu) / sigma
    over = sigma * (z * norm.cdf(z) + norm.pdf(z))        # E[(Q - D)+]
    return p * (Q - over) + s * over - c * Q
print(f"Critical ratio            : {cr:.4f}")
print(f"Analytic Q*               : {Q_star:.1f}")
print(f"Analytic E[profit] at Q*  : {exp_profit(Q_star):.1f}")

# Monte Carlo (sample average) with common random numbers across all Q
rng = np.random.default_rng(2026)
n = 100_000
D = rng.normal(mu, sigma, n)
grid = np.arange(400, 701, 10)
means = np.array([profit(Q, D).mean() for Q in grid])
Q_mc = grid[means.argmax()]
print(f"MC best Q on grid (step 10): {Q_mc}   MC E[profit] there: {means.max():.1f}")

# Risk profile at the analytic Q*
x = profit(Q_star, D)
m = x.mean(); se = x.std(ddof=1) / np.sqrt(n)
print(f"MC E[profit] at Q*        : {m:.1f} +/- {1.96*se:.1f} (95% CI, n={n})")
q05 = np.quantile(x, 0.05)
cvar05 = x[x <= q05].mean()
print(f"5th percentile (VaR 95%)  : {q05:.1f}")
print(f"CVaR 95% (mean of worst 5%): {cvar05:.1f}")
print(f"P(profit < 0)             : {(x < 0).mean():.4f}")
```

**Output**

```text
Critical ratio            : 0.6667
Analytic Q*               : 543.1
Analytic E[profit] at Q*  : 2672.8
MC best Q on grid (step 10): 540   MC E[profit] there: 2673.5
MC E[profit] at Q*        : 2673.7 +/- 4.0 (95% CI, n=100000)
5th percentile (VaR 95%)  : 1394.6
CVaR 95% (mean of worst 5%): 1021.4
P(profit < 0)             : 0.0006
```

**Interpretation**

- **Verification:** the analytic expected profit (2672.8) lies inside the Monte Carlo 95% interval (2673.7 ± 4.0), which supports the implementation.
- **Search result:** the grid search selects 540, close to the analytic 543.1. The expected-profit curve is flat near its maximum, so nearby quantities differ by amounts comparable to sampling noise, and the grid step also limits resolution.
- **Risk is not visible in the mean.** The expected profit is about 2,674, but the 5th percentile is about 1,395 and the average of the worst 5% of outcomes (CVaR) is about 1,021. Because $P(D \ge Q^*) = 1/3$, one third of outcomes sit exactly at the maximum possible profit $(p-c)Q^* \approx 3{,}259$, which makes the distribution strongly left-skewed.
- **Caveat:** the normal demand model allows negative demand with negligible probability here ($\mu/\sigma = 5$), and results depend on the assumed distribution and cost parameters.

### Variance Reduction Techniques

Variance reduction lowers the variance of the estimator for a given computational budget, so tighter confidence intervals are obtained with fewer samples.

| Technique | Idea | Works best when |
| --- | --- | --- |
| **Common random numbers** | Use the same random inputs across compared scenarios | Comparing alternatives, because it reduces variance of differences |
| **Antithetic variates** | Pair each draw $U$ with $1 - U$ (or $Z$ with $-Z$) and average the pair | The output is monotone in the inputs |
| **Control variates** | Subtract $b\,(\bar{X} - \mu_X)$ using a correlated quantity with known mean | A correlated, cheaply computed variable with a known expectation exists |
| **Stratified sampling and Latin hypercube** | Force samples to cover each stratum (or each marginal interval) evenly | Smooth responses in moderate dimensions |
| **Importance sampling** | Sample from a different density $h$ and reweight by $f/h$ | Rare events and tail probabilities |
| **Conditional Monte Carlo** | Replace a random quantity by its conditional expectation given the rest | Part of the model can be integrated analytically |
| **Quasi-Monte Carlo** | Replace random points with low-discrepancy sequences (Sobol, Halton) | Smooth integrands and moderate effective dimension |

**Key formulas**

- **Antithetic pairs:** for $Y_1, Y_2$ with correlation $\rho$, the variance of the pair average is $\frac{\sigma^2}{2}(1+\rho)$, so a negative correlation reduces variance.
- **Control variate:** $\hat{\theta}_{cv} = \bar{Y} - b\,(\bar{X} - \mu_X)$ with optimal $b^* = \operatorname{Cov}(Y,X)/\operatorname{Var}(X)$. The variance is reduced by a factor of $1/(1 - \rho_{XY}^2)$, so strongly correlated controls help most.
- **Importance sampling:** $\theta = E_f[g(X)] = E_h\!\left[g(X)\,\dfrac{f(X)}{h(X)}\right]$. The proposal $h$ should place mass where $|g|f$ is large and must have heavier tails than $f$ in the region of interest, otherwise weights can have infinite variance.
- **Quasi-Monte Carlo:** the Koksma-Hlawka inequality bounds the error by the variation of the integrand times the point-set discrepancy, which is $O((\log n)^d / n)$ for good sequences in $d$ dimensions. Randomized (scrambled) versions allow error estimation by repeating with independent scrambles.

### Worked Example 2: End-to-End Lead Time Across Three Tiers with Correlation

**Problem:** a three-stage chain (Tier-2 supplier, Tier-1 supplier, OEM assembly) has stage lead times with means of 8, 6, and 4 days and a coefficient of variation of 0.3 (gamma distributed). Each stage independently suffers a disruption with probability 0.05, which adds a lognormal delay with a median of 10 days and a log-standard-deviation of 0.6. The firm has promised delivery within 30 days. The question is how much tail risk is missed when the base lead times of the stages are assumed independent, compared with a correlation of 0.6 (for example, due to shared logistics or regional conditions), modeled with a Gaussian copula.

**Example**

```python
import numpy as np
from scipy.stats import norm, gamma

means = np.array([8.0, 6.0, 4.0])         # mean lead time (days) of Tier-2, Tier-1, OEM stages
cv = 0.30                                  # coefficient of variation of base lead times
shape = 1 / cv**2
scale = means / shape
p_dis = 0.05                               # per-stage disruption probability
dis_median, dis_sigma = 10.0, 0.6          # lognormal delay added when a disruption occurs

def simulate(rho, n, seed):
    rng = np.random.default_rng(seed)
    # Gaussian copula: correlated normals -> uniforms -> gamma marginals
    corr = np.full((3, 3), rho); np.fill_diagonal(corr, 1.0)
    L = np.linalg.cholesky(corr)
    z = rng.standard_normal((n, 3)) @ L.T
    u = norm.cdf(z)
    base = gamma.ppf(u, a=shape, scale=scale)
    hit = rng.random((n, 3)) < p_dis
    delay = rng.lognormal(np.log(dis_median), dis_sigma, (n, 3)) * hit
    return (base + delay).sum(axis=1)

n = 1_000_000
promise = 30.0
print(f"{'rho':>4} {'mean':>7} {'sd':>6} {'P90':>7} {'P95':>7} {'P99':>7} {'P(T>30)':>9}")
for rho in (0.0, 0.6):
    T = simulate(rho, n, seed=7)
    print(f"{rho:>4.1f} {T.mean():>7.2f} {T.std():>6.2f} "
          f"{np.quantile(T,0.90):>7.2f} {np.quantile(T,0.95):>7.2f} {np.quantile(T,0.99):>7.2f} "
          f"{(T>promise).mean():>9.4f}")
```

**Output**

```text
 rho    mean     sd     P90     P95     P99   P(T>30)
 0.0   19.79   6.34   26.36   31.81   44.72    0.0627
 0.6   19.79   7.17   28.05   32.87   45.61    0.0746
```

**Interpretation**

- **The mean is unaffected, the tail is not.** Both cases have a mean lead time of about 19.8 days (the analytic mean is about $18 + 3 \times 0.05 \times 11.97 \approx 19.8$), but the standard deviation grows from 6.3 to 7.2 days, and the probability of missing the 30-day promise rises from about 6.3% to about 7.5%.
- **Statistical precision:** the standard error of each exceedance probability is about 0.0002 to 0.0003 at $n = 10^6$, so the roughly 1.2 percentage point difference is far larger than sampling noise.
- **Planning consequence:** a promise or a buffer calibrated on the independent model overstates the on-time probability. Correlated inputs behave like a single shared source of uncertainty, so their effects add up less favorably than independent ones.
- **Further effects not modeled here:** correlated disruptions (common-cause events) would likely widen the tails further [Inference: not tested in this example], and the Gaussian copula does not represent tail dependence.
- **Caveat:** these figures depend on the assumed distributions, correlation, and disruption parameters, and they may vary in real networks.

### Worked Example 3: Variance Reduction and Quasi-Monte Carlo

This experiment reuses the newsvendor model at its analytic optimum $Q^* \approx 543.1$ and compares estimators on equal budgets.

- **(a)** Estimate $E[\pi]$ with $n = 10{,}000$ profit evaluations using naive sampling, antithetic pairs, and a control variate (the demand $D$ itself, with known mean 500). Each estimator is repeated 1,000 times to measure its standard error.
- **(b)** Estimate a rare demand surge probability $P(D > 800)$, a 3-sigma event with true value 0.00135, with naive sampling and with importance sampling from a proposal $N(800, 100^2)$ weighted by $f/h$.
- **(c)** Compare pseudo-random sampling with scrambled Sobol points for $E[\pi]$ at $n = 2^{10}, 2^{12}, 2^{14}$, using the analytic value as truth.

**Example**

```python
import numpy as np
from scipy.stats import norm, qmc

c, p, s = 4.0, 10.0, 1.0
mu, sigma = 500.0, 100.0
Q = mu + sigma * norm.ppf((p - c) / (p - s))          # newsvendor optimum, about 543.1

def profit(D):
    return p * np.minimum(Q, D) + s * np.maximum(Q - D, 0.0) - c * Q

z = (Q - mu) / sigma
over = sigma * (z * norm.cdf(z) + norm.pdf(z))
truth = p * (Q - over) + s * over - c * Q
print(f"True E[profit] (analytic): {truth:.2f}")

rng = np.random.default_rng(11)
n, reps = 10_000, 1000

# (a) naive vs antithetic vs control variate, equal budget of n profit evaluations
naive, anti, cvar = [], [], []
for _ in range(reps):
    u = rng.standard_normal(n)
    naive.append(profit(mu + sigma * u).mean())
    h = rng.standard_normal(n // 2)                    # antithetic pairs (u, -u)
    anti.append(0.5 * (profit(mu + sigma * h) + profit(mu - sigma * h)).mean())
    d = mu + sigma * rng.standard_normal(n)            # control variate: D itself, known mean mu
    y = profit(d)
    b = np.cov(y, d)[0, 1] / d.var(ddof=1)
    cvar.append(y.mean() - b * (d.mean() - mu))
sd_naive = np.std(naive, ddof=1)
print("\n(a) Std. error of E[profit] estimate (n = 10,000 evaluations, 1000 repeats)")
for name, arr in (("naive", naive), ("antithetic", anti), ("control variate", cvar)):
    sd = np.std(arr, ddof=1)
    print(f"  {name:16s} SE = {sd:6.3f}   variance reduction vs naive = {sd_naive**2 / sd**2:5.2f}x")

# (b) rare event P(D > 800): naive vs importance sampling with proposal N(800, sigma)
thr = 800.0
p_true = norm.sf((thr - mu) / sigma)
est_naive, est_is = [], []
for _ in range(reps):
    d = mu + sigma * rng.standard_normal(n)
    est_naive.append((d > thr).mean())
    x = thr + sigma * rng.standard_normal(n)           # sample from shifted proposal
    w = np.exp(-((x - mu) ** 2) / (2 * sigma**2) + ((x - thr) ** 2) / (2 * sigma**2))
    est_is.append(((x > thr) * w).mean())
print(f"\n(b) Rare event P(D > {thr:.0f}); true value {p_true:.5f} (n = 10,000, 1000 repeats)")
for name, arr in (("naive", est_naive), ("importance sampling", est_is)):
    m, sd = np.mean(arr), np.std(arr, ddof=1)
    print(f"  {name:20s} mean = {m:.5f}   SE = {sd:.6f}   relative SE = {sd / p_true:6.1%}")

# (c) pseudo-random vs scrambled Sobol (quasi-Monte Carlo): RMSE of E[profit]
print("\n(c) RMSE of E[profit] estimate over 200 repeats")
print(f"  {'n':>6} {'pseudo-random':>14} {'scrambled Sobol':>16}")
for m_pow in (10, 12, 14):
    N = 2 ** m_pow
    err_mc, err_qmc = [], []
    for r in range(200):
        d = mu + sigma * rng.standard_normal(N)
        err_mc.append(profit(d).mean() - truth)
        sob = qmc.Sobol(d=1, scramble=True, seed=r)
        uq = sob.random_base2(m=m_pow)[:, 0]
        uq = np.clip(uq, 1e-12, 1 - 1e-12)
        err_qmc.append(profit(mu + sigma * norm.ppf(uq)).mean() - truth)
    print(f"  {N:>6} {np.sqrt(np.mean(np.square(err_mc))):>14.4f} {np.sqrt(np.mean(np.square(err_qmc))):>16.4f}")
```

**Output**

```text
True E[profit] (analytic): 2672.76

(a) Std. error of E[profit] estimate (n = 10,000 evaluations, 1000 repeats)
  naive            SE =  6.456   variance reduction vs naive =  1.00x
  antithetic       SE =  3.360   variance reduction vs naive =  3.69x
  control variate  SE =  2.543   variance reduction vs naive =  6.45x

(b) Rare event P(D > 800); true value 0.00135 (n = 10,000, 1000 repeats)
  naive                mean = 0.00133   SE = 0.000377   relative SE =  27.9%
  importance sampling  mean = 0.00135   SE = 0.000025   relative SE =   1.8%

(c) RMSE of E[profit] estimate over 200 repeats
       n  pseudo-random  scrambled Sobol
    1024        19.6227           0.2271
    4096        10.0877           0.0534
   16384         5.3739           0.0135
```

**Interpretation**

- **(a) Exploiting structure pays.** Profit is monotone in demand, which is why antithetic pairs reduce variance by about 3.7 times, and it is strongly correlated with demand, which is why the control variate reduces variance by about 6.5 times. These are the same expected-profit estimates at the same budget, so the gain is free precision. The control coefficient was estimated from the same samples, which introduces a negligible bias at this $n$.
- **(b) Rare events need a different sampling distribution.** Naive sampling with 10,000 draws has a relative standard error of about 28% for a probability near 0.00135, while importance sampling reaches about 1.8%. Matching that accuracy naively would take about $1/(p \cdot 0.018^2) \approx 2.3$ million samples.
- **(c) Quasi-Monte Carlo convergence.** The pseudo-random RMSE falls by roughly a factor of two for each fourfold increase in $n$ (the $1/\sqrt{n}$ rate), while the scrambled Sobol RMSE falls by roughly a factor of four per fourfold increase, which is closer to a $1/n$ rate. This is a one-dimensional, nearly smooth problem, which is a favorable case. QMC advantages typically shrink as dimension grows or the integrand becomes discontinuous, so benchmark on the actual model.
- **Caveat:** variance reduction factors are specific to the model, parameters, and estimator, and they may vary for other problems.

**Conclusion:** the first example validates the sampling machinery against an analytic result, the second shows why dependence and tail behavior matter for service promises, and the third shows how the same budget can yield much tighter estimates when structure is exploited.

### Sensitivity Analysis and Uncertainty Attribution

Monte Carlo output is often followed by analysis of **which inputs matter**.

| Method | Description | Notes |
| --- | --- | --- |
| **Tornado chart (one-at-a-time)** | Vary each input over a range while holding the others fixed | Simple, but misses interactions and ignores distributions |
| **Correlation and rank correlation** | Correlate each sampled input with the output (Pearson or Spearman) | Cheap by-product of an MC run, captures monotone relationships |
| **Regression-based importance** | Standardized regression coefficients from the sample | Works when the output is roughly linear in the inputs |
| **Variance-based (Sobol) indices** | First-order index $S_i = \operatorname{Var}(E[Y \mid X_i])/\operatorname{Var}(Y)$ and total-effect indices | Captures nonlinearity and interactions, and requires more model evaluations |
| **Morris screening** | Elementary-effects design to rank inputs with few runs | Useful screening step for many inputs |
| **Scenario discovery** | Classify runs by outcome and find input regions that cause bad outcomes | Supports robust decision making |

### Monte Carlo in Optimization and Decision Analytics

**Sample average approximation (SAA).** For a stochastic program $\min_x E[f(x, \xi)]$, replace the expectation by an average over $N$ sampled scenarios:

$$\min_{x}\ \frac{1}{N}\sum_{i=1}^{N} f(x, \xi_i)$$

The resulting deterministic problem (often a linear or mixed-integer program) is solved with standard solvers, with scenarios shared across candidate decisions. Practical points:

- For a minimization problem, the optimal value of the sampled problem is biased downward (optimistic), so evaluate the chosen decision on an **independent** sample for an unbiased performance estimate.
- Repeat with several independent scenario sets and check that the decisions are stable.
- Increase $N$ until the decision and the estimated objective stabilize.

**Other uses**

- **Network design under uncertainty:** evaluate candidate facility and sourcing configurations against sampled demand and disruption scenarios.
- **Inventory policy evaluation:** simulate reorder policies and estimate fill rates, backorders, and costs with confidence intervals.
- **Simulation-optimization:** search over decisions where each evaluation is a stochastic simulation, using ranking and selection or stochastic approximation methods.
- **Sales and operations planning risk:** convert forecast error distributions into probabilistic revenue, capacity, and cost ranges.
- **Total cost of ownership and sourcing:** sample price, quality, and tariff variables to compare suppliers on expected cost and tail risk.
- **Project and ramp-up schedules:** sample task durations along critical paths for new product or network launches.
- **Supply risk quantification:** estimate expected loss, time to recover, and probability of stockout from sampled disruption scenarios.

### Markov Chain Monte Carlo (MCMC)

When the target distribution $\pi(x)$ is known only up to a constant (for example, a Bayesian posterior over demand or reliability parameters), independent sampling may be impractical. **MCMC** constructs a Markov chain whose stationary distribution is $\pi$.

**Metropolis-Hastings.** From the current state $x$, propose $x'$ from $q(x' \mid x)$ and accept with probability

$$\alpha(x, x') = \min\left(1,\ \frac{\pi(x')\,q(x \mid x')}{\pi(x)\,q(x' \mid x)}\right)$$

otherwise stay at $x$. **Gibbs sampling** is the special case that updates one variable at a time from its conditional distribution.

**Practicalities**

- Discard an initial **burn-in** and check convergence with multiple chains (for example, trace plots and the Gelman-Rubin diagnostic).
- Samples are autocorrelated, so the effective sample size is smaller than the chain length.
- In supply chains, MCMC is used to estimate parameters of demand, lead time, and reliability models with uncertainty, and the resulting posterior samples feed the outer loop of an epistemic-uncertainty analysis.

### Choosing the Number of Samples and Checking Convergence

- **Pilot run:** estimate $s$ from a small run, then use $n \ge (z s / e)^2$ for the desired half-width $e$.
- **Running mean and confidence band:** plot the cumulative mean and its confidence interval against $n$, and confirm that the band has narrowed and stabilized.
- **Independent repeats with different seeds:** estimates should agree within their confidence intervals.
- **Tail quantities:** use the quantile variance formula, a bootstrap on the sample, or batch estimates, and expect to need much larger $n$ than for means.
- **Stopping rule:** sequentially add samples until the half-width falls below a tolerance, taking care not to stop on a lucky early estimate (use a conservative minimum $n$).
- **Dependent output sequences:** when samples come from a single long dependent run (for example, a simulation of a steady-state system), use batch means or replication-deletion instead of treating observations as independent.

### Software Tools

| Tool | Notes |
| --- | --- |
| **Python (NumPy, SciPy, pandas)** | Random generators, distributions, quasi-Monte Carlo (`scipy.stats.qmc`), and analysis |
| **R** | Extensive statistical distributions, sampling, and Bayesian packages |
| **Julia** | Fast numerical sampling and simulation |
| **Spreadsheet add-ins** (for example @RISK, Oracle Crystal Ball) | Monte Carlo inside spreadsheets with distribution fitting and tornado charts |
| **Analytica and similar modeling tools** | Influence-diagram style models with built-in sampling |
| **Probabilistic programming (Stan, PyMC and others)** | MCMC and Bayesian inference |
| **SimPy and other simulation libraries** | Event-driven models run as Monte Carlo replications |
| **Optimization modeling languages with solvers** | Used with SAA to solve scenario-based stochastic programs |

Features and versions change, so check current documentation before selecting a tool.

### Common Pitfalls

- **Garbage in, garbage out:** a Monte Carlo analysis only propagates the assumptions it is given. Poorly fitted or arbitrary input distributions yield precise-looking but unreliable outputs.
- **Ignoring dependence:** independent sampling understates joint risk, as the second example shows. Estimate correlation and consider tail dependence and common-cause events.
- **Mean-only reporting:** decisions based only on the average can hide severe downside. Report percentiles, exceedance probabilities, and tail measures.
- **Too few samples:** noisy tail estimates and unstable decisions. Report standard errors and check convergence.
- **Treating the estimate as exact:** MC results carry sampling error, and the input parameters themselves are uncertain (epistemic uncertainty).
- **Shared or reused random streams by accident:** unintended correlation between inputs or between scenarios. Use separate seeded streams and apply common random numbers deliberately.
- **Biased optimization on the same sample:** choosing a decision on one sample and reporting its performance on the same sample overstates performance. Use an independent evaluation sample.
- **Importance sampling with a bad proposal:** weights with extreme or infinite variance can make estimates worse than naive sampling. Check the weight distribution and effective sample size.
- **Truncation and boundary errors:** negative demand or lead times from normal distributions in high-variability settings, and distribution tails cut off without care.
- **Over-reliance on Gaussian assumptions:** real demand and lead times are often skewed and heavy-tailed.
- **Overinterpreting rare scenarios:** tail estimates depend heavily on distribution assumptions about events with little data, and they should be treated with caution.
- **Behavioral caveat:** results depend on model assumptions, input distributions, parameter values, and random seeds, and they may vary in real systems.

**Key Points**

- Monte Carlo estimates expectations, probabilities, and quantiles by sampling inputs from probability distributions and averaging model outputs, with the error shrinking as $1/\sqrt{n}$ independent of input dimension.
- Confidence intervals come from the sample standard error, required sample size scales as $(z\sigma/e)^2$, and rare events and tail quantiles need much larger samples.
- Input modeling (fitted distributions, mean and coefficient-of-variation parameterization) and dependence (Cholesky, copulas) are central, and ignoring correlation understates tail risk: in the three-tier lead-time example, the probability of missing a 30-day promise rose from about 6.3% to about 7.5% when stage correlation was 0.6, with the mean unchanged at about 19.8 days.
- Risk should be reported with percentiles, exceedance probabilities, VaR, and CVaR, not just means. In the newsvendor example, the mean profit was about 2,674, while the 5th percentile was about 1,395 and CVaR was about 1,021.
- Variance reduction (common random numbers, antithetic variates, control variates, stratification, importance sampling, quasi-Monte Carlo) can give large gains on the same budget: about 3.7 times and 6.5 times variance reduction for antithetic and control variates, and a drop in relative error from about 28% to about 1.8% for a rare event with importance sampling.
- Sensitivity analysis (rank correlation, regression, Sobol indices, Morris screening) identifies which uncertain inputs drive outcomes.
- Sample average approximation connects Monte Carlo to stochastic optimization, and the decision should be evaluated on an independent sample because the sampled optimum is optimistically biased.
- MCMC extends sampling to posterior distributions of model parameters, supporting epistemic uncertainty analysis.
- Verify against analytic cases where possible, record seeds, and state assumptions, because conclusions depend on the input distributions and parameters.

**Related Topics**

- Probability distribution fitting and goodness-of-fit testing for demand and lead times
- Copulas and tail dependence for supply risk modeling
- Variance reduction, importance sampling, and rare-event simulation
- Quasi-Monte Carlo and low-discrepancy sequences (Sobol, Halton)
- Stochastic programming and sample average approximation
- Newsvendor, base-stock, and multi-echelon inventory models under uncertainty
- Value at Risk, CVaR, and risk-averse supply chain decisions
- Global sensitivity analysis (Sobol indices, Morris method)
- Bayesian inference and MCMC for demand and reliability parameters
- Discrete event simulation output analysis and replication design
- Scenario generation and robust decision making
- Digital twins with probabilistic forecasting
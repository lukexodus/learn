## Hypothesis Testing and Confidence Intervals


### Overview

Robotic and automated systems continuously produce noisy measurements: encoder ticks, force readings, cycle times, grasp outcomes, localization residuals. Engineers must turn finite samples into defensible decisions: *Is this joint calibrated? Does the new controller settle faster? Is this sensor drifting? Is the grasp success rate above the release threshold?*

Two complementary tools answer these questions:

- **Confidence interval (CI):** a range of plausible parameter values computed from data by a procedure that captures the true parameter in a stated long-run proportion of repeated experiments.
- **Hypothesis test:** a decision rule that compares data against a null hypothesis $H_0$ and controls the probability of falsely rejecting it.

Both rest on the **sampling distribution** of an estimator: the distribution of the estimate over hypothetical repeated experiments.

**Key Points**

- A CI quantifies *estimation uncertainty*; a test quantifies *evidence against a specific claim*.
- Reporting the estimate, its CI, and an effect size is more informative than a bare p-value.
- Validity depends on assumptions (independence, distributional shape, correct model). Robot telemetry frequently violates independence.
- Sequential and streaming problems (fault detection, drift) need sequential tests such as SPRT or CUSUM, not repeated fixed-sample tests.

---

### Foundations

#### Sampling Distribution and Standard Error

Given an estimator $\hat\theta$ computed from a sample, its **standard error** (SE) is the standard deviation of its sampling distribution. For the sample mean of $n$ independent observations with standard deviation $\sigma$:

$$SE(\bar{x}) = \frac{\sigma}{\sqrt{n}}$$

In practice $\sigma$ is replaced by the sample standard deviation $s$ (with Bessel's correction, $n-1$ in the denominator).

#### Central Limit Theorem (CLT) Refresher

The CLT states that for independent, identically distributed observations with finite variance, the standardized sample mean approaches a standard normal distribution as $n$ grows. This justifies normal-based intervals and tests for means even when raw measurements are not Gaussian, provided $n$ is large enough. How large depends on skewness and tail weight; "n ≥ 30" is only a rule of thumb.

#### Student's t Distribution

When $\sigma$ is estimated by $s$ and observations are approximately normal, the statistic below follows a t distribution with $n-1$ degrees of freedom. It has heavier tails than the normal, which compensates for the extra uncertainty in $s$.

$$T = \frac{\bar{x} - \mu_0}{s/\sqrt{n}}$$



---

### Confidence Intervals

#### Definition and Correct Interpretation

A $(1-\alpha)$ confidence interval is produced by a procedure such that, over repeated sampling, a proportion $1-\alpha$ of the intervals contain the true fixed parameter.

- **Correct:** "The procedure that produced this interval captures the true mean 95% of the time."
- **Incorrect:** "There is a 95% probability that the true mean lies in this specific interval." (In the frequentist framework the parameter is fixed and the interval is random. A Bayesian credible interval supports the latter reading under a prior.)

#### Interval Formulas

| Parameter | Assumptions | Interval |
| --- | --- | --- |
| Mean, $\sigma$ known | Normal data or large $n$ | $\bar{x} \pm z_{1-\alpha/2}\,\sigma/\sqrt{n}$ |
| Mean, $\sigma$ unknown | Approximately normal data | $\bar{x} \pm t_{1-\alpha/2,\,n-1}\,s/\sqrt{n}$ |
| Standard deviation | Normal data (sensitive to non-normality) | $\left(\sqrt{\frac{(n-1)s^2}{\chi^2_{1-\alpha/2,\,n-1}}},\ \sqrt{\frac{(n-1)s^2}{\chi^2_{\alpha/2,\,n-1}}}\right)$ |
| Difference of means | Independent groups, unequal variances allowed | $(\bar{x}_1-\bar{x}_2) \pm t_{1-\alpha/2,\,\nu}\sqrt{\frac{s_1^2}{n_1}+\frac{s_2^2}{n_2}}$ |
| Proportion | Binary trials, independent | Wald, Wilson, or Clopper–Pearson (below) |

For the difference of means, the Welch–Satterthwaite degrees of freedom are:

$$\nu = \frac{\left(\frac{s_1^2}{n_1}+\frac{s_2^2}{n_2}\right)^2}{\frac{(s_1^2/n_1)^2}{n_1-1}+\frac{(s_2^2/n_2)^2}{n_2-1}}$$

#### Interval Width

Width shrinks with $1/\sqrt{n}$ and grows with variability and confidence level. Halving the interval width requires roughly four times the data.

#### Proportion Intervals (Success Rates)

For $k$ successes in $n$ trials, $\hat p = k/n$:

- **Wald:** $\hat p \pm z\sqrt{\hat p(1-\hat p)/n}$. Simple, but coverage can be poor for small $n$ or $\hat p$ near 0 or 1.
- **Wilson score:**

$$\frac{\hat p + \frac{z^2}{2n}}{1+\frac{z^2}{n}} \pm \frac{z}{1+\frac{z^2}{n}}\sqrt{\frac{\hat p(1-\hat p)}{n}+\frac{z^2}{4n^2}}$$

Better coverage; a good default.

- **Clopper–Pearson (exact):** lower bound is the $\alpha/2$ quantile of $\text{Beta}(k,\,n-k+1)$ and upper bound is the $1-\alpha/2$ quantile of $\text{Beta}(k+1,\,n-k)$. Guaranteed coverage of at least $1-\alpha$, but conservative (wider).

For safety-relevant rates (for example collision or failure probability), zero observed failures still has a nonzero upper bound. The "rule of three" gives an approximate 95% upper bound of $3/n$.

#### Bootstrap Intervals

When no convenient formula exists (medians, ratios, percentiles, custom metrics), resample the data with replacement $B$ times, recompute the statistic each time, and take percentiles of the resulting distribution (percentile bootstrap). The bootstrap assumes observations are exchangeable; for autocorrelated logs use a block bootstrap.

---

### Hypothesis Testing Framework

#### Procedure

1. State $H_0$ (default or "no effect" claim) and $H_1$ (alternative). Choose one- or two-sided form before seeing the data.
2. Choose the significance level $\alpha$, the tolerated probability of a Type I error.
3. Choose a test statistic $T$ whose distribution under $H_0$ is known.
4. Compute $T_{obs}$ and the **p-value**: the probability, assuming $H_0$ is true, of a statistic at least as extreme as observed. For a two-sided test: $p = P(|T| \ge |T_{obs}| \mid H_0)$.
5. Reject $H_0$ if $p \le \alpha$ (equivalently, if $T_{obs}$ lies in the critical region).
6. Report the estimate, CI, effect size, and decision in the context of the engineering requirement.

#### Error Types and Power

|  | $H_0$ true | $H_0$ false |
| --- | --- | --- |
| Reject $H_0$ | Type I error (false alarm), probability $\alpha$ | Correct: probability $1-\beta$ = **power** |
| Fail to reject $H_0$ | Correct | Type II error (missed detection), probability $\beta$ |

In fault detection terms: Type I is a false alarm, Type II is a missed fault. Lowering $\alpha$ without more data raises $\beta$.

#### Rejection Regions Illustrated

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 320" width="640" height="320" role="img" aria-label="Two-sided rejection regions on a standard normal reference distribution">
<text x="320" y="24" text-anchor="middle" font-family="sans-serif" font-size="16" font-weight="bold" fill="currentColor">Rejection Regions for a Two-Sided Test (svg_diagram)</text>
<polygon points="40.0,240 40.0,239.9 45.9,239.9 51.9,239.9 57.8,239.8 63.8,239.8 69.7,239.7 75.7,239.6 81.7,239.5 87.6,239.3 93.6,239.0 99.5,238.7 105.5,238.4 111.4,237.9 117.3,237.3 123.3,236.5 129.3,235.6 135.2,234.5 141.2,233.1 147.1,231.5 153.1,229.6 159.0,227.3 165.0,224.6 170.9,221.4 176.8,217.8 182.8,213.7 182.8,240" fill="#d9534f" fill-opacity="0.55" />
<polygon points="457.2,240 457.2,213.7 463.1,217.8 469.1,221.4 475.1,224.6 481.0,227.3 486.9,229.6 492.9,231.5 498.8,233.1 504.8,234.5 510.8,235.6 516.7,236.5 522.6,237.3 528.6,237.9 534.5,238.4 540.5,238.7 546.5,239.0 552.4,239.3 558.4,239.5 564.3,239.6 570.2,239.7 576.2,239.8 582.1,239.8 588.1,239.9 594.0,239.9 600.0,239.9 600.0,240" fill="#d9534f" fill-opacity="0.55" />
<polyline fill="none" stroke="currentColor" stroke-width="2" points="40.0,239.9 47.0,239.9 54.0,239.9 61.0,239.8 68.0,239.7 75.0,239.6 82.0,239.4 89.0,239.2 96.0,238.9 103.0,238.5 110.0,238.0 117.0,237.3 124.0,236.4 131.0,235.3 138.0,233.9 145.0,232.1 152.0,229.9 159.0,227.3 166.0,224.0 173.0,220.2 180.0,215.7 187.0,210.5 194.0,204.5 201.0,197.7 208.0,190.1 215.0,181.7 222.0,172.6 229.0,162.9 236.0,152.6 243.0,142.0 250.0,131.1 257.0,120.3 264.0,109.6 271.0,99.5 278.0,90.0 285.0,81.6 292.0,74.3 299.0,68.4 306.0,64.0 313.0,61.4 320.0,60.5 327.0,61.4 334.0,64.0 341.0,68.4 348.0,74.3 355.0,81.6 362.0,90.0 369.0,99.5 376.0,109.6 383.0,120.3 390.0,131.1 397.0,142.0 404.0,152.6 411.0,162.9 418.0,172.6 425.0,181.7 432.0,190.1 439.0,197.7 446.0,204.5 453.0,210.5 460.0,215.7 467.0,220.2 474.0,224.0 481.0,227.3 488.0,229.9 495.0,232.1 502.0,233.9 509.0,235.3 516.0,236.4 523.0,237.3 530.0,238.0 537.0,238.5 544.0,238.9 551.0,239.2 558.0,239.4 565.0,239.6 572.0,239.7 579.0,239.8 586.0,239.9 593.0,239.9 600.0,239.9" />
<line x1="40" y1="240" x2="600" y2="240" stroke="currentColor" stroke-width="1.5" />
<line x1="182.8" y1="240" x2="182.8" y2="205" stroke="currentColor" stroke-width="1" stroke-dasharray="4 3" />
<line x1="457.2" y1="240" x2="457.2" y2="205" stroke="currentColor" stroke-width="1" stroke-dasharray="4 3" />
<line x1="480.3" y1="240" x2="480.3" y2="120" stroke="#1f77b4" stroke-width="2" stroke-dasharray="6 3" />
<text x="182.8" y="258" text-anchor="middle" font-family="sans-serif" font-size="13" fill="currentColor">-1.96</text>
<text x="320" y="258" text-anchor="middle" font-family="sans-serif" font-size="13" fill="currentColor">0</text>
<text x="457.2" y="258" text-anchor="middle" font-family="sans-serif" font-size="13" fill="currentColor">+1.96</text>
<text x="480.3" y="112" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#1f77b4">example t_obs = 2.29</text>
<text x="320" y="150" text-anchor="middle" font-family="sans-serif" font-size="14" fill="currentColor">Fail to reject H0 (central 95% of null distribution)</text>
<text x="110" y="198" text-anchor="middle" font-family="sans-serif" font-size="13" fill="currentColor">Reject H0</text>
<text x="110" y="214" text-anchor="middle" font-family="sans-serif" font-size="13" fill="currentColor">area = alpha/2 = 0.025</text>
<text x="545" y="198" text-anchor="middle" font-family="sans-serif" font-size="13" fill="currentColor">Reject H0</text>
<text x="545" y="214" text-anchor="middle" font-family="sans-serif" font-size="13" fill="currentColor">area = alpha/2 = 0.025</text>
<text x="320" y="290" text-anchor="middle" font-family="sans-serif" font-size="13" fill="currentColor">Test statistic under H0 (standard normal reference)</text>
</svg>

The figure uses a standard normal reference with critical values $\pm 1.96$. A t-based test with 24 degrees of freedom uses $\pm 2.064$; the illustrated $t_{obs}=2.29$ lies in the rejection region under both.

#### Interpreting p-values

- The p-value is **not** the probability that $H_0$ is true, and not the probability the result occurred "by chance alone."
- A small p-value shows incompatibility of the data with $H_0$ under the model's assumptions; it says nothing about effect size or importance.
- "Fail to reject" is not "accept": absence of evidence is not evidence of equivalence (see equivalence testing below).
- Fixing $\alpha$ and the analysis plan in advance prevents inflated false-positive rates from optional stopping and outcome-dependent analysis choices.

---

### Duality Between Tests and Intervals

A two-sided test of $H_0:\theta=\theta_0$ at level $\alpha$ rejects exactly when $\theta_0$ lies outside the $(1-\alpha)$ CI (for tests and intervals built from the same pivot). This means:

- A CI displays *every* null value that would not be rejected, so it is strictly more informative than one p-value.
- For engineering specifications, check whether the CI lies entirely within the acceptable region rather than testing a single point.

---

### Catalog of Common Tests

| Question | Test | Statistic / distribution under $H_0$ | Notes |
| --- | --- | --- | --- |
| Mean vs. reference value | One-sample t | $t_{n-1}$ | Sensor bias vs. zero |
| Mean, known $\sigma$ | z-test | $N(0,1)$ | Rare in practice |
| Two independent means | Welch t | $t_\nu$ | Default over pooled t |
| Before/after on same units | Paired t | $t_{n-1}$ on differences | Calibration before/after |
| Variance vs. spec | Chi-square variance test | $\chi^2_{n-1}$ | Sensitive to non-normality |
| Proportion vs. target | Exact binomial (or z-test, large $n$) | $\text{Bin}(n,p_0)$ | Grasp success |
| Two proportions | Two-proportion z / Fisher exact | $N(0,1)$ / hypergeometric | A/B success rates |
| Categorical fit/independence | Chi-square | $\chi^2_{df}$ | Failure-mode distributions |
| Non-normal two-sample | Mann–Whitney U | rank-based | Compares distributions; not strictly means |
| Distribution shape | Kolmogorov–Smirnov | KS distribution | Residual gaussianity checks |
| Estimator consistency | NIS/NEES chi-square | $\chi^2_m$ | Kalman filter validation |

The chi-square variance test statistic is:

$$\chi^2 = \frac{(n-1)s^2}{\sigma_0^2}$$

#### Assumptions and Diagnostics

- **Independence:** violated by autocorrelated sensor streams. For an AR(1) process with lag-1 correlation $\rho$, the effective sample size for the mean is approximately $n_{eff} \approx n\,\frac{1-\rho}{1+\rho}$. Using $n$ instead of $n_{eff}$ makes intervals too narrow and tests too liberal. [Inference: whether AR(1) is an adequate model depends on the sensor, sampling rate, and plant dynamics.]
- **Normality:** check with Q–Q plots; heavy tails and outliers (e.g., LiDAR dropouts) affect variance-based procedures most.
- **Homogeneity of variance:** use Welch's version to avoid assuming it.
- **Stationarity:** if the process drifts during data collection, fixed-sample tests answer the wrong question; use change-detection methods.

---

### Effect Size and Practical Significance

With large enough $n$, trivially small differences become "significant." Always accompany tests with an effect size and judge it against engineering tolerances. Cohen's $d$ for two groups:

$$d = \frac{\bar{x}_1-\bar{x}_2}{s_p},\qquad s_p=\sqrt{\frac{(n_1-1)s_1^2+(n_2-1)s_2^2}{n_1+n_2-2}}$$



---

### Power and Sample Size

For a two-sided two-sample comparison of means with common standard deviation $\sigma$, detectable difference $\Delta$, significance $\alpha$, and power $1-\beta$, the normal-approximation sample size per group is:

$$n \approx 2\left(\frac{(z_{1-\alpha/2}+z_{1-\beta})\,\sigma}{\Delta}\right)^2$$

Power for a given $n$ and true difference $\delta$:

$$1-\beta = \Phi\!\left(\frac{\delta}{\sigma\sqrt{2/n}}-z_{1-\alpha/2}\right)+\Phi\!\left(-\frac{\delta}{\sigma\sqrt{2/n}}-z_{1-\alpha/2}\right)$$

Plan trial counts *before* running physical experiments. Robot hardware trials are expensive, so an underpowered study wastes resources and produces inconclusive results.

---

### Equivalence and Non-Inferiority Testing

A non-significant difference does not show two controllers are equivalent. **Two One-Sided Tests (TOST)** reverse the burden of proof: with equivalence margin $\Delta$, test $H_{01}: \mu_1-\mu_2 \le -\Delta$ and $H_{02}: \mu_1-\mu_2 \ge \Delta$. Equivalence is concluded at level $\alpha$ only if both are rejected, i.e., $p_{TOST}=\max(p_1,p_2)\le\alpha$. This is equivalent to requiring the $(1-2\alpha)$ CI (for example, 90% for $\alpha=0.05$) to lie inside $(-\Delta,\Delta)$. The margin $\Delta$ must come from an engineering requirement, not from the data.

---

### Multiple Comparisons

Testing $m$ hypotheses (per joint, per sensor channel, per scenario) inflates the chance of at least one false positive to $1-(1-\alpha)^m$ for independent tests.

| Method | Controls | Adjusted rule |
| --- | --- | --- |
| Bonferroni | Family-wise error rate (FWER) | $p_i' = \min(m\,p_i,\,1)$ |
| Holm | FWER (uniformly more powerful than Bonferroni) | Sort $p_{(1)}\le\dots\le p_{(m)}$; $p'_{(i)}=\max_{j\le i}\min\big((m-j+1)\,p_{(j)},1\big)$ |
| Benjamini–Hochberg (BH) | False discovery rate (FDR) | $p'_{(i)}=\min_{j\ge i}\min\big(\tfrac{m}{j}\,p_{(j)},1\big)$ |

Use FWER control when any false positive is costly (safety release gates); use FDR when screening many channels and follow-up is cheap.

---

### Sequential Testing for Monitoring

Repeatedly applying a fixed-sample test to a growing data stream inflates Type I error. Sequential procedures are designed for streaming decisions.

#### Sequential Probability Ratio Test (SPRT)

For observations $x_i$ and simple hypotheses $H_0$ vs. $H_1$, accumulate the log-likelihood ratio $\Lambda_n=\sum_i \ln\frac{f_1(x_i)}{f_0(x_i)}$ and stop when it crosses a threshold:

- Accept $H_1$ if $\Lambda_n \ge A=\ln\frac{1-\beta}{\alpha}$
- Accept $H_0$ if $\Lambda_n \le B=\ln\frac{\beta}{1-\alpha}$
- Otherwise continue sampling

For a Gaussian mean shift from $\mu_0$ to $\mu_1$ with known $\sigma$, each increment is:

$$\Delta\Lambda_i=\frac{\mu_1-\mu_0}{\sigma^2}\left(x_i-\frac{\mu_0+\mu_1}{2}\right)$$

#### CUSUM for Drift Detection

The one-sided CUSUM statistic accumulates standardized deviations above a reference value $k$ and alarms when it exceeds $h$:

$$S_t=\max\!\big(0,\ S_{t-1}+z_t-k\big),\qquad z_t=\frac{x_t-\mu_0}{\sigma}$$

Alarm when $S_t>h$. A common design sets $k$ to half the shift size (in $\sigma$ units) that should be detected quickly; $h$ trades false-alarm rate against detection delay and is normally tuned via simulation.

---

### Consistency Tests for State Estimators

For a Kalman filter with innovation $\nu_k$ and innovation covariance $S_k$ (dimension $m$), the **normalized innovation squared** (NIS) is:

$$\epsilon_k=\nu_k^\top S_k^{-1}\nu_k$$

If the filter model is correct, $\epsilon_k\sim\chi^2_m$. Two uses:

1. **Consistency test:** over $N$ independent runs or steps, $N\bar\epsilon\sim\chi^2_{Nm}$; check that $\bar\epsilon$ falls in the two-sided acceptance region. An average above the region suggests underestimated noise or model mismatch; below suggests overestimated noise.
2. **Measurement gating:** reject a measurement as an outlier if $\epsilon_k>\chi^2_{m,\,1-\alpha_g}$ (for example a 99% gate).

---

### Architecture: Statistical Validation Workflow

```mermaid
flowchart TD
    A["Define question and metric"] --> B{"Outcome type?"}
    B -->|"Continuous"| C{"How many groups?"}
    B -->|"Binary success or failure"| D{"Small n or rate near 0 or 1?"}
    B -->|"Counts or categories"| E["Chi-square goodness of fit or independence"]
    C -->|"One sample vs spec"| F["One-sample t-test and t interval"]
    C -->|"Two independent"| G{"Approximately normal?"}
    C -->|"Paired on same units"| H["Paired t-test or Wilcoxon signed-rank"]
    G -->|"Yes"| I["Welch t-test and CI"]
    G -->|"No or heavy tails"| J["Mann-Whitney or bootstrap CI"]
    D -->|"Yes"| K["Clopper-Pearson or Wilson plus exact binomial"]
    D -->|"No"| L["Wilson interval plus z-test for proportions"]
    E --> M["Check assumptions, multiplicity, power"]
    F --> M
    H --> M
    I --> M
    J --> M
    K --> M
    L --> M
    M --> N["Report estimate, CI, effect size, p-value"]
```

```mermaid
flowchart LR
    S["Sensors and telemetry logs"] --> P["Preprocess: window, detrend, decorrelate"]
    P --> E["Estimators: mean, variance, CI"]
    E --> D["Detectors: SPRT, CUSUM, NIS test"]
    D --> R{"Decision"}
    R -->|"Nominal"| C["Continue operation"]
    R -->|"Alarm"| Q["Supervisor: safe-stop or recalibrate"]
    T["Offline trials"] --> H["Test harness: power plan, TOST, Welch, multiplicity"]
    H --> G["Release gate report"]
```

---

### Worked Examples

All snippets below share one random generator and are meant to be run **in order in the same session**. Random draws depend on the NumPy version and call order, so exact numbers may differ across versions. The outputs shown were produced with NumPy 2.4.4 and SciPy 1.17.1.

#### Example 1: Repeatability of an Arm's Positional Error

Simulated positional errors (mm) for 25 repetitions. Questions: is there a bias, and is the standard deviation within a 0.15 mm specification?

```python
import numpy as np
from scipy import stats

rng = np.random.default_rng(42)

err = rng.normal(loc=0.05, scale=0.12, size=25)   # simulated: true bias 0.05 mm, sd 0.12 mm
n = err.size
xbar, s = err.mean(), err.std(ddof=1)
se = s / np.sqrt(n)
alpha = 0.05
tcrit = stats.t.ppf(1 - alpha / 2, df=n - 1)
ci_mean = (xbar - tcrit * se, xbar + tcrit * se)
t_stat, p_val = stats.ttest_1samp(err, popmean=0.0)

chi_lo = stats.chi2.ppf(alpha / 2, n - 1)
chi_hi = stats.chi2.ppf(1 - alpha / 2, n - 1)
ci_sigma = (np.sqrt((n - 1) * s**2 / chi_hi), np.sqrt((n - 1) * s**2 / chi_lo))

# H0: sigma >= 0.15  vs  H1: sigma < 0.15  (lower-tail test)
sigma0 = 0.15
chi_stat = (n - 1) * s**2 / sigma0**2
p_var = stats.chi2.cdf(chi_stat, n - 1)

print("n=%d mean=%.4f sd=%.4f se=%.4f" % (n, xbar, s, se))
print("t crit = %.4f" % tcrit)
print("95%% CI mean = (%.4f, %.4f)" % ci_mean)
print("t = %.4f, p = %.4f" % (t_stat, p_val))
print("95%% CI sigma = (%.4f, %.4f)" % ci_sigma)
print("chi2 = %.3f, one-sided p (sigma<0.15) = %.4f" % (chi_stat, p_var))
```

**Output**

```text
n=25 mean=0.0458 sd=0.0997 se=0.0199
t crit = 2.0639
95% CI mean = (0.0046, 0.0869)
t = 2.2938, p = 0.0309
95% CI sigma = (0.0779, 0.1387)
chi2 = 10.609, one-sided p (sigma<0.15) = 0.0085
```

Interpretation: the 95% CI for the mean excludes 0, matching $p=0.031<0.05$ (test–interval duality), so a small positive bias is detectable. The upper bound of the standard deviation interval (0.139 mm) is below 0.15 mm, and the one-sided variance test agrees ($p=0.0085$). Whether a bias of roughly 0.005–0.087 mm matters is an engineering judgment against the tolerance, not a statistical one.

#### Example 2: Grasp Success Rate

46 successful grasps out of 50. Compare interval methods and test whether the true rate exceeds 0.85.

```python
k, N = 46, 50
phat = k / N
z = stats.norm.ppf(1 - alpha / 2)
wald = (phat - z * np.sqrt(phat * (1 - phat) / N), phat + z * np.sqrt(phat * (1 - phat) / N))
center = (phat + z**2 / (2 * N)) / (1 + z**2 / N)
half = z * np.sqrt(phat * (1 - phat) / N + z**2 / (4 * N**2)) / (1 + z**2 / N)
wilson = (center - half, center + half)
cp = (stats.beta.ppf(alpha / 2, k, N - k + 1), stats.beta.ppf(1 - alpha / 2, k + 1, N - k))
bt = stats.binomtest(k, N, p=0.85, alternative="greater")
print("phat=%.3f" % phat)
print("Wald   = (%.4f, %.4f)" % wald)
print("Wilson = (%.4f, %.4f)" % wilson)
print("Clopper-Pearson = (%.4f, %.4f)" % cp)
print("Exact binomial H0:p<=0.85 vs H1:p>0.85 p = %.4f" % bt.pvalue)
```

**Output**

```text
phat=0.920
Wald   = (0.8448, 0.9952)
Wilson = (0.8116, 0.9685)
Clopper-Pearson = (0.8077, 0.9778)
Exact binomial H0:p<=0.85 vs H1:p>0.85 p = 0.1121
```

Interpretation: the Wald interval is the narrowest and its upper bound is close to 1, a symptom of poor small-sample coverage near the boundary. Wilson and Clopper–Pearson agree on a lower bound near 0.81, which is below 0.85. Consistent with that, the exact test does not reject $p\le0.85$ ($p=0.112$): 50 trials are not enough to claim a rate above 85%.

#### Example 3: Comparing Two Controllers

Settling times (s) for controller A (30 runs) and controller B (35 runs), with a Welch test, effect size, bootstrap CI for the difference in medians, and a rank-based test.

```python
a = rng.normal(1.20, 0.15, size=30)   # controller A
b = rng.normal(1.08, 0.25, size=35)   # controller B
w = stats.ttest_ind(a, b, equal_var=False)
va, vb = a.var(ddof=1) / a.size, b.var(ddof=1) / b.size
diff = a.mean() - b.mean()
df = (va + vb) ** 2 / (va**2 / (a.size - 1) + vb**2 / (b.size - 1))
tc = stats.t.ppf(0.975, df)
ci_diff = (diff - tc * np.sqrt(va + vb), diff + tc * np.sqrt(va + vb))
sp = np.sqrt(((a.size - 1) * a.var(ddof=1) + (b.size - 1) * b.var(ddof=1)) / (a.size + b.size - 2))
d = diff / sp
print("mean A=%.4f mean B=%.4f diff=%.4f" % (a.mean(), b.mean(), diff))
print("Welch t=%.4f p=%.4f df=%.2f" % (w.statistic, w.pvalue, df))
print("95%% CI diff = (%.4f, %.4f)" % ci_diff)
print("Cohen d = %.3f" % d)

boots = np.empty(10000)
for i in range(boots.size):
    boots[i] = np.median(rng.choice(a, a.size)) - np.median(rng.choice(b, b.size))
print("Bootstrap 95%% CI median diff = (%.4f, %.4f)" % tuple(np.percentile(boots, [2.5, 97.5])))
mw = stats.mannwhitneyu(a, b, alternative="two-sided")
print("Mann-Whitney U=%.1f p=%.4f" % (mw.statistic, mw.pvalue))
```

**Output**

```text
mean A=1.2206 mean B=1.0631 diff=0.1575
Welch t=4.2886 p=0.0001 df=56.38
95% CI diff = (0.0839, 0.2310)
Cohen d = 1.028
Bootstrap 95% CI median diff = (0.0390, 0.2686)
Mann-Whitney U=806.0 p=0.0002
```

Interpretation: B settles faster by about 0.16 s on average, with a large standardized effect ($d\approx1.03$). The parametric, bootstrap, and rank-based analyses agree in direction. The bootstrap interval is wider than the Welch interval because it targets the median difference and uses only resampling variability.

#### Example 4: Equivalence (TOST) with Margin ±0.10 s

Continuing from Example 3, test whether the two controllers' mean settling times are equivalent within ±0.10 s.

```python
delta = 0.10
se_d = np.sqrt(va + vb)
t_lo = (diff + delta) / se_d
t_hi = (diff - delta) / se_d
p_lo = 1 - stats.t.cdf(t_lo, df)
p_hi = stats.t.cdf(t_hi, df)
print("TOST p_lower=%.4f p_upper=%.4f -> p_TOST=%.4f" % (p_lo, p_hi, max(p_lo, p_hi)))
tc90 = stats.t.ppf(0.95, df)
print("90%% CI diff = (%.4f, %.4f)" % (diff - tc90 * se_d, diff + tc90 * se_d))
```

**Output**

```text
TOST p_lower=0.0000 p_upper=0.9385 -> p_TOST=0.9385
90% CI diff = (0.0961, 0.2189)
```

Interpretation: equivalence is **not** established. The 90% CI extends far above +0.10 s, and $p_{TOST}=0.94$. The two controllers differ by more than the tolerated margin.

#### Example 5: Sample Size and Power

Detect a 0.10 s difference with $\sigma=0.20$ s at $\alpha=0.05$ and 80% power.

```python
sigma, delta_true = 0.20, 0.10
za, zb = stats.norm.ppf(0.975), stats.norm.ppf(0.80)
n_req = 2 * ((za + zb) * sigma / delta_true) ** 2
print("Required n per group (80%% power) = %.1f -> %d" % (n_req, int(np.ceil(n_req))))
ncp = delta_true / (sigma * np.sqrt(2 / 30))
power30 = 1 - stats.norm.cdf(za - ncp) + stats.norm.cdf(-za - ncp)
print("Power with n=30/group = %.3f" % power30)
```

**Output**

```text
Required n per group (80% power) = 62.8 -> 63
Power with n=30/group = 0.491
```

With 30 runs per group the study would detect this difference less than half the time. About 63 runs per group are needed (normal approximation; a t-based calculation gives a slightly larger number).

#### Example 6: Multiple Testing Across Six Joints

```python
pvals = np.array([0.001, 0.012, 0.021, 0.038, 0.20, 0.74])
m = pvals.size
bonf = np.minimum(pvals * m, 1)
order = np.argsort(pvals)
holm = np.empty(m); running = 0
for rank, idx in enumerate(order):
    running = max(running, (m - rank) * pvals[idx])
    holm[idx] = min(running, 1)
bh = np.empty(m); prev = 1.0
for rank in range(m - 1, -1, -1):
    idx = order[rank]
    prev = min(prev, pvals[idx] * m / (rank + 1))
    bh[idx] = prev
print("raw  ", np.round(pvals, 4))
print("bonf ", np.round(bonf, 4))
print("holm ", np.round(holm, 4))
print("bh   ", np.round(bh, 4))
```

**Output**

```text
raw   [0.001 0.012 0.021 0.038 0.2   0.74 ]
bonf  [0.006 0.072 0.126 0.228 1.    1.   ]
holm  [0.006 0.06  0.084 0.114 0.4   0.74 ]
bh    [0.006 0.036 0.042 0.057 0.24  0.74 ]
```

At $\alpha=0.05$, Bonferroni and Holm retain only joint 1, while BH (FDR control) retains joints 1–3. The choice of error criterion changes the conclusion, so specify it before analysis.

#### Example 7: Kalman Filter Consistency (NIS)

```python
dim = 3
nis = rng.chisquare(dim, size=100) * 1.0
avg_nis = nis.mean()
lo = stats.chi2.ppf(0.025, 100 * dim) / 100
hi = stats.chi2.ppf(0.975, 100 * dim) / 100
print("Avg NIS = %.4f, 95%% acceptance region = (%.4f, %.4f)" % (avg_nis, lo, hi))
gate = stats.chi2.ppf(0.99, dim)
print("99%% gate for dim=3: %.4f" % gate)
nis_bad = rng.chisquare(dim, size=100) * 1.6   # simulates innovation covariance underestimated by 1.6x
print("Avg NIS (inflated noise) = %.4f -> inconsistent: %s" % (nis_bad.mean(), nis_bad.mean() > hi))
```

**Output**

```text
Avg NIS = 3.4482, 95% acceptance region = (2.5391, 3.4987)
99% gate for dim=3: 11.3449
Avg NIS (inflated noise) = 4.1299 -> inconsistent: True
```

The consistent filter's average NIS sits inside the acceptance region (near its upper edge, which is plausible by chance). The mis-tuned filter falls above it, indicating optimistic covariance.

#### Example 8: SPRT and CUSUM for Fault and Drift Detection

```python
def sprt(x, mu0, mu1, sigma, alpha=0.01, beta=0.05):
    A = np.log((1 - beta) / alpha)
    B = np.log(beta / (1 - alpha))
    llr = 0.0
    for i, xi in enumerate(x, 1):
        llr += (mu1 - mu0) * (xi - (mu0 + mu1) / 2) / sigma**2
        if llr >= A:
            return i, "accept H1 (fault)", llr, A, B
        if llr <= B:
            return i, "accept H0 (nominal)", llr, A, B
    return len(x), "continue", llr, A, B

healthy = rng.normal(0.0, 1.0, 200)
faulty = rng.normal(0.8, 1.0, 200)
print("SPRT healthy:", sprt(healthy, 0.0, 0.8, 1.0)[:2])
r = sprt(faulty, 0.0, 0.8, 1.0)
print("SPRT faulty: n=%d decision=%s LLR=%.3f A=%.3f B=%.3f" % r)
```

**Output**

```text
SPRT healthy: (10, 'accept H0 (nominal)')
SPRT faulty: n=5 decision=accept H1 (fault) LLR=4.969 A=4.554 B=-2.986
```

The SPRT reaches a decision after very few samples because the hypotheses are simple and well separated. Real faults are rarely this clean, so thresholds and shift sizes should be validated by simulation on representative data.

The CUSUM example below uses its own generator (`default_rng(7)`), independent of the shared one above.

```python
def cusum(x, mu0, sigma, k=0.5, h=5.0):
    s = 0.0
    for t, xt in enumerate(x, 1):
        z = (xt - mu0) / sigma
        s = max(0.0, s + z - k)
        if s > h:
            return t, s
    return None, s

rng2 = np.random.default_rng(7)
nominal = rng2.normal(0.0, 1.0, 300)
drift = np.concatenate([rng2.normal(0.0, 1.0, 100), rng2.normal(1.0, 1.0, 200)])
print("nominal:", cusum(nominal, 0.0, 1.0))
print("drift  :", cusum(drift, 0.0, 1.0), "(true change at sample 101)")
```

**Output**

```text
nominal: (None, 0.0)
drift  : (109, np.float64(5.055085953389209))
```

No alarm on the nominal stream, and an alarm 8 samples after the 1σ mean shift begins. The exact detection delay varies with the random draw.

#### Example 9: Why the t Interval Matters at Small n

Coverage simulation: 20,000 samples of size 10 from $N(5,2^2)$, with nominal 95% intervals.

```python
cover_t, cover_z, trials = 0, 0, 20000
for _ in range(trials):
    x = rng.normal(5, 2, 10)
    m_, s_ = x.mean(), x.std(ddof=1)
    tcv = stats.t.ppf(0.975, 9)
    cover_t += (m_ - tcv * s_ / np.sqrt(10) <= 5 <= m_ + tcv * s_ / np.sqrt(10))
    cover_z += (m_ - 1.96 * s_ / np.sqrt(10) <= 5 <= m_ + 1.96 * s_ / np.sqrt(10))
print("Coverage n=10: t-interval=%.4f, z-interval=%.4f" % (cover_t / trials, cover_z / trials))
```

**Output**

```text
Coverage n=10: t-interval=0.9516, z-interval=0.9177
```

The t interval achieves close to nominal coverage; substituting $s$ into the z interval undercovers by about 3 percentage points at $n=10$.

---

### Common Pitfalls

- **Treating autocorrelated samples as independent**, giving overconfident intervals. Use effective sample size, batch means, or block bootstrap.
- **Optional stopping:** repeatedly checking p-values during data collection and stopping when significant. Use sequential designs instead.
- **Interpreting non-significance as equivalence.** Use TOST or a CI compared against tolerance.
- **Reusing test data for tuning.** Choosing controller gains on a dataset and then testing on the same dataset invalidates the nominal error rates.
- **Ignoring multiplicity** across channels, joints, scenarios, or metrics.
- **Applying Wald intervals to extreme proportions** or tiny sample sizes.
- **Confusing statistical and practical significance**, or reporting p-values without effect sizes and intervals.
- **Pseudo-replication:** repeated measurements on the same physical unit are not independent evidence about the population of units.
- **Assuming normality for variance inference.** The chi-square variance interval and test are especially sensitive to heavy tails.

---

**Conclusion**

Confidence intervals and hypothesis tests convert noisy, finite measurements into quantified, auditable engineering decisions. Intervals express what values of a parameter the data support; tests calibrate the risk of false alarms and missed detections. In robotics and automation the practical work lies in choosing procedures that match the data-generating reality (autocorrelation, heavy tails, small samples, streaming decisions) and in tying statistical thresholds to physical tolerances.

**Related Topics**

- Bayesian credible intervals and posterior decision rules
- Bootstrap variants: block, parametric, and BCa intervals
- Maximum likelihood estimation and Fisher information (Cramér–Rao bound)
- Bayesian A/B testing and Bayesian sequential design
- Statistical process control charts (EWMA, Shewhart)
- Generalized likelihood ratio tests for change detection
- Kalman filter consistency: NEES, NIS, and chi-square gating in data association
- Design of experiments (factorial designs, blocking) for hardware trials
- Reliability estimation: Weibull models and confidence bounds on failure rates
- Robust statistics for outlier-contaminated sensor data
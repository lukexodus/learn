## Standard Error and Confidence Intervals


### Overview

A sample statistic such as a mean or proportion is an *estimate* of a population parameter, and a different random sample would give a different estimate. The **standard error (SE)** quantifies how much an estimate is expected to vary from sample to sample. A **confidence interval (CI)** turns an estimate and its standard error into a range of parameter values that are compatible with the data, at a stated confidence level. Together they express the precision of a measurement, which is central to reporting biological results honestly.

**Key Points**

- The **standard error** is the standard deviation of the *sampling distribution* of an estimator. It describes the precision of an estimate, not the spread of individual observations.
- For a sample mean, $SE=s/\sqrt{n}$. Precision improves with the square root of the sample size: halving the SE requires four times as many independent observations.
- **Standard deviation (SD)** describes variability among individuals, and it does not shrink systematically as $n$ grows. **SE** describes uncertainty in an estimate, and it does shrink as $n$ grows.
- A **95% confidence interval** is produced by a procedure that, over many repeated samples, captures the true parameter in about 95% of them. It is not a statement that the parameter has a 95% probability of lying in one particular computed interval, and it is not a range containing 95% of the data.
- The general form is $\text{estimate}\pm(\text{critical value})\times SE$. With small samples from an approximately normal population, the critical value comes from the **t distribution**, not the normal distribution.
- Interval width reflects variability, sample size, and confidence level. A CI quantifies random error only and does not correct bias, confounding, or measurement error.
- Proportions, ratios, correlations, and skewed data need specialized intervals (Wilson, log-scale, Fisher $z$, bootstrap).
- Non-independent observations (pseudoreplication, clustering) make naive SEs too small and CIs too narrow.
- Always report $n$, the estimate, and what any error bar represents.

### Sampling Variability and the Sampling Distribution

Refresher of the underlying vocabulary:

| Term | Meaning |
| --- | --- |
| Parameter | A fixed but usually unknown population quantity, such as the population mean $\mu$ |
| Statistic | A quantity computed from a sample, such as the sample mean $\bar{x}$ |
| Estimator | The rule (formula) that produces the statistic; the value it produces is the *estimate* |
| Sampling distribution | The distribution of an estimator over all possible random samples of size $n$ from the population |
| Unbiased estimator | An estimator whose average over repeated samples equals the parameter |

The **Central Limit Theorem (CLT)** states that, for independent observations from a population with finite variance, the sampling distribution of the sample mean approaches a normal distribution as $n$ increases, regardless of the shape of the population distribution. How large $n$ must be depends on how skewed or heavy-tailed the population is. Strongly skewed data may need dozens or hundreds of observations.

For a mean, the sampling distribution is centered at $\mu$ with spread $\sigma/\sqrt{n}$:

$$\bar{X}\ \approx\ \mathrm{Normal}\!\left(\mu,\ \frac{\sigma^2}{n}\right)$$

### Standard Error

#### Definition

The standard error of an estimator $\hat{\theta}$ is the standard deviation of its sampling distribution:

$$SE(\hat{\theta})=\sqrt{\operatorname{Var}(\hat{\theta})}$$

In practice, the true value depends on unknown population quantities, so the "standard error" reported by software is nearly always an *estimated* standard error, obtained by substituting sample estimates.

#### Standard Error of the Mean

For $n$ independent observations with common variance $\sigma^2$, the variance of the sample mean is $\sigma^2/n$, so:

$$SE_{\bar{x}}=\frac{\sigma}{\sqrt{n}}\quad\text{(known }\sigma\text{)},\qquad \widehat{SE}_{\bar{x}}=\frac{s}{\sqrt{n}}\quad\text{(estimated)}$$

where $s$ is the sample standard deviation with the $n-1$ divisor. The abbreviation SEM (standard error of the mean) is also common.

**Precision as a function of sample size** (illustration with $\sigma=10$):

| $n$ | $SE=\sigma/\sqrt{n}$ |
| --- | --- |
| 4 | 5.00 |
| 16 | 2.50 |
| 25 | 2.00 |
| 100 | 1.00 |
| 400 | 0.50 |
| 10,000 | 0.10 |

Each fourfold increase in $n$ halves the SE, so there are diminishing returns. Reducing the SE tenfold requires a hundredfold increase in $n$.

#### Standard Deviation Versus Standard Error

| Feature | Standard deviation (SD) | Standard error (SE) |
| --- | --- | --- |
| Describes | Spread of individual observations | Uncertainty of an estimate (such as the mean) |
| Formula (mean) | $s=\sqrt{\frac{1}{n-1}\sum(x_i-\bar{x})^2}$ | $s/\sqrt{n}$ |
| Effect of larger $n$ | Estimated more precisely, but no systematic change | Shrinks in proportion to $1/\sqrt{n}$ |
| Use | Describing variability in the sample or population | Constructing CIs and tests; quantifying precision |
| Always smaller than the other? | Larger than SE of the mean when $n>1$ | Smaller than SD when $n>1$ |

Reporting SE in place of SD to describe a sample makes the data look less variable than they are.

#### Finite Population Correction

When sampling without replacement from a small finite population of size $N$, and the sample is a substantial fraction of it, the SE is reduced by a correction factor:

$$SE_{\bar{x}}=\frac{\sigma}{\sqrt{n}}\sqrt{\frac{N-n}{N-1}}$$

The correction matters only when $n/N$ exceeds about 5 to 10%, as in sampling a large proportion of a small captive colony or a small isolated population. It is negligible for most biological sampling.

#### Standard Errors of Other Statistics

| Statistic | Estimated SE | Notes |
| --- | --- | --- |
| Mean | $s/\sqrt{n}$ | Independent observations |
| Proportion $\hat{p}$ | $\sqrt{\hat{p}(1-\hat{p})/n}$ | Unreliable near 0 or 1, or when $n$ is small |
| Difference of two independent means | $\sqrt{s_1^2/n_1+s_2^2/n_2}$ | Unpooled (Welch) form |
| Mean of paired differences | $s_d/\sqrt{n}$ | $s_d$ is the SD of the within-pair differences |
| Difference of two proportions | $\sqrt{\hat{p}_1(1-\hat{p}_1)/n_1+\hat{p}_2(1-\hat{p}_2)/n_2}$ | Independent groups |
| Standard deviation | $\approx s/\sqrt{2(n-1)}$ | Approximation for approximately normal data |
| Median | $\approx 1.2533\,\sigma/\sqrt{n}$ | Normal data; about 25% larger than the SE of the mean |
| Regression slope | $s_e/\sqrt{\sum(x_i-\bar{x})^2}$ | $s_e=\sqrt{SSE/(n-2)}$ is the residual standard error |
| Log odds ratio from a 2×2 table | $\sqrt{1/a+1/b+1/c+1/d}$ | Cell counts $a,b,c,d$ |
| Fisher-transformed correlation | $1/\sqrt{n-3}$ | Applied to $z=\operatorname{arctanh}(r)$ |
| Poisson rate estimate (count $k$) | $\sqrt{k}$ for the count | Approximation for moderate to large counts |

The factor $1.2533=\sqrt{\pi/2}$ for the median shows that, for normal data, the mean is the more precise estimator of the center. For heavy-tailed data the situation can reverse.

#### The Delta Method

For a smooth function $g$ of an estimator, a first-order approximation gives:

$$SE\big(g(\hat{\theta})\big)\approx \lvert g'(\hat{\theta})\rvert\,SE(\hat{\theta})$$

For example, $SE(\ln\bar{x})\approx SE_{\bar{x}}/\bar{x}$, which is why intervals for fold changes and ratios are usually built on the log scale.

#### Dependence and Effective Sample Size

The formula $\sigma/\sqrt{n}$ assumes independent observations. If observations are positively correlated, the true SE is larger than the naive value.

- **Pseudoreplication:** treating repeated measurements of one experimental unit (cells from one dish, readings from one animal) as independent biological replicates.
- **Clustered data:** for clusters of size $m$ with intraclass correlation $\rho$, the variance inflation (design effect) is approximately:

$$DEFF=1+(m-1)\rho,\qquad n_{\text{eff}}=\frac{n}{DEFF}$$

**Example**

With 10 animals per litter ($m=10$), $\rho=0.2$, and $n=100$ animals in total, $DEFF=1+9(0.2)=2.8$ and $n_{\text{eff}}\approx 35.7$. The data carry only about as much information about the mean as 36 independent animals. Appropriate remedies are to analyze litter-level means, use mixed-effects models, or use cluster-robust standard errors.

#### Simulating a Sampling Distribution

```python
import numpy as np

rng = np.random.default_rng(7)
mu, sigma, reps = 50.0, 10.0, 20000

for n in (5, 20, 80, 320):
    means = rng.normal(mu, sigma, size=(reps, n)).mean(axis=1)
    empirical_se = means.std(ddof=1)
    theoretical_se = sigma / np.sqrt(n)
    print(f"n={n:4d}  empirical SE={empirical_se:.2f}  theoretical SE={theoretical_se:.2f}")
```

The theoretical column is exactly $4.47,\ 2.24,\ 1.12,\ 0.56$. The empirical column depends on the random seed, but with 20,000 replicates it typically agrees with the theoretical values to within about 1%. The standard deviation of the simulated sample means *is* the standard error, which makes the definition concrete.

### Confidence Intervals

#### Definition and Construction

A confidence interval for a parameter $\theta$ is an interval $[L,U]$, computed from the data by a procedure with the property:

$$P\big(L(X)\le\theta\le U(X)\big)=1-\alpha$$

where the probability refers to the *random sample* $X$ (and hence the random endpoints), with $\theta$ held fixed. The quantity $1-\alpha$ is the **confidence level** (commonly 0.95).

The standard construction uses a **pivotal quantity**, a function of the data and the parameter whose distribution does not depend on unknown parameters. For a mean from normal data:

$$T=\frac{\bar{X}-\mu}{S/\sqrt{n}}\ \sim\ t_{n-1}$$

Rearranging $P(-t^*\le T\le t^*)=1-\alpha$ gives the interval:

$$\boxed{\ \bar{x}\ \pm\ t^*_{\alpha/2,\,n-1}\,\frac{s}{\sqrt{n}}\ }$$

The general template for estimators that are approximately normal is:

$$\hat{\theta}\ \pm\ c\cdot\widehat{SE}(\hat{\theta})$$

where $c$ is a critical value from the normal or $t$ distribution chosen to give the desired coverage.

#### Interpretation: Repeated Sampling

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 430" width="760" height="430" font-family="Arial, Helvetica, sans-serif">
<rect width="760" height="430" fill="#ffffff" />
<text x="380" y="26" text-anchor="middle" font-size="17" font-weight="bold" fill="#1b1b1b">Repeated 95% Confidence Intervals Around a Fixed Mean (svg_diagram)</text>

<text x="380" y="50" text-anchor="middle" font-size="13" fill="`#1b1b1b`">True mean μ (fixed, unknown)</text>

<line x1="380" y1="56" x2="380" y2="345" stroke="`#333333`" stroke-width="2" stroke-dasharray="6,4" />

<text x="200" y="70" text-anchor="end" font-size="12" fill="`#1b1b1b`">Sample 1</text>

<line x1="305" y1="66" x2="415" y2="66" stroke="`#2b6cb0`" stroke-width="2.5" />

<line x1="305" y1="60" x2="305" y2="72" stroke="`#2b6cb0`" stroke-width="2.5" />

<line x1="415" y1="60" x2="415" y2="72" stroke="`#2b6cb0`" stroke-width="2.5" />

<circle cx="360" cy="66" r="3.5" fill="`#2b6cb0`" />

<line x1="355" y1="90" x2="455" y2="90" stroke="#2b6cb0" stroke-width="2.5" />
<line x1="355" y1="84" x2="355" y2="96" stroke="#2b6cb0" stroke-width="2.5" />
<line x1="455" y1="84" x2="455" y2="96" stroke="#2b6cb0" stroke-width="2.5" />
<circle cx="405" cy="90" r="3.5" fill="#2b6cb0" />
<line x1="295" y1="114" x2="385" y2="114" stroke="#2b6cb0" stroke-width="2.5" />
<line x1="295" y1="108" x2="295" y2="120" stroke="#2b6cb0" stroke-width="2.5" />
<line x1="385" y1="108" x2="385" y2="120" stroke="#2b6cb0" stroke-width="2.5" />
<circle cx="340" cy="114" r="3.5" fill="#2b6cb0" />
<line x1="325" y1="138" x2="445" y2="138" stroke="#2b6cb0" stroke-width="2.5" />
<line x1="325" y1="132" x2="325" y2="144" stroke="#2b6cb0" stroke-width="2.5" />
<line x1="445" y1="132" x2="445" y2="144" stroke="#2b6cb0" stroke-width="2.5" />
<circle cx="385" cy="138" r="3.5" fill="#2b6cb0" />

<text x="200" y="166" text-anchor="end" font-size="12" fill="`#b03a2e`">Sample 5 (misses μ)</text>

<line x1="400" y1="162" x2="500" y2="162" stroke="`#b03a2e`" stroke-width="2.5" />

<line x1="400" y1="156" x2="400" y2="168" stroke="`#b03a2e`" stroke-width="2.5" />

<line x1="500" y1="156" x2="500" y2="168" stroke="`#b03a2e`" stroke-width="2.5" />

<circle cx="450" cy="162" r="3.5" fill="`#b03a2e`" />

<line x1="330" y1="186" x2="410" y2="186" stroke="#2b6cb0" stroke-width="2.5" />
<line x1="330" y1="180" x2="330" y2="192" stroke="#2b6cb0" stroke-width="2.5" />
<line x1="410" y1="180" x2="410" y2="192" stroke="#2b6cb0" stroke-width="2.5" />
<circle cx="370" cy="186" r="3.5" fill="#2b6cb0" />
<line x1="345" y1="210" x2="445" y2="210" stroke="#2b6cb0" stroke-width="2.5" />
<line x1="345" y1="204" x2="345" y2="216" stroke="#2b6cb0" stroke-width="2.5" />
<line x1="445" y1="204" x2="445" y2="216" stroke="#2b6cb0" stroke-width="2.5" />
<circle cx="395" cy="210" r="3.5" fill="#2b6cb0" />
<line x1="295" y1="234" x2="405" y2="234" stroke="#2b6cb0" stroke-width="2.5" />
<line x1="295" y1="228" x2="295" y2="240" stroke="#2b6cb0" stroke-width="2.5" />
<line x1="405" y1="228" x2="405" y2="240" stroke="#2b6cb0" stroke-width="2.5" />
<circle cx="350" cy="234" r="3.5" fill="#2b6cb0" />
<line x1="370" y1="258" x2="460" y2="258" stroke="#2b6cb0" stroke-width="2.5" />
<line x1="370" y1="252" x2="370" y2="264" stroke="#2b6cb0" stroke-width="2.5" />
<line x1="460" y1="252" x2="460" y2="264" stroke="#2b6cb0" stroke-width="2.5" />
<circle cx="415" cy="258" r="3.5" fill="#2b6cb0" />
<line x1="325" y1="282" x2="425" y2="282" stroke="#2b6cb0" stroke-width="2.5" />
<line x1="325" y1="276" x2="325" y2="288" stroke="#2b6cb0" stroke-width="2.5" />
<line x1="425" y1="276" x2="425" y2="288" stroke="#2b6cb0" stroke-width="2.5" />
<circle cx="375" cy="282" r="3.5" fill="#2b6cb0" />
<line x1="270" y1="306" x2="390" y2="306" stroke="#2b6cb0" stroke-width="2.5" />
<line x1="270" y1="300" x2="270" y2="312" stroke="#2b6cb0" stroke-width="2.5" />
<line x1="390" y1="300" x2="390" y2="312" stroke="#2b6cb0" stroke-width="2.5" />
<circle cx="330" cy="306" r="3.5" fill="#2b6cb0" />

<text x="200" y="334" text-anchor="end" font-size="12" fill="`#1b1b1b`">Sample 12</text>

<line x1="350" y1="330" x2="430" y2="330" stroke="`#2b6cb0`" stroke-width="2.5" />

<line x1="350" y1="324" x2="350" y2="336" stroke="`#2b6cb0`" stroke-width="2.5" />

<line x1="430" y1="324" x2="430" y2="336" stroke="`#2b6cb0`" stroke-width="2.5" />

<circle cx="390" cy="330" r="3.5" fill="`#2b6cb0`" />

<text x="380" y="372" text-anchor="middle" font-size="13" fill="`#1b1b1b`">Each interval is centered on its own sample mean; the intervals move, μ does not.</text>

<line x1="190" y1="396" x2="220" y2="396" stroke="`#2b6cb0`" stroke-width="2.5" />

<text x="228" y="400" font-size="12" fill="`#1b1b1b`">interval contains μ</text>

<line x1="400" y1="396" x2="430" y2="396" stroke="`#b03a2e`" stroke-width="2.5" />

<text x="438" y="400" font-size="12" fill="`#1b1b1b`">interval misses μ</text>

<text x="380" y="420" text-anchor="middle" font-size="12" fill="`#1b1b1b`">Over many repeated samples, about 95% of 95% intervals contain μ.</text>

</svg>

| Statement | Correct? | Comment |
| --- | --- | --- |
| "If this procedure were repeated on many samples, about 95% of the resulting intervals would contain the true mean." | Yes | The formal frequentist meaning |
| "We are 95% confident the true mean lies in this interval." | Acceptable shorthand | Confidence refers to the method's long-run success rate |
| "There is a 95% probability the true mean lies in this particular interval." | Not in the frequentist framework | Once computed, the interval either contains the fixed parameter or does not |
| "95% of individual observations fall in this interval." | No | That describes a prediction or reference interval based on the SD |
| "A new sample's mean has a 95% chance of falling in this interval." | No | The long-run capture rate of a future replicate mean is about 83% on average (Cumming and Maillardet, 2006) |
| "The data are 95% likely under any value in the interval." | No | Values in the interval are compatible with the data, not equally probable |

#### Critical Values

Two-sided critical values for common confidence levels (large-sample normal):

| Confidence level | $z^*$ |
| --- | --- |
| 90% | 1.645 |
| 95% | 1.960 |
| 99% | 2.576 |
| 99.9% | 3.291 |

Two-sided 95% critical values from the $t$ distribution:

| Degrees of freedom | $t^*$ |
| --- | --- |
| 1 | 12.706 |
| 2 | 4.303 |
| 4 | 2.776 |
| 9 | 2.262 |
| 19 | 2.093 |
| 29 | 2.045 |
| 59 | 2.001 |
| 119 | 1.980 |
| $\infty$ | 1.960 |

The $t$ distribution has heavier tails than the normal because $s$ is itself uncertain. The adjustment is large for small samples and negligible beyond roughly $n=100$.

#### Confidence Interval for a Mean

**Assumptions:** independent observations, and either approximately normal data or a sample large enough for the CLT to apply. The $t$-interval is fairly robust to moderate non-normality but not to strong skew with small $n$, extreme outliers, or dependence.

**Example**

Enzyme activity (µmol/min) in 10 independent tissue extracts: 12.1, 13.4, 11.8, 12.9, 14.2, 13.0, 12.5, 13.8, 12.2, 13.1.

1. Mean: $\bar{x}=129.0/10=12.90$.
2. Sum of squared deviations: $5.30$, so $s^2=5.30/9=0.5889$ and $s=0.7674$.
3. Standard error: $SE=0.7674/\sqrt{10}=0.2427$.
4. Critical value: $t^*_{0.975,\,9}=2.262$.
5. Margin of error: $2.262\times0.2427=0.549$.
6. Interval: $12.90\pm0.55$, i.e. $(12.35,\ 13.45)$.

```python
import numpy as np
from scipy import stats

x = np.array([12.1, 13.4, 11.8, 12.9, 14.2, 13.0, 12.5, 13.8, 12.2, 13.1])
n = x.size
mean = x.mean()
s = x.std(ddof=1)
se = s / np.sqrt(n)

tcrit = stats.t.ppf(0.975, df=n - 1)
t_lo, t_hi = mean - tcrit * se, mean + tcrit * se
z_lo, z_hi = mean - 1.959964 * se, mean + 1.959964 * se

print(f"n={n}, mean={mean:.3f}, s={s:.3f}, SE={se:.3f}")
print(f"t critical (df={n-1}) = {tcrit:.3f}")
print(f"95% t-interval: ({t_lo:.3f}, {t_hi:.3f})")
print(f"95% z-interval: ({z_lo:.3f}, {z_hi:.3f})  <- too narrow for n=10")

# Equivalent one-liner
print(stats.t.interval(0.95, df=n - 1, loc=mean, scale=se))
```

**Output**



```
n=10, mean=12.900, s=0.767, SE=0.243
t critical (df=9) = 2.262
95% t-interval: (12.351, 13.449)
95% z-interval: (12.424, 13.376)  <- too narrow for n=10
(12.351, 13.449)
```

The final line is the same interval returned as a tuple (full-precision floats in most SciPy versions). Using $z^*=1.96$ in place of the $t$ value with only 10 observations gives an interval that is too narrow and undercovers.

**Coverage check by simulation**

```python
import numpy as np
from scipy import stats

rng = np.random.default_rng(1)
mu, sigma, n, reps = 50.0, 10.0, 5, 50000

x = rng.normal(mu, sigma, size=(reps, n))
m = x.mean(axis=1)
se = x.std(axis=1, ddof=1) / np.sqrt(n)

tcrit = stats.t.ppf(0.975, n - 1)
print("t-interval coverage:", np.mean(np.abs(m - mu) <= tcrit * se))
print("z-interval coverage:", np.mean(np.abs(m - mu) <= 1.96 * se))
```

Expected results (exact decimals vary with the seed): coverage near 0.95 for the $t$-interval and near 0.88 for the $z$-interval, since $P(\lvert t_4\rvert<1.96)\approx0.88$.

#### What Determines Interval Width

The full width of a two-sided $t$-interval is:

$$W=2\,t^*\,\frac{s}{\sqrt{n}}$$

| Factor | Effect on width | Practical meaning |
| --- | --- | --- |
| Larger variability ($s$) | Wider | Control nuisance variation; use blocking or more homogeneous material |
| Larger sample size ($n$) | Narrower, proportional to $1/\sqrt{n}$ | Add independent biological replicates |
| Higher confidence level | Wider | A 99% interval is wider than a 95% interval from the same data |
| Smaller $n$ | Larger $t^*$, wider | Small-sample penalty |

Width trades off against confidence. A very narrow interval from a low confidence level is not more informative than a wider interval at the conventional level.

#### Confidence Intervals for a Proportion

The simple (Wald) interval $\hat{p}\pm z^*\sqrt{\hat{p}(1-\hat{p})/n}$ can have actual coverage well below nominal, especially for small $n$ or $\hat{p}$ near 0 or 1, and it can extend past 0 or 1. Better options:

| Method | Formula or description | Comment |
| --- | --- | --- |
| Wald | $\hat{p}\pm z^*\sqrt{\hat{p}(1-\hat{p})/n}$ | Simple; poor for small $n$ or extreme $\hat{p}$ |
| Wilson score | See formula below | Good coverage; recommended general default |
| Agresti–Coull | Add $z^{*2}/2$ successes and $z^{*2}/2$ failures, then apply Wald | Simple and accurate |
| Clopper–Pearson (exact) | Based on Beta distribution quantiles | Guaranteed coverage at least nominal, but conservative (often wider) |

Wilson score interval:

$$\frac{\hat{p}+\dfrac{z^{*2}}{2n}\ \pm\ z^*\sqrt{\dfrac{\hat{p}(1-\hat{p})}{n}+\dfrac{z^{*2}}{4n^2}}}{1+\dfrac{z^{*2}}{n}}$$

**Rule of three:** if zero events are observed in $n$ independent trials, an approximate one-sided 95% upper confidence bound for the event probability is $3/n$. For example, if no resistant isolates are found among 60 tested, the true prevalence could plausibly be as high as about 5%.

**Example**

Of 40 independent bacterial isolates, 12 carry a resistance gene, so $\hat{p}=0.30$.

```python
import math

z = 1.959964

def wald(x, n):
    p = x / n
    se = math.sqrt(p * (1 - p) / n)
    return p - z * se, p + z * se

def wilson(x, n):
    p = x / n
    denom = 1 + z**2 / n
    center = (p + z**2 / (2 * n)) / denom
    half = z * math.sqrt(p * (1 - p) / n + z**2 / (4 * n**2)) / denom
    return center - half, center + half

x, n = 12, 40
print("Wald  : (%.3f, %.3f)" % wald(x, n))
print("Wilson: (%.3f, %.3f)" % wilson(x, n))
```

**Output**



```
Wald  : (0.158, 0.442)
Wilson: (0.181, 0.454)
```

The Wilson interval is shifted toward 0.5 relative to the Wald interval, which reflects its better small-sample behavior. Statistical libraries (for example `statsmodels.stats.proportion.proportion_confint`) provide the Agresti–Coull and Clopper–Pearson methods.

#### Confidence Interval for a Difference Between Two Means

**Welch (unequal variances) interval:**

$$(\bar{x}_1-\bar{x}_2)\ \pm\ t^*_{\nu}\sqrt{\frac{s_1^2}{n_1}+\frac{s_2^2}{n_2}},\qquad \nu=\frac{\left(\dfrac{s_1^2}{n_1}+\dfrac{s_2^2}{n_2}\right)^2}{\dfrac{(s_1^2/n_1)^2}{n_1-1}+\dfrac{(s_2^2/n_2)^2}{n_2-1}}$$

The degrees of freedom $\nu$ come from the Welch–Satterthwaite approximation and are generally not an integer.

**Pooled-variance interval** (assumes equal population variances):

$$(\bar{x}_1-\bar{x}_2)\ \pm\ t^*_{n_1+n_2-2}\ s_p\sqrt{\frac{1}{n_1}+\frac{1}{n_2}},\qquad s_p^2=\frac{(n_1-1)s_1^2+(n_2-1)s_2^2}{n_1+n_2-2}$$

**Paired interval:** compute the within-pair differences $d_i$ and apply the one-sample interval $\bar{d}\pm t^*_{n-1}\,s_d/\sqrt{n}$. Pairing removes between-subject variation and is the correct analysis whenever measurements are matched (before and after, left and right).

**Example**

Plasma glucose (mg/dL) in two independent groups of five mice: control 98, 104, 101, 96, 106; treated 82, 88, 79, 91, 85.

```python
import numpy as np
from scipy import stats

control = np.array([98, 104, 101, 96, 106], dtype=float)
treated = np.array([82, 88, 79, 91, 85], dtype=float)

n1, n2 = control.size, treated.size
v1, v2 = control.var(ddof=1), treated.var(ddof=1)
diff = control.mean() - treated.mean()

se = np.sqrt(v1 / n1 + v2 / n2)
df = se**4 / ((v1 / n1) ** 2 / (n1 - 1) + (v2 / n2) ** 2 / (n2 - 1))
tcrit = stats.t.ppf(0.975, df)

print(f"difference (control - treated) = {diff:.2f}")
print(f"SE = {se:.2f}, Welch df = {df:.2f}")
print(f"95% CI = ({diff - tcrit * se:.2f}, {diff + tcrit * se:.2f})")
```

**Output**



```
difference (control - treated) = 16.00
SE = 2.95, Welch df = 7.99
95% CI = (9.20, 22.80)
```

The interval excludes 0 and quantifies the plausible size of the difference, which is more informative than a bare p-value.

#### Confidence Interval for a Variance or Standard Deviation

For approximately normal data:

$$\left(\frac{(n-1)s^2}{\chi^2_{1-\alpha/2,\,n-1}},\ \ \frac{(n-1)s^2}{\chi^2_{\alpha/2,\,n-1}}\right)$$

where $\chi^2_{p,\nu}$ denotes the $p$-th quantile of the chi-square distribution with $\nu$ degrees of freedom. Take square roots for the SD. Unlike the interval for a mean, this interval is asymmetric and **sensitive to departures from normality**, so it can be unreliable for skewed or heavy-tailed data.

#### Confidence Interval for a Correlation (Fisher Transformation)

The sampling distribution of Pearson's $r$ is skewed, so the interval is built on the transformed scale and back-transformed:

$$z_r=\operatorname{arctanh}(r),\qquad SE=\frac{1}{\sqrt{n-3}},\qquad \text{CI}=\tanh\!\left(z_r\pm\frac{z^*}{\sqrt{n-3}}\right)$$

**Example**

With $r=0.60$ and $n=30$: $z_r=0.6931$, $SE=1/\sqrt{27}=0.1925$, margin $=1.96\times0.1925=0.377$. The transformed interval is $(0.316,\ 1.070)$, and back-transforming gives $r\in(0.31,\ 0.79)$. The interval is asymmetric about 0.60, and it is wide, showing how imprecise a correlation estimated from 30 observations is.

#### Ratios, Odds Ratios, and Fold Changes

Quantities that act multiplicatively (odds ratios, risk ratios, hazard ratios, fold changes, relative expression) are analyzed on the log scale. The interval is computed for $\ln(\text{ratio})$ and then exponentiated, so the final interval is asymmetric and always positive.

$$\exp\!\Big(\ln\widehat{R}\ \pm\ z^*\,SE(\ln\widehat{R})\Big)$$

For a 2×2 table with cell counts $a,b,c,d$, the odds ratio is $\widehat{OR}=\dfrac{ad}{bc}$ and $SE(\ln\widehat{OR})=\sqrt{\dfrac1a+\dfrac1b+\dfrac1c+\dfrac1d}$.

```python
import math

z = 1.959964
a, b, c, d = 20, 80, 10, 90        # exposed: 20 cases / 80 controls; unexposed: 10 / 90

or_hat = (a * d) / (b * c)
se_ln = math.sqrt(1/a + 1/b + 1/c + 1/d)
lo = math.exp(math.log(or_hat) - z * se_ln)
hi = math.exp(math.log(or_hat) + z * se_ln)

print(f"OR = {or_hat:.2f}, SE(ln OR) = {se_ln:.3f}")
print(f"95% CI = ({lo:.2f}, {hi:.2f})")
```

**Output**



```
OR = 2.25, SE(ln OR) = 0.417
95% CI = (0.99, 5.09)
```

The interval barely includes 1 (no association), so the data are compatible with anything from essentially no association to a roughly fivefold increase in odds. Likewise, the geometric mean of positive, right-skewed measurements can be given a CI by computing the $t$-interval for the mean of the log-transformed data and exponentiating the endpoints.

#### Confidence Intervals for Regression Coefficients

For a simple linear regression slope $b_1$:

$$b_1\ \pm\ t^*_{\alpha/2,\,n-2}\ \frac{s_e}{\sqrt{\sum(x_i-\bar{x})^2}}$$

The degrees of freedom are $n-2$ because two parameters (intercept and slope) are estimated. The interval for the mean response at a given $x$ is distinct from, and narrower than, the prediction interval for a new individual observation at that $x$.

#### Bootstrap Confidence Intervals

When no convenient formula exists, or the sampling distribution is unknown or non-normal, the **bootstrap** approximates the sampling distribution by resampling the observed data with replacement. The standard deviation of the bootstrap replicates estimates the SE, and their quantiles give a **percentile interval**.

```python
import numpy as np

rng = np.random.default_rng(42)
x = np.array([12.1, 13.4, 11.8, 12.9, 14.2, 13.0, 12.5, 13.8, 12.2, 13.1])

B = 10000
boot_means = rng.choice(x, size=(B, x.size), replace=True).mean(axis=1)

boot_se = boot_means.std(ddof=1)
lo, hi = np.percentile(boot_means, [2.5, 97.5])
print(f"bootstrap SE = {boot_se:.3f}")
print(f"95% percentile interval = ({lo:.2f}, {hi:.2f})")
```

The numbers vary with the seed and number of resamples. For this near-symmetric sample the percentile interval typically lands close to, and slightly narrower than, the $t$-interval (roughly 12.4 to 13.3), because the bootstrap SE of a mean uses an $n$ divisor and tends to undercover for small samples. The **BCa** (bias-corrected and accelerated) method, available through `scipy.stats.bootstrap(..., method="BCa")`, improves accuracy. The bootstrap is valid only if the original sample is representative and its observations are independent (or the resampling scheme respects the dependence structure, as in cluster or block bootstrap).

#### Other Interval Constructions

| Approach | Idea | Typical use |
| --- | --- | --- |
| Likelihood (profile) interval | Values whose likelihood is within a set distance of the maximum | Nonlinear models, parameters near boundaries |
| Bayesian credible interval | Interval containing a stated posterior probability for the parameter, given a prior | Direct probability statements about parameters |
| One-sided interval | A bound in one direction only | Non-inferiority, safety limits, "at least" claims |
| Simultaneous interval (Bonferroni, Tukey, Scheffé) | Joint coverage across many intervals | Multiple comparisons, many parameters |

A 95% credible interval and a 95% confidence interval often look similar when the prior is weak, but they answer different questions: the credible interval states a posterior probability for the parameter, while the confidence interval describes the long-run performance of a procedure.

### Related Interval Types

| Interval | Purpose | Captures | Width as $n\to\infty$ |
| --- | --- | --- | --- |
| Confidence interval for a mean | Locate the population mean | The parameter $\mu$ | Shrinks to 0 |
| Prediction interval | Predict one new observation | A future individual value | Approaches a fixed width set by $\sigma$ |
| Tolerance interval | Cover a stated proportion of the population | A proportion (such as 95%) of individuals, with stated confidence | Approaches a fixed width |
| Reference interval (such as a clinical range) | Describe the central 95% of healthy individuals | Individual-level variability | Fixed |
| Credible interval | Posterior probability statement | The parameter, given the prior and data | Shrinks to 0 |

For normal data, the prediction interval for one new observation is:

$$\bar{x}\ \pm\ t^*_{\alpha/2,\,n-1}\ s\sqrt{1+\frac{1}{n}}$$

The extra "1" under the root accounts for the variability of the new individual and is why prediction intervals do not shrink to zero width.

### Confidence Intervals and Hypothesis Testing

A two-sided $(1-\alpha)$ CI and a two-sided test at level $\alpha$ are dual for many standard problems: the null value $\theta_0$ lies inside the interval if and only if the test fails to reject $H_0:\theta=\theta_0$ at level $\alpha$. The CI adds information that a p-value does not:

- the **magnitude** of the effect,
- the **direction**,
- the **precision**, and therefore whether a "non-significant" result is informative (narrow interval around zero) or inconclusive (very wide interval).

Interpreting the interval relative to a **smallest biologically meaningful effect** is often more useful than asking only whether the null value is excluded.

#### Overlapping Intervals

| Situation (two independent groups, similar SEs, 95% CIs) | Implication |
| --- | --- |
| Intervals do not overlap | The difference is significant at well below the 0.05 level (p of roughly 0.006 or smaller when the SEs are equal) |
| Intervals overlap by up to about 0.6 of a margin of error | The difference can still be significant at 0.05 |
| Intervals overlap substantially | The difference is probably not significant |

Overlap of two CIs does **not** establish that the groups are not significantly different. The CI of the *difference* answers that question directly, so it should be computed rather than inferred visually.

### Planning Sample Size for Precision

Instead of planning only for power, a study can be planned to achieve a desired margin of error $E$.

**Mean (known or assumed $\sigma$):**

$$n=\left(\frac{z^*\sigma}{E}\right)^2$$

**Proportion:**

$$n=\frac{z^{*2}\,p(1-p)}{E^2}$$

**Example**

- For a mean with $\sigma=10$ and desired $E=2$ at 95% confidence, $n=(1.96\times10/2)^2=96.04$, so about 97 observations. Using the $t$ distribution rather than $z$ raises this to about 99.
- For a proportion with unknown $p$ (use the worst case $p=0.5$) and $E=0.05$: $n=3.8416\times0.25/0.0025=384.2$, so 385 observations.

Add an allowance for dropout, failed measurements, and any design effect from clustering, and base $\sigma$ on pilot data or the literature while recognizing that the planning value is uncertain.

### Error Bars in Figures

| Error bar | Meaning | Comment |
| --- | --- | --- |
| SD | Spread of the data | Describes variability among individuals |
| SE | One standard error of the estimate | Approximately a 68% CI for large $n$; understates uncertainty for small $n$ |
| 95% CI | Range of plausible parameter values | Preferred for communicating precision |
| Range | Minimum to maximum | Sensitive to outliers |

For many data sets, an interval of $\pm2\ SE$ is a rough 95% CI only when $n$ is large. With small samples, the correct multiplier is $t^*$ (for example 2.78 at $n=5$). Always state in the legend what the bars represent and what $n$ stands for (independent biological replicates, not technical replicates or cells). Show individual data points when $n$ is small.

### Choosing a Method

```mermaid
flowchart TD
    A["What is being estimated?"] --> B{"Type of estimate"}
    B -- "Mean" --> C{"Data approximately normal or n large?"}
    C -- "Yes" --> D["t-interval: mean plus or minus t critical times SE"]
    C -- "No, skewed or small n" --> E["Transform and use t-interval on the log scale, or bootstrap"]
    B -- "Proportion" --> F{"Small n or extreme proportion?"}
    F -- "Yes" --> G["Wilson, Agresti-Coull, or Clopper-Pearson"]
    F -- "No" --> H["Wilson preferred; Wald acceptable for large n"]
    B -- "Difference of two means" --> I{"Paired measurements?"}
    I -- "Yes" --> J["Paired t-interval on the differences"]
    I -- "No" --> K["Welch interval"]
    B -- "Ratio, odds ratio, or fold change" --> L["Compute on the log scale, then exponentiate"]
    B -- "Correlation" --> M["Fisher z interval"]
    B -- "Complex statistic or unknown distribution" --> N["Bootstrap or delta method"]
    A --> O{"Observations clustered or repeated?"}
    O -- "Yes" --> P["Use mixed model or cluster-robust SE; analyze at the experimental-unit level"]
```

### Worked Example: Reporting a Result

Enzyme activity (µmol/min) in 10 independent extracts had mean 12.90, $s=0.77$, and $SE=0.24$.

- **Weak reporting:** "Mean activity was 12.90 ± 0.24." The ± term is not defined, and $n$ is missing.
- **Better reporting:** "Mean activity was 12.90 µmol/min (95% CI 12.35 to 13.45; $n=10$ independent extracts)."
- **Describing variability separately:** "Individual values had SD 0.77 µmol/min."

Report the interval at a precision justified by the measurement, and distinguish clearly between a statement about *individuals* (SD) and a statement about the *mean* (SE or CI).

### Common Pitfalls

| Pitfall | Consequence | Remedy |
| --- | --- | --- |
| Using SE to describe data spread | Variation appears artificially small | Use SD (or a range or quantiles) for spread |
| Treating technical replicates or pseudoreplicates as independent | SE too small, CI too narrow, false precision | Use the true experimental unit; mixed models |
| Using $z=1.96$ with small $n$ | Undercoverage | Use $t^*$ with $n-1$ degrees of freedom |
| Wald interval for a proportion near 0 or 1 | Poor coverage, limits outside $[0,1]$ | Use Wilson, Agresti–Coull, or exact intervals |
| Symmetric interval for a skewed ratio | Misleading, may include impossible values | Compute on the log scale |
| Interpreting a CI as a probability statement about one computed interval | Conceptual error | State the repeated-sampling meaning |
| Claiming "no effect" because the CI includes 0 | Absence of evidence is not evidence of absence | Examine the full interval for effect sizes compatible with the data |
| Judging significance by whether two CIs overlap | Incorrect inference | Compute the CI of the difference |
| Ignoring non-random sampling or bias | Narrow interval around a wrong value | Fix the design; a CI reflects random error only |
| Multiple intervals without adjustment | Joint coverage below nominal | Simultaneous intervals or adjustment |
| Reporting unlabeled error bars | Reader cannot interpret | State SD, SE, or CI, and $n$, in the legend |
| Normal-theory interval for a variance on non-normal data | Seriously inaccurate coverage | Bootstrap or robust approaches |

### Review Questions

1. Explain the difference between the standard deviation of a sample and the standard error of its mean. If $n$ is quadrupled, what happens to each?
2. A sample of 25 independent measurements has $\bar{x}=40.0$ and $s=10.0$. Compute the standard error and a 95% confidence interval, using $t^*_{0.975,\,24}=2.064$.
3. Why is a 95% CI computed with $t^*$ wider than one computed with $z^*$ for the same data? When do the two become nearly identical?
4. A student says, "There is a 95% probability that the true mean is between 12.35 and 13.45." Explain what is wrong with this statement and how to rephrase it.
5. Why is the Wald interval inadequate for a proportion estimated from 5 successes in 12 trials? Name two better alternatives.
6. An odds ratio has a 95% CI of (0.62, 3.10). What can and cannot be concluded?
7. Researchers analyze 200 neurons from 4 animals as if they were 200 independent observations. How does this affect the SE and the CI, and how should the data be analyzed?
8. How many independent observations are needed to estimate a proportion with a margin of error of 0.03 at 95% confidence, assuming the worst case $p=0.5$?
9. Distinguish a confidence interval for a mean from a prediction interval for a single new observation, and explain why only one of them shrinks toward zero width as $n$ grows.

**Conclusion**

The standard error converts the idea of sampling variability into a number, and the confidence interval converts that number into a statement about which parameter values the data support. Used correctly, they communicate the size, direction, and precision of an effect rather than only whether a threshold was crossed. Their validity rests on independent observations, an appropriate distributional model or resampling scheme, and a sampling process free of bias. Sound reporting defines every error bar, states the sample size at the level of the independent experimental unit, and treats the interval as a measure of random uncertainty only.

**Related Topics**

- Sampling distributions and the Central Limit Theorem
- The t distribution and degrees of freedom
- Hypothesis testing and p-values
- Statistical power and sample size estimation
- Bootstrap and permutation methods
- Prediction, tolerance, and reference intervals
- Mixed-effects models and clustered data
- Multiple comparisons and simultaneous inference
- Bayesian estimation and credible intervals
- Effect sizes and meta-analysis
- Data visualization and honest reporting of uncertainty
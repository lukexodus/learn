## Descriptive Statistics and Probability Distributions


### Overview

**Descriptive statistics** summarize the main features of a dataset: its center, spread, shape, and relationships between variables. **Probability distributions** are mathematical models that describe how values of a random variable are expected to behave. Together they form the quantitative foundation of forensic accounting. Before any test, model, or sample is applied to financial data, the analyst must understand what "typical" looks like, how much variation is normal, and which observations are unusual enough to deserve scrutiny.

In forensic work, these tools are used to:

1. **Profile a dataset.** Summarize transaction populations (payments, journal entries, invoices, expense claims) before testing.
2. **Define normal behavior.** Establish expected ranges for amounts, frequencies, and ratios.
3. **Detect anomalies.** Flag outliers, unusual concentrations, duplicates, round numbers, and threshold clustering.
4. **Quantify risk and likelihood.** Use distributions to express how surprising an observation or pattern is.
5. **Support sampling and estimation.** Choose appropriate sampling designs and confidence statements.
6. **Communicate findings.** Present patterns with numbers that a court, regulator, or audit committee can follow.

**Key Points**

- Financial data are usually **right-skewed**, with many small values and a few very large ones. The arithmetic mean can be misleading, so robust measures (median, trimmed mean, median absolute deviation) are often more informative.
- The **normal distribution** is a poor default for monetary amounts. The **lognormal**, **Pareto**, and other heavy-tailed models often fit better, and counts follow **Poisson** or **negative binomial** models.
- A statistical outlier is a lead, not evidence of wrongdoing. Legitimate large transactions, seasonal spikes, and data-entry conventions all create outliers.
- The choice of distribution should be checked against the data with graphical diagnostics and goodness-of-fit tests. Test results depend on sample size, and very large samples reject almost any simple model.
- Summaries should be computed on the right population, with attention to duplicates, reversals, voids, currency, and period cut-offs.
- Results may vary with data extraction rules, outlier treatment, and software defaults (for example, the quantile and variance formulas used).

### Data Types and Measurement Scales

The scale of measurement determines which statistics are valid.

| Scale | Description | Forensic Example | Valid Summaries |
| --- | --- | --- | --- |
| Nominal | Categories without order | Vendor ID, GL account, approver, payment method | Counts, proportions, mode |
| Ordinal | Ordered categories | Risk rating (low, medium, high), approval level | Median, percentiles, rank statistics |
| Interval | Ordered with meaningful differences, no true zero | Dates and times (as differences) | Mean, standard deviation of differences |
| Ratio | Ordered with a true zero | Invoice amount, quantity, days outstanding | All of the above plus ratios and coefficients of variation |

Other distinctions that matter in practice:

- **Discrete versus continuous.** Transaction counts are discrete. Amounts are technically discrete (cents) but are often treated as continuous.
- **Population versus sample.** A forensic analyst frequently has the complete ledger (a population), but inference to a broader process (for example, "what would normal look like next year?") treats it as a sample.
- **Cross-sectional versus time series.** Amounts across vendors at one time are cross-sectional. Monthly revenue is a time series, whose observations are typically dependent.

### Measures of Central Tendency

| Measure | Formula | Strengths | Weaknesses |
| --- | --- | --- | --- |
| Arithmetic mean | $\bar{x} = \frac{1}{n}\sum_{i=1}^{n} x_i$ | Uses all data, algebraically convenient | Sensitive to outliers and skew |
| Median | Middle value of the ordered data | Robust, meaningful for skewed data | Ignores magnitude of extremes |
| Mode | Most frequent value | Detects repeated amounts (for example, a recurring payment value) | May be non-unique or uninformative for continuous data |
| Trimmed mean | Mean after removing a fixed share from each tail | Compromise between mean and median | Requires choice of trimming share |
| Winsorized mean | Mean after replacing tail values with cutoff values | Retains sample size | Requires choice of cutoffs |
| Geometric mean | $\left(\prod x_i\right)^{1/n}$ | Appropriate for growth rates and multiplicative data | Undefined for zero or negative values |
| Weighted mean | $\frac{\sum w_i x_i}{\sum w_i}$ | Reflects importance of each observation | Requires meaningful weights |

When the mean greatly exceeds the median, the distribution is right-skewed, which is typical of invoice and payment data.

### Measures of Dispersion

| Measure | Formula | Notes |
| --- | --- | --- |
| Range | $\max - \min$ | Extremely sensitive to outliers |
| Sample variance | $s^2 = \frac{1}{n-1}\sum_{i=1}^{n}(x_i - \bar{x})^2$ | Divides by $n-1$ (Bessel's correction) for an unbiased estimate of the population variance |
| Population variance | $\sigma^2 = \frac{1}{N}\sum_{i=1}^{N}(x_i - \mu)^2$ | Use only when the data truly are the entire population of interest |
| Standard deviation | $s = \sqrt{s^2}$ | Same units as the data |
| Coefficient of variation | $CV = s/\bar{x}$ | Unitless. Compares spread across series with different scales |
| Interquartile range (IQR) | $Q_3 - Q_1$ | Robust, the basis of boxplot fences |
| Median absolute deviation (MAD) | $\text{median}(\lvert x_i - \tilde{x}\rvert)$ | Robust. Multiply by 1.4826 to estimate $\sigma$ under normality |
| Mean absolute deviation | $\frac{1}{n}\sum\lvert x_i - \bar{x}\rvert$ | Less sensitive than variance, more than MAD |

The standard error of the sample mean quantifies the uncertainty in $\bar{x}$ as an estimate of $\mu$:

$$SE(\bar{x}) = \frac{s}{\sqrt{n}}$$

### Measures of Shape

#### Skewness

Sample skewness (moment-based) measures asymmetry:

$$g_1 = \frac{\frac{1}{n}\sum (x_i - \bar{x})^3}{\left[\frac{1}{n}\sum (x_i - \bar{x})^2\right]^{3/2}}$$

- $g_1 > 0$: right (positive) skew, a long tail of large values.
- $g_1 < 0$: left (negative) skew.
- $g_1 \approx 0$: approximate symmetry.

#### Kurtosis

$$g_2 = \frac{\frac{1}{n}\sum (x_i - \bar{x})^4}{\left[\frac{1}{n}\sum (x_i - \bar{x})^2\right]^{2}} - 3$$

This is **excess kurtosis**: a normal distribution has a value of 0. Positive values indicate heavier tails and a sharper peak (leptokurtic), which is common in financial data. Software packages differ in whether they report raw or excess kurtosis and in small-sample bias corrections, so check the documentation.

#### Quantiles and Percentiles

Quantiles divide the ordered data into equal-probability parts. The $p$-th quantile is the value below which a fraction $p$ of the data fall. Several definitions for interpolation exist, which can produce slightly different results across software.

| Statistic | Meaning |
| --- | --- |
| $Q_1$, $Q_2$, $Q_3$ | 25th, 50th, 75th percentiles |
| Deciles | 10th, 20th, ..., 90th percentiles |
| P95, P99 | Upper-tail thresholds used for materiality and exception screening |

#### Five-Number Summary

Minimum, $Q_1$, median, $Q_3$, maximum. Extended with the mean, standard deviation, count, and missing-value count, this is the standard first view of any data field.

### Measures of Association

| Measure | Formula or Idea | Use | Caution |
| --- | --- | --- | --- |
| Covariance | $s_{xy} = \frac{1}{n-1}\sum (x_i - \bar{x})(y_i - \bar{y})$ | Direction of joint movement | Depends on units |
| Pearson correlation | $r = \frac{s_{xy}}{s_x s_y}$ | Linear relationship between two continuous variables | Sensitive to outliers and nonlinearity |
| Spearman rank correlation | Pearson correlation of ranks | Monotonic relationships, robust to outliers | Ignores magnitude |
| Kendall's tau | Concordant versus discordant pairs | Small samples, ties | Computationally heavier |
| Cramér's V | Chi-square-based association for categorical variables | Vendor and approver relationships, category associations | Depends on table size |

Correlation does not imply causation. In forensic analysis, an unexpectedly strong or weak correlation (for example, between reported revenue and cash receipts) is a prompt for follow-up.

### Outlier and Anomaly Identification

#### Common Rules

| Method | Rule | Notes |
| --- | --- | --- |
| Z-score | $z_i = \frac{x_i - \bar{x}}{s}$. Flag $\lvert z_i\rvert > 3$ (a convention) | Assumes approximate normality. Masked by outliers that inflate $s$ |
| Modified z-score | $M_i = \frac{0.6745\,(x_i - \tilde{x})}{\text{MAD}}$. Flag $\lvert M_i\rvert > 3.5$ (Iglewicz and Hoaglin) | Robust. Preferred for skewed data after transformation |
| Tukey fences | Flag $x < Q_1 - 1.5\,IQR$ or $x > Q_3 + 1.5\,IQR$ (extreme: 3 IQR) | Distribution-free. Flags many points in heavy-tailed data |
| Log-scale rules | Apply a rule above to $\log(x)$ | Suitable for right-skewed positive data |
| Percentile cut-offs | Flag above P99 or P99.9 | Simple, always flags a fixed share |
| Peer or group comparison | Compare to the same vendor, account, or period | Often the most meaningful for forensic purposes |

#### Forensic Descriptive Tests Beyond Outliers

| Pattern | Descriptive Check | Possible Meaning |
| --- | --- | --- |
| Round numbers | Share of amounts divisible by 100, 1,000 | Estimates or fabricated entries |
| Threshold clustering | Counts just below an approval limit (for example, 90 to 99.9% of the limit) | Splitting to avoid approval |
| Duplicates | Same vendor, amount, and date, or same amount across different vendors | Duplicate payments, fictitious invoices |
| Gaps in sequences | Missing invoice or check numbers | Deleted or voided records |
| Weekend and holiday entries | Share of postings on non-business days | Unusual override or after-hours activity |
| Repeated amounts | Mode frequency of specific amounts | Template-driven or fabricated entries |

### Probability Foundations

A **random variable** $X$ assigns a numerical value to each outcome of an uncertain process. Its distribution is described by:

- **Probability mass function (PMF)** for discrete variables: $P(X = x)$.
- **Probability density function (PDF)** for continuous variables: $f(x)$, where $P(a \le X \le b) = \int_a^b f(x)\,dx$.
- **Cumulative distribution function (CDF)**: $F(x) = P(X \le x)$.

**Expectation and variance**:

$$E[X] = \sum x\,p(x) \;\text{ or }\; \int x f(x)\,dx \qquad Var(X) = E[(X - E[X])^2] = E[X^2] - (E[X])^2$$

**Conditional probability and Bayes' theorem**, essential for interpreting red flags:

$$P(A \mid B) = \frac{P(A \cap B)}{P(B)} \qquad P(A \mid B) = \frac{P(B \mid A)\,P(A)}{P(B)}$$

#### Base-Rate Illustration

**Example**

A screening test flags a transaction as suspicious. Suppose 0.5% of transactions are fraudulent (prevalence), the test flags 90% of fraudulent transactions (sensitivity), and it flags 4% of legitimate transactions (false-positive rate).

$$P(\text{fraud}\mid\text{flag}) = \frac{0.90 \times 0.005}{0.90 \times 0.005 + 0.04 \times 0.995} = \frac{0.0045}{0.0045 + 0.0398} = \frac{0.0045}{0.0443} \approx 0.1016$$

**Output**

| Quantity | Value |
| --- | --- |
| Probability a flagged item is fraudulent | about 10.2% |
| Probability a flagged item is legitimate | about 89.8% |

Even a test with 90% sensitivity and a 4% false-positive rate produces mostly false alarms when prevalence is low. This is the **base-rate effect** and explains why forensic flags are leads for further work, not conclusions. The figures here are hypothetical.

### Discrete Probability Distributions

| Distribution | PMF and Parameters | Mean and Variance | Forensic Use |
| --- | --- | --- | --- |
| **Bernoulli** | $P(X=1)=p$ | $p$, $p(1-p)$ | One transaction is or is not an exception |
| **Binomial** | $P(X=k)=\binom{n}{k}p^k(1-p)^{n-k}$ | $np$, $np(1-p)$ | Number of exceptions in $n$ sampled items; attribute sampling |
| **Poisson** | $P(X=k)=\frac{\lambda^k e^{-\lambda}}{k!}$ | $\lambda$, $\lambda$ | Counts of events per period (for example, manual journal entries per day) |
| **Negative binomial** | Counts with overdispersion ($Var > Mean$) | Mean $\mu$, variance $\mu + \mu^2/r$ | Event counts that vary more than Poisson allows |
| **Hypergeometric** | Sampling without replacement from a finite population | $n\frac{K}{N}$, with finite-population correction | Sampling a defined ledger population where drawn items are not replaced |
| **Geometric** | Trials until first success | $1/p$, $(1-p)/p^2$ | Number of items examined before the first exception |
| **Discrete uniform** | Equal probability over a finite set | Depends on range | Random selection and last-digit expectations |

#### Binomial Example: Discovery Sampling

**Example**

An auditor draws a random sample of 60 invoices from a large population. If the true exception rate is 3%, what is the probability of finding no exceptions?

$$P(X=0) = (1 - 0.03)^{60} = 0.97^{60} \approx 0.1612$$

**Output**

There is about a 16.1% chance of observing zero exceptions, so a clean sample of 60 does not rule out a 3% exception rate. The probability of finding at least one exception is $1 - 0.1612 \approx 0.8388$. The sample size needed to have a 95% chance of seeing at least one exception when the rate is $p$ satisfies $n \ge \ln(0.05)/\ln(1-p)$. For $p = 0.03$ this gives $n \ge 98.4$, so about 99 items.

#### Poisson Example: Unusual Activity Count

**Example**

A ledger normally records an average of 4 manual journal entries per day to a sensitive account ($\lambda = 4$). On one day, 10 entries are posted.

$$P(X \ge 10) = 1 - \sum_{k=0}^{9}\frac{4^k e^{-4}}{k!} \approx 0.0081$$

**Output**

The probability of seeing 10 or more entries in a day, if the process is Poisson with $\lambda=4$, is about 0.8%. This is unusual, but a single day among hundreds of business days will produce such a result by chance sometimes, so multiple-comparison considerations apply. Check also that the Poisson assumption (independent events at a constant rate) is reasonable for the process.

### Continuous Probability Distributions

| Distribution | Parameters and Support | Mean and Variance | Typical Forensic Use |
| --- | --- | --- | --- |
| **Normal** | $\mu, \sigma^2$; $x \in (-\infty,\infty)$ | $\mu$, $\sigma^2$ | Sampling distribution of means (central limit theorem), log-transformed amounts, measurement error |
| **Lognormal** | $\ln X \sim N(\mu,\sigma^2)$; $x>0$ | $e^{\mu+\sigma^2/2}$, $(e^{\sigma^2}-1)e^{2\mu+\sigma^2}$ | Invoice and payment amounts, revenues |
| **Exponential** | Rate $\lambda$; $x\ge0$ | $1/\lambda$, $1/\lambda^2$ | Time between events (for example, between transactions) |
| **Gamma** | Shape $k$, scale $\theta$ | $k\theta$, $k\theta^2$ | Positive skewed amounts, waiting times |
| **Weibull** | Shape $k$, scale $\lambda$ | Depends on parameters | Time-to-event, hazard modeling |
| **Pareto (power law)** | Scale $x_m$, shape $\alpha$; $x\ge x_m$ | Mean finite only if $\alpha>1$, variance finite only if $\alpha>2$ | Heavy tails, concentration of value in few items |
| **Uniform** | $[a,b]$ | $(a+b)/2$, $(b-a)^2/12$ | Random numbers, p-values under the null |
| **Student's t** | Degrees of freedom $\nu$ | 0 (for $\nu>1$) | Inference on means with unknown variance, heavy-tailed errors |
| **Chi-square** | Degrees of freedom $k$ | $k$, $2k$ | Goodness-of-fit and variance tests |
| **F** | Two degrees of freedom | Varies | Comparing variances, regression tests |
| **Beta** | Shapes $\alpha,\beta$; $x\in(0,1)$ | $\frac{\alpha}{\alpha+\beta}$ | Proportions and rates, Bayesian priors for exception rates |

#### The Normal Distribution

$$f(x) = \frac{1}{\sigma\sqrt{2\pi}}\exp\left(-\frac{(x-\mu)^2}{2\sigma^2}\right)$$

The standardized variable $Z = (X - \mu)/\sigma$ follows $N(0,1)$. For a normal distribution, approximately 68.3%, 95.4%, and 99.7% of values lie within 1, 2, and 3 standard deviations of the mean.

**Central limit theorem (CLT).** The mean of a large number of independent observations with finite variance is approximately normally distributed, whatever the distribution of the individual observations. This justifies many confidence interval and test procedures, but for heavily skewed or heavy-tailed data the sample size needed for a good approximation can be very large. If variance is infinite (a Pareto with $\alpha \le 2$), the standard CLT does not apply.

#### The Lognormal Distribution

If $\ln X$ is normal, then $X$ is lognormal. Its median is $e^{\mu}$ and its mean is larger, $e^{\mu+\sigma^2/2}$, so the mean exceeds the median. Many monetary amounts are approximately lognormal in their central part. A **log transformation** converts such data to approximate normality, which allows the use of z-scores and other normal-based methods on the log scale.

#### Heavy Tails and the Pareto Distribution

For a Pareto variable, the survival function is:

$$P(X > x) = \left(\frac{x_m}{x}\right)^{\alpha}, \quad x \ge x_m$$

Heavy-tailed behavior means a small number of items account for a large share of total value, which is common in vendor spend, customer balances, and expense claims. Extreme values are then part of the normal process. Tail behavior should be assessed with a tail-specific method (for example, a Hill estimator or peaks-over-threshold with a generalized Pareto distribution) and not extrapolated from a normal fit.

### Worked Example: Profiling an Invoice Population

**Example**

A forensic accountant extracts 12 paid invoices (amounts in $) for one vendor category:

`420, 380, 515, 460, 395, 540, 470, 410, 505, 445, 430, 9,800`

**Step 1: Basic statistics**

$$\sum x_i = 14{,}750 \qquad n = 12 \qquad \bar{x} = \frac{14{,}750}{12} \approx 1{,}229.17$$

Sorted values: 380, 395, 410, 420, 430, 445, 460, 470, 505, 515, 540, 9,800.

$$\text{Median} = \frac{445 + 460}{2} = 452.5$$

**Step 2: Spread**

Computing deviations from the mean and summing squares gives a sample standard deviation of approximately $s \approx 2{,}686$. (Square deviations: the value 9,800 alone contributes $(9800-1229.17)^2 \approx 73{,}461{,}000$, and the other eleven values together contribute about $5.5$ million; dividing the total of about $79.0$ million by $n-1=11$ gives $s^2 \approx 7.18$ million and $s \approx 2{,}680$ to $2{,}690$.)

Quartiles using the median-of-halves method: the lower half (380, 395, 410, 420, 430, 445) has median 415; the upper half (460, 470, 505, 515, 540, 9,800) has median $(505+515)/2 = 510$.

$$Q_1 = 415 \quad Q_3 = 510 \quad IQR = 95$$

**Step 3: Outlier rules**

Tukey upper fence: $510 + 1.5(95) = 652.5$. The invoice of 9,800 exceeds it.

Z-score of 9,800: $z = \frac{9800 - 1229.17}{2686} \approx 3.19$.

MAD: absolute deviations from the median 452.5 are 72.5, 57.5, 42.5, 32.5, 22.5, 7.5, 7.5, 17.5, 52.5, 62.5, 87.5, 9,347.5. Sorted: 7.5, 7.5, 17.5, 22.5, 32.5, 42.5, 52.5, 57.5, 62.5, 72.5, 87.5, 9,347.5. The median of these is $(42.5+52.5)/2 = 47.5$.

$$M = \frac{0.6745\,(9800 - 452.5)}{47.5} \approx 132.7$$

**Output**

| Statistic | With All 12 | Without 9,800 (n = 11) |
| --- | --- | --- |
| Mean | 1,229.17 | 451.82 |
| Median | 452.5 | 445 |
| Standard deviation | about 2,686 | about 50 |
| Z-score of 9,800 | 3.19 | not applicable |
| Modified z-score of 9,800 | about 132.7 | not applicable |

**Interpretation.** One item raises the mean by a factor of about 2.7 and the standard deviation by a factor of more than 50, while the median barely moves. The modified z-score (132.7) flags the item far more decisively than the ordinary z-score (3.19), because the outlier inflates the standard deviation and masks itself in the ordinary calculation. The next step is to look at the supporting documents: purchase order, receipt, approval, and vendor history. A large amount may be legitimate (an annual prepayment, for example), so the statistic prioritizes review but does not conclude anything.

### Distribution Fitting and Goodness of Fit

#### Graphical Diagnostics

| Tool | What It Shows |
| --- | --- |
| Histogram and kernel density plot | Overall shape, modality, skewness |
| Log-scale histogram | Whether data are approximately lognormal |
| Q-Q plot | Compares sample quantiles with theoretical quantiles. Points along the line indicate a good fit |
| P-P plot | Compares cumulative probabilities |
| Empirical CDF | Direct comparison with a fitted CDF |
| Boxplot (possibly on log scale) | Median, quartiles, outliers |
| Mean excess plot | Suitability of a heavy-tailed (generalized Pareto) model |

#### Formal Tests

| Test | Null Hypothesis | Notes |
| --- | --- | --- |
| Shapiro-Wilk | Data come from a normal distribution | Powerful for small to moderate $n$. Very large samples reject trivial departures |
| Kolmogorov-Smirnov (KS) | Data come from a fully specified distribution | Conservative if parameters are estimated from the data. Lilliefors correction addresses this for the normal case |
| Anderson-Darling | Data come from a specified distribution | More sensitive to the tails than KS |
| Jarque-Bera | Skewness and kurtosis match a normal | Large-sample test |
| Chi-square goodness of fit | Observed counts match expected counts | Requires adequate expected counts per bin (commonly at least 5) |

**Practical caution.** With the large populations typical in forensic work (hundreds of thousands of transactions), formal tests almost always reject exact fit. Judge the practical adequacy of the model from graphical diagnostics and the quantities that matter for the decision (for example, tail probabilities), not only from the p-value.

#### Parameter Estimation

| Method | Idea | Notes |
| --- | --- | --- |
| Method of moments | Match sample and theoretical moments | Simple, can be inefficient |
| Maximum likelihood (MLE) | Choose parameters that maximize the likelihood of the observed data | Standard, with good large-sample properties |
| Robust estimators | Median and MAD for location and scale | Less sensitive to contamination |
| Bayesian estimation | Combine prior with data into a posterior distribution | Useful with small samples or prior information |

For a lognormal sample, the MLEs of the parameters are the mean and (population-form) standard deviation of the log values:

$$\hat{\mu} = \frac{1}{n}\sum \ln x_i \qquad \hat{\sigma}^2 = \frac{1}{n}\sum(\ln x_i - \hat{\mu})^2$$

### Inference Foundations

#### Sampling Distribution and Confidence Intervals

For a sample mean with approximately normal sampling distribution and unknown population variance, a $(1-\alpha)$ confidence interval is:

$$\bar{x} \pm t_{\alpha/2,\,n-1}\,\frac{s}{\sqrt{n}}$$

For a proportion $\hat{p}$ (for example, an exception rate), the Wilson interval performs better than the simple normal approximation, particularly for small $n$ or $\hat{p}$ near 0 or 1. When zero exceptions are found, the "rule of three" gives an approximate 95% upper bound of $3/n$ for the true rate.

#### Rule of Three Example

**Example**

An examiner tests 150 randomly selected expense reports and finds no exceptions.

$$\text{Upper 95\% bound} \approx \frac{3}{150} = 0.02$$

**Output**

Under random sampling, the true exception rate could plausibly be as high as about 2.0%. The exact binomial bound is $1 - 0.05^{1/150} \approx 0.0198$, consistent with the approximation.

#### Hypothesis Testing Vocabulary

| Term | Meaning |
| --- | --- |
| Null hypothesis ($H_0$) | Default claim, typically "no effect" or "process is normal" |
| Alternative ($H_1$) | Claim of interest |
| Type I error ($\alpha$) | Rejecting a true null (false alarm) |
| Type II error ($\beta$) | Failing to reject a false null (missed detection) |
| Power ($1-\beta$) | Probability of detecting a real departure |
| p-value | Probability, under $H_0$, of a result at least as extreme as observed. It is not the probability that $H_0$ is true |

**Multiple testing.** If many tests are run (for example, testing every vendor), some will be significant by chance. With $m$ independent tests at level $\alpha$, the probability of at least one false positive is $1 - (1-\alpha)^m$. Corrections include Bonferroni ($\alpha/m$) and the Benjamini-Hochberg false discovery rate procedure.

### Python Implementation

```python
import numpy as np
import pandas as pd
from scipy import stats

def describe_amounts(x, name="amount"):
    """Descriptive profile for a numeric array of amounts (NaNs dropped)."""
    x = pd.Series(x, dtype="float64").dropna()
    q1, med, q3 = x.quantile([0.25, 0.5, 0.75])
    mad = stats.median_abs_deviation(x, scale=1.0)
    return pd.Series({
        "n": len(x),
        "mean": x.mean(),
        "median": med,
        "trimmed_mean_10pct": stats.trim_mean(x, 0.10),
        "std_sample": x.std(ddof=1),
        "cv": x.std(ddof=1) / x.mean() if x.mean() != 0 else np.nan,
        "min": x.min(), "q1": q1, "q3": q3, "max": x.max(),
        "iqr": q3 - q1,
        "mad_raw": mad,
        "skew": stats.skew(x, bias=False),
        "excess_kurtosis": stats.kurtosis(x, bias=False),  # Fisher definition (normal = 0)
        "p95": x.quantile(0.95), "p99": x.quantile(0.99),
    }, name=name)

def outlier_flags(x, z_cut=3.0, mz_cut=3.5, k=1.5):
    """Return a DataFrame with z-score, modified z-score, and Tukey-fence flags."""
    x = pd.Series(x, dtype="float64")
    z = (x - x.mean()) / x.std(ddof=1)
    med = x.median()
    mad = stats.median_abs_deviation(x.dropna(), scale=1.0)
    mz = 0.6745 * (x - med) / mad if mad > 0 else pd.Series(np.nan, index=x.index)
    q1, q3 = x.quantile([0.25, 0.75])
    iqr = q3 - q1
    return pd.DataFrame({
        "value": x, "z": z, "mod_z": mz,
        "flag_z": z.abs() > z_cut,
        "flag_mod_z": mz.abs() > mz_cut,
        "flag_tukey": (x < q1 - k * iqr) | (x > q3 + k * iqr),
    })

def log_outliers(x, mz_cut=3.5):
    """Apply the modified z-score on the log scale for positive, right-skewed data."""
    x = pd.Series(x, dtype="float64")
    x = x[x > 0]
    return outlier_flags(np.log(x), z_cut=3.0, mz_cut=mz_cut)

def fit_candidates(x):
    """Fit lognormal, gamma, and Pareto to positive data by MLE and compare by AIC and KS."""
    x = np.asarray(pd.Series(x).dropna(), dtype="float64")
    x = x[x > 0]
    out = []
    candidates = {
        "lognorm": stats.lognorm,
        "gamma": stats.gamma,
        "pareto": stats.pareto,
    }
    for name, dist in candidates.items():
        params = dist.fit(x, floc=0) if name != "pareto" else dist.fit(x)
        ll = np.sum(dist.logpdf(x, *params))
        k = len(params) - (1 if name != "pareto" else 0)  # location is fixed at 0 for the first two
        aic = 2 * k - 2 * ll
        ks = stats.kstest(x, dist.cdf, args=params)
        out.append({"dist": name, "aic": aic, "ks_stat": ks.statistic,
                    "ks_p": ks.pvalue, "params": params})
    return pd.DataFrame(out).sort_values("aic")

def wilson_interval(successes, n, conf=0.95):
    """Wilson score interval for a binomial proportion."""
    if n == 0:
        return (np.nan, np.nan)
    z = stats.norm.ppf(1 - (1 - conf) / 2)
    p = successes / n
    denom = 1 + z**2 / n
    center = (p + z**2 / (2 * n)) / denom
    half = z * np.sqrt(p * (1 - p) / n + z**2 / (4 * n**2)) / denom
    return (center - half, center + half)

def poisson_tail(k, lam):
    """P(X >= k) for a Poisson(lam) variable."""
    return stats.poisson.sf(k - 1, lam)

def bayes_posterior(prevalence, sensitivity, false_pos_rate):
    """P(fraud | flag) via Bayes' theorem."""
    num = sensitivity * prevalence
    den = num + false_pos_rate * (1 - prevalence)
    return num / den

if __name__ == "__main__":
    inv = [420, 380, 515, 460, 395, 540, 470, 410, 505, 445, 430, 9800]
    print(describe_amounts(inv).round(2))
    print(outlier_flags(inv).round(2))
    print("P(fraud | flag):", round(bayes_posterior(0.005, 0.90, 0.04), 4))
    print("Poisson P(X>=10 | lam=4):", round(poisson_tail(10, 4), 4))
    print("Wilson CI for 0/150:", wilson_interval(0, 150))
```

**Usage Notes**

- `stats.skew` and `stats.kurtosis` with `bias=False` apply small-sample corrections. Results will differ slightly from the moment-based formulas given earlier.
- Quantile interpolation defaults differ among pandas, NumPy, and other packages. For reproducible reporting, state the method used.
- Fixing the location parameter at zero for the lognormal and gamma fits is appropriate for strictly positive amounts. The Pareto fit in SciPy estimates a location parameter by default, which may not suit every dataset.
- AIC comparisons and KS p-values are rough guides when parameters are estimated from the same data. Use graphical checks as well.
- Check the output against a hand calculation on a small dataset (for example, the 12-invoice example) before running on a full ledger. Library versions and defaults can change results.

### Analytical Workflow

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 300" width="700" height="300" role="img" aria-label="Descriptive statistics and distribution workflow (svg_diagram)">
<title>Descriptive Statistics and Distribution Workflow (svg_diagram)</title>
<rect x="0" y="0" width="700" height="300" fill="#ffffff" />
<text x="350" y="28" font-family="Arial, sans-serif" font-size="16" font-weight="bold" text-anchor="middle" fill="#1a1a1a">Descriptive Statistics and Distribution Workflow (svg_diagram)</text>
<rect x="15" y="70" width="120" height="90" fill="#dbe9f6" stroke="#555555" />
<text x="75" y="98" font-family="Arial, sans-serif" font-size="12" font-weight="bold" text-anchor="middle" fill="#1a1a1a">1. Prepare</text>
<text x="75" y="118" font-family="Arial, sans-serif" font-size="11" text-anchor="middle" fill="#1a1a1a">Define population,</text>
<text x="75" y="133" font-family="Arial, sans-serif" font-size="11" text-anchor="middle" fill="#1a1a1a">clean and reconcile</text>
<rect x="150" y="70" width="120" height="90" fill="#e8e0f3" stroke="#555555" />
<text x="210" y="98" font-family="Arial, sans-serif" font-size="12" font-weight="bold" text-anchor="middle" fill="#1a1a1a">2. Summarize</text>
<text x="210" y="118" font-family="Arial, sans-serif" font-size="11" text-anchor="middle" fill="#1a1a1a">Center, spread,</text>
<text x="210" y="133" font-family="Arial, sans-serif" font-size="11" text-anchor="middle" fill="#1a1a1a">shape, quantiles</text>
<rect x="285" y="70" width="120" height="90" fill="#fff2cc" stroke="#555555" />
<text x="345" y="98" font-family="Arial, sans-serif" font-size="12" font-weight="bold" text-anchor="middle" fill="#1a1a1a">3. Model</text>
<text x="345" y="118" font-family="Arial, sans-serif" font-size="11" text-anchor="middle" fill="#1a1a1a">Fit candidate</text>
<text x="345" y="133" font-family="Arial, sans-serif" font-size="11" text-anchor="middle" fill="#1a1a1a">distributions</text>
<rect x="420" y="70" width="120" height="90" fill="#fde7b0" stroke="#555555" />
<text x="480" y="98" font-family="Arial, sans-serif" font-size="12" font-weight="bold" text-anchor="middle" fill="#1a1a1a">4. Test</text>
<text x="480" y="118" font-family="Arial, sans-serif" font-size="11" text-anchor="middle" fill="#1a1a1a">Outliers, tail</text>
<text x="480" y="133" font-family="Arial, sans-serif" font-size="11" text-anchor="middle" fill="#1a1a1a">probabilities, rates</text>
<rect x="555" y="70" width="130" height="90" fill="#f6c6c0" stroke="#555555" />
<text x="620" y="98" font-family="Arial, sans-serif" font-size="12" font-weight="bold" text-anchor="middle" fill="#1a1a1a">5. Investigate</text>
<text x="620" y="118" font-family="Arial, sans-serif" font-size="11" text-anchor="middle" fill="#1a1a1a">Trace flagged items</text>
<text x="620" y="133" font-family="Arial, sans-serif" font-size="11" text-anchor="middle" fill="#1a1a1a">to documents</text>
<line x1="135" y1="115" x2="148" y2="115" stroke="#444444" stroke-width="1.5" marker-end="url(#arrow4)" />
<line x1="270" y1="115" x2="283" y2="115" stroke="#444444" stroke-width="1.5" marker-end="url(#arrow4)" />
<line x1="405" y1="115" x2="418" y2="115" stroke="#444444" stroke-width="1.5" marker-end="url(#arrow4)" />
<line x1="540" y1="115" x2="553" y2="115" stroke="#444444" stroke-width="1.5" marker-end="url(#arrow4)" />
<path d="M620,160 L620,215 L210,215 L210,162" fill="none" stroke="#444444" stroke-width="1.5" stroke-dasharray="5,4" marker-end="url(#arrow4)" />
<text x="415" y="240" font-family="Arial, sans-serif" font-size="12" text-anchor="middle" fill="#1a1a1a">Findings refine the population definition and the summaries</text>
<text x="350" y="275" font-family="Arial, sans-serif" font-size="12" text-anchor="middle" fill="#1a1a1a">Statistical flags are leads, not conclusions</text>
</svg>

```mermaid
flowchart TD
    A["Define population, period, and scope"] --> B["Extract, clean, and reconcile to control totals"]
    B --> C["Profile: count, missing, duplicates, ranges"]
    C --> D["Compute center, spread, shape, quantiles"]
    D --> E{"Skewed or heavy-tailed?"}
    E -->|"Yes"| F["Use robust statistics and log transformation"]
    E -->|"No"| G["Use mean and standard deviation"]
    F --> H["Fit candidate distributions and check Q-Q plots"]
    G --> H
    H --> I["Flag outliers, clusters, round numbers, thresholds"]
    I --> J["Quantify surprise: tail probability, z-score, Poisson or binomial tests"]
    J --> K["Adjust for multiple testing and base rates"]
    K --> L["Trace flagged items to source documents"]
    L --> M["Document method, parameters, and findings"]
```

### Choosing Methods by Data Situation

| Situation | Suggested Approach |
| --- | --- |
| Positive, right-skewed amounts | Median, IQR, MAD, log transform, lognormal or gamma fit |
| Heavy-tailed concentration of value | Pareto or generalized Pareto tail fit, share-of-total analysis, stratified sampling |
| Event counts per period | Poisson, or negative binomial when variance exceeds mean |
| Exception rate from a sample | Binomial with Wilson or exact interval, discovery sampling sizes |
| Small sample with unknown variance | Student's t intervals, nonparametric alternatives |
| Comparing two groups without normality | Mann-Whitney U (rank-sum) test, or a permutation test |
| Dependence in time | Time-series methods and autocorrelation checks before applying i.i.d. formulas |
| Many simultaneous tests | Bonferroni or Benjamini-Hochberg adjustments |
| Suspected manipulation of digits | Digit-frequency tests (for example, Benford's Law, covered as a separate topic) |

### Limitations and Pitfalls

#### Statistical Issues

- **Assuming normality.** Applying z-score rules and normal confidence intervals to skewed monetary data produces misleading outlier lists and bounds.
- **Masking and swamping.** Extreme values can inflate the standard deviation so that they escape detection (masking), or cause normal values to be flagged (swamping). Robust statistics reduce both problems.
- **Large-sample significance.** With enormous populations, trivially small departures are statistically significant. Report effect sizes and practical relevance.
- **Dependence.** Transactions from the same vendor, approver, or period are often dependent, so independence-based standard errors understate uncertainty.
- **Multiple comparisons.** Scanning many vendors, accounts, or periods guarantees some false positives.
- **Heavy tails and infinite moments.** Means and variances of Pareto-like data can be unstable or undefined, so moment-based summaries and the CLT may fail.
- **Zero and negative values.** Credits, reversals, and zero amounts break log transformations and require separate treatment.

#### Data and Interpretation Issues

- **Population definition.** Including voids, reversals, intercompany transactions, or test postings changes every statistic.
- **Rounding and precision.** Amounts stored in different currencies or precisions affect digit and duplicate tests.
- **Mixed populations.** Combining unlike sub-populations (for example, payroll and capital purchases) hides structure. Stratify before profiling.
- **Statistical versus forensic significance.** A rare value may be legitimate, and a fraudulent value may be perfectly ordinary. Corroborate with documents and context.
- **Communicating probabilities.** Avoid transposing the conditional (the p-value is not the probability of innocence or guilt). State assumptions and limitations in reports and testimony.

### Practical Checklist

| Question | What to Verify |
| --- | --- |
| Is the population complete and reconciled? | Control totals, record counts, date range |
| What are the data types and scales? | Nominal, ordinal, interval, ratio |
| Are summary statistics robust? | Median, IQR, MAD alongside mean and standard deviation |
| Is the distribution skewed or heavy-tailed? | Histogram, log histogram, Q-Q plot, skewness, kurtosis |
| Which distribution is appropriate? | Amounts: lognormal, gamma, Pareto. Counts: Poisson, negative binomial |
| Do outlier rules suit the data? | Modified z-score or log-scale rules for skewed data |
| Are base rates and multiple tests considered? | Bayes' theorem, FDR or Bonferroni correction |
| Are intervals and tests valid? | Sample size, independence, assumptions |
| Is each flagged item traceable? | Link to source documents and approvals |
| Is the method documented and reproducible? | Software versions, parameters, extraction logic |

**Conclusion**

Descriptive statistics and probability distributions give forensic accountants a disciplined way to describe what a dataset looks like, to define what is normal, and to measure how unusual a given observation or pattern is. Because financial data are typically skewed, heavy-tailed, and dependent, robust summaries, log transformations, and carefully chosen distributions (lognormal, Pareto, Poisson, binomial) generally outperform naive normal-based methods. Probabilities must also be read in context: low base rates make most flags false alarms, large samples make trivial differences significant, and many simultaneous tests create chance findings. Used with these cautions, the tools in this topic provide the quantitative base for sampling, hypothesis testing, regression, Benford's Law analysis, and the other methods that follow.

**Related Topics**

- Hypothesis testing, p-values, and confidence intervals in forensic engagements
- Sampling methods: attribute, monetary unit, and discovery sampling
- Benford's Law and digit-based analysis
- Regression analysis and residual diagnostics
- Time series analysis and trend or seasonality decomposition
- Extreme value theory and heavy-tailed modeling
- Multiple testing corrections and false discovery rate control
- Bayesian methods for fraud risk assessment
- Nonparametric and permutation tests
- Anomaly detection and clustering for transaction data
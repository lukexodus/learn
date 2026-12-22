## Hypothesis Testing and Confidence Intervals


### Overview

**Hypothesis testing** and **confidence intervals (CIs)** are the two core tools of statistical inference. Inference uses data from a sample to draw conclusions about a larger population or an underlying process, with the uncertainty from sampling made explicit.

- A **hypothesis test** asks whether the data are compatible with a stated claim, called the null hypothesis. It reports how surprising the data would be if that claim were true.
- A **confidence interval** gives a range of plausible values for an unknown quantity (a mean, a proportion, a difference, a variance), together with a stated long-run coverage rate.

In forensic accounting, inference answers questions such as these:

1. Is the exception rate in a sample of invoices consistent with the tolerable rate, or does it indicate a control failure?
2. Do payments approved by one approver differ in amount from payments approved by others?
3. Is the distribution of last digits in a ledger field consistent with natural, unrounded data?
4. Did a revenue measure change after a policy or personnel change?
5. How large could the true misstatement be, given what the sample showed?

**Key Points**

- A hypothesis test starts from a default claim, the **null hypothesis** $H_0$, and measures the evidence against it with a **test statistic** and a **p-value**. A small p-value means the data would be unusual if $H_0$ were true. It is not the probability that $H_0$ is true.
- Failing to reject $H_0$ is **not** evidence that $H_0$ is true. A test with low **power** often fails to detect real problems. A clean sample does not prove that a population is clean.
- A **confidence interval** shows magnitude and precision as well as statistical significance. It should be reported alongside, or instead of, a bare p-value.
- Tests and intervals are linked. A two-sided test at level $\alpha$ rejects $H_0: \theta=\theta_0$ exactly when the $(1-\alpha)$ confidence interval excludes $\theta_0$, for the standard constructions that invert the test.
- **Statistical significance is not forensic significance.** With very large ledgers, trivial differences are significant. With small samples, large differences may not be.
- Every method rests on assumptions: random sampling, independence, adequate sample size, and in some tests approximate normality or equal variances. Violations change error rates.
- Running many tests produces false positives by chance. **Multiple-testing corrections** such as Bonferroni and Benjamini-Hochberg are needed when screening many vendors, accounts, or periods.
- In legal settings, the **transposed conditional** (confusing $P(\text{data}\mid H_0)$ with $P(H_0\mid\text{data})$) is a common and serious error.
- Results may vary with the software defaults (for example, which interval method or tie-handling rule is used), so report the method used.

### Foundations

#### Population, Sample, Parameter, Statistic

| Term | Meaning | Forensic Example |
| --- | --- | --- |
| Population | The full set of items of interest | All disbursements in a fiscal year |
| Sample | A subset actually examined | 200 randomly selected disbursements |
| Parameter | A fixed but unknown population quantity ($\mu$, $p$, $\sigma^2$) | The true exception rate $p$ |
| Statistic | A quantity computed from the sample ($\bar{x}$, $\hat{p}$, $s^2$) | Observed exception rate $\hat{p}$ |
| Estimator | The rule that produces the statistic | Sample proportion |
| Estimate | The realized value | $\hat{p}=0.07$ |

When an examiner has the **complete ledger**, there is no sampling error in describing that ledger. Inference is still meaningful when the question concerns the underlying **process** that generated the data (for example, "is the process producing more exceptions than the tolerable rate?"), which treats the ledger as one realization of that process. State clearly which question is being asked.

#### Sampling Distribution and Standard Error

The **sampling distribution** of a statistic is the distribution of its values across repeated samples of the same size from the same population. Its standard deviation is the **standard error (SE)**.

For the sample mean from independent observations with population standard deviation $\sigma$:

$$SE(\bar{x}) = \frac{\sigma}{\sqrt{n}}, \qquad \widehat{SE}(\bar{x}) = \frac{s}{\sqrt{n}}$$

For a sample proportion:

$$SE(\hat{p}) = \sqrt{\frac{p(1-p)}{n}}$$

When sampling without replacement from a finite population of size $N$, the standard error is reduced by the **finite population correction (FPC)**:

$$SE_{FPC} = SE \times \sqrt{\frac{N-n}{N-1}}$$

The FPC matters when the sample is a large share of the population (a common rule of thumb is more than about 5%).

#### The Central Limit Theorem

The **central limit theorem (CLT)** states that the mean of a large number of independent observations with finite variance is approximately normally distributed, whatever the shape of the underlying distribution. This justifies z- and t-based procedures for means in moderately large samples. The sample size needed depends on skewness. Heavily skewed or heavy-tailed monetary data may require far larger samples, and if the variance is infinite (a Pareto tail with shape parameter $\alpha\le 2$) the standard CLT does not apply. Check the approximation with a bootstrap or simulation when in doubt.

### Hypothesis Testing Framework

#### The Six-Step Procedure

1. **State the hypotheses.** $H_0$ is the default or "no effect" claim, and $H_1$ is the claim of interest.
2. **Choose the significance level** $\alpha$, the tolerated probability of a false alarm, before looking at the data.
3. **Select the test** that matches the data type, design, and assumptions.
4. **Compute the test statistic** from the sample.
5. **Obtain the p-value** (or compare with the critical value).
6. **Decide and interpret.** Report the estimate, its confidence interval, and the practical meaning, not only "reject" or "do not reject".

#### Null and Alternative Hypotheses

| Form | $H_0$ | $H_1$ | Forensic Use |
| --- | --- | --- | --- |
| Two-sided | $\theta=\theta_0$ | $\theta\ne\theta_0$ | Any departure from expectation matters (for example, a mean differs in either direction) |
| Right-tailed | $\theta\le\theta_0$ | $\theta>\theta_0$ | Exception rate exceeds the tolerable rate |
| Left-tailed | $\theta\ge\theta_0$ | $\theta<\theta_0$ | Recovery or collection rate falls below a standard |

Choose one-sided versus two-sided **before** viewing the data. A one-sided test splits no probability into the opposite tail, so it is more powerful in the stated direction and cannot detect departures in the other.

#### Test Statistics

| Setting | Statistic | Reference Distribution |
| --- | --- | --- |
| Mean, $\sigma$ known | $Z=\dfrac{\bar{x}-\mu_0}{\sigma/\sqrt{n}}$ | Standard normal |
| Mean, $\sigma$ unknown | $T=\dfrac{\bar{x}-\mu_0}{s/\sqrt{n}}$ | Student's t, $n-1$ degrees of freedom |
| Two independent means (Welch) | $T=\dfrac{\bar{x}_1-\bar{x}_2}{\sqrt{s_1^2/n_1+s_2^2/n_2}}$ | Approximate t with Welch-Satterthwaite degrees of freedom |
| Paired means | $T=\dfrac{\bar{d}}{s_d/\sqrt{n}}$ | t, $n-1$ degrees of freedom |
| One proportion | $Z=\dfrac{\hat{p}-p_0}{\sqrt{p_0(1-p_0)/n}}$ | Approximately standard normal for adequate $n$ |
| Two proportions | $Z=\dfrac{\hat{p}_1-\hat{p}_2}{\sqrt{\hat{p}(1-\hat{p})(1/n_1+1/n_2)}}$ | Approximately standard normal |
| Goodness of fit | $\chi^2=\sum\dfrac{(O_i-E_i)^2}{E_i}$ | Chi-square, $k-1-m$ degrees of freedom ($m$ estimated parameters) |
| Independence in a table | $\chi^2=\sum\dfrac{(O_{ij}-E_{ij})^2}{E_{ij}}$, with $E_{ij}=\dfrac{R_i C_j}{N}$ | Chi-square, $(r-1)(c-1)$ degrees of freedom |
| One variance | $\chi^2=\dfrac{(n-1)s^2}{\sigma_0^2}$ | Chi-square, $n-1$ degrees of freedom |
| Equal variances | $F=\dfrac{s_1^2}{s_2^2}$ | F, $(n_1-1,\;n_2-1)$ degrees of freedom |

The Welch-Satterthwaite degrees of freedom are:

$$\nu = \frac{\left(\dfrac{s_1^2}{n_1}+\dfrac{s_2^2}{n_2}\right)^2}{\dfrac{(s_1^2/n_1)^2}{n_1-1}+\dfrac{(s_2^2/n_2)^2}{n_2-1}}$$

The Welch version does not assume equal variances and is generally the safer default for two-sample mean comparisons.

#### The p-Value

The **p-value** is the probability, computed assuming $H_0$ is true, of obtaining a test statistic at least as extreme as the one observed. For a two-sided t-test:

$$p = 2\,P\left(T_{\nu} \ge \lvert t_{obs}\rvert\right)$$

| Common Misreading | Correct Reading |
| --- | --- |
| "p = 0.03 means a 3% chance that $H_0$ is true" | The p-value is computed assuming $H_0$ is true. It is not the probability of $H_0$ |
| "p > 0.05 means no difference exists" | It means the data did not provide enough evidence. The test may lack power |
| "p < 0.05 means the effect is important" | It says nothing about size. Examine the estimate and its interval |
| "p = 0.04 and p = 0.06 are fundamentally different" | The 0.05 threshold is a convention, and nearby p-values carry similar evidence |
| "A significant result will replicate with 95% probability" | Replication depends on the true effect size and power |

The American Statistical Association's 2016 statement on p-values makes these same points: p-values do not measure the probability that a hypothesis is true, and scientific or business conclusions should not rest solely on whether a p-value passes a threshold.

#### Decision Errors, Power, and Effect Size

|  | $H_0$ True | $H_0$ False |
| --- | --- | --- |
| Reject $H_0$ | **Type I error** (false alarm), probability $\alpha$ | Correct. Probability $1-\beta$ is the **power** |
| Do not reject $H_0$ | Correct | **Type II error** (missed detection), probability $\beta$ |

Power depends on four quantities: the significance level $\alpha$, the sample size $n$, the true effect size, and the variability of the data. Raising any of $\alpha$, $n$, or the true effect size, or lowering variability, raises power.

**Forensic costs are asymmetric.** A Type I error means investigating a clean item or population, which wastes resources. A Type II error means missing a real irregularity. Choose $\alpha$ and sample size with both costs in mind, and design for adequate power before collecting the sample.

**Effect size** measures the magnitude of a departure in a unit-free way. For two means, Cohen's $d$ is:

$$d = \frac{\bar{x}_1-\bar{x}_2}{s_p}, \qquad s_p=\sqrt{\frac{(n_1-1)s_1^2+(n_2-1)s_2^2}{n_1+n_2-2}}$$

Values of about 0.2, 0.5, and 0.8 are conventionally called small, medium, and large. These labels are conventions from behavioral research and are not forensic standards, so also express effects in currency or rate terms that decision-makers understand.

### Confidence Intervals

#### Definition and Interpretation

A $(1-\alpha)$ confidence interval is computed by a procedure that, across repeated random samples, covers the true parameter in a fraction $(1-\alpha)$ of cases. Once a specific interval is calculated, it either contains the parameter or it does not. The correct statement is "the procedure used has 95% coverage", not "there is a 95% probability that this interval contains the parameter".

| Quantity | Interval | Notes |
| --- | --- | --- |
| Mean, $\sigma$ unknown | $\bar{x}\pm t_{\alpha/2,\,n-1}\dfrac{s}{\sqrt{n}}$ | Valid under approximate normality of $\bar{x}$ |
| Difference of two means (Welch) | $(\bar{x}_1-\bar{x}_2)\pm t_{\alpha/2,\,\nu}\sqrt{\dfrac{s_1^2}{n_1}+\dfrac{s_2^2}{n_2}}$ | $\nu$ from Welch-Satterthwaite |
| Proportion (Wald) | $\hat{p}\pm z_{\alpha/2}\sqrt{\dfrac{\hat{p}(1-\hat{p})}{n}}$ | Poor coverage for small $n$ or $\hat{p}$ near 0 or 1 |
| Proportion (Wilson score) | See below | Better coverage, recommended default |
| Proportion (Clopper-Pearson, exact) | Beta-distribution quantiles | Conservative, coverage at least $1-\alpha$ |
| Variance | $\left(\dfrac{(n-1)s^2}{\chi^2_{1-\alpha/2,\,n-1}},\;\dfrac{(n-1)s^2}{\chi^2_{\alpha/2,\,n-1}}\right)$ | Sensitive to non-normality |
| Any statistic (bootstrap) | Percentile or bias-corrected bootstrap interval | Useful for medians, ratios, and skewed data |

Here $\chi^2_{q,\,n-1}$ denotes the lower-tail quantile with probability $q$. The Wilson score interval for a proportion is:

$$\frac{\hat{p}+\dfrac{z^2}{2n}}{1+\dfrac{z^2}{n}} \;\pm\; \frac{z}{1+\dfrac{z^2}{n}}\sqrt{\frac{\hat{p}(1-\hat{p})}{n}+\frac{z^2}{4n^2}}$$

where $z=z_{\alpha/2}$.

**Zero exceptions.** If no exceptions are found in $n$ random items, the exact one-sided $(1-\alpha)$ upper bound on the exception rate is $1-\alpha^{1/n}$. At $\alpha=0.05$ this is approximately $3/n$ (the "rule of three"). An examiner who finds no exceptions in 150 items cannot rule out a true rate near 2%.

#### Precision and Sample Size

The half-width of a CI for a mean is approximately $t\cdot s/\sqrt{n}$. Precision improves with the square root of $n$, so **halving the interval width requires roughly four times the sample size**.

#### Duality Between Tests and Intervals

For the usual constructions (z, t, and score-based intervals), a two-sided level-$\alpha$ test of $H_0:\theta=\theta_0$ rejects exactly when $\theta_0$ lies outside the $(1-\alpha)$ interval. The interval carries more information than the test because it shows every null value that would not be rejected, and it reveals whether a non-significant result is imprecise (a wide interval) or genuinely close to the null (a narrow interval centered near it).

A one-sided test at level $\alpha$ corresponds to a one-sided bound at confidence $1-\alpha$, which is the same as a two-sided interval at confidence $1-2\alpha$ on the relevant side.

### Choosing a Test

| Question | Data Type | Suggested Test | Notes |
| --- | --- | --- | --- |
| One mean versus a benchmark | Continuous | One-sample t | Check skew. Consider a log transform or bootstrap for amounts |
| Two group means | Continuous, independent groups | Welch t | Use Mann-Whitney when strongly non-normal |
| Before-after on the same items | Continuous, paired | Paired t, or Wilcoxon signed-rank | Analyze differences |
| Distribution shift between groups | Continuous | Kolmogorov-Smirnov, Mann-Whitney, or permutation test | Mann-Whitney addresses stochastic ordering, not strictly means |
| Rate versus tolerable rate | Binary | Exact binomial, or one-proportion z | Prefer exact for small counts |
| Two rates | Binary | Two-proportion z, Fisher's exact for small counts | Fisher's exact for sparse tables |
| Counts across categories vs expectation | Categorical | Chi-square goodness of fit | Expected counts commonly at least 5 per cell |
| Association between categorical variables | Categorical | Chi-square test of independence, or Fisher's exact | Examples: vendor type vs approver |
| Variance or volatility | Continuous | Chi-square variance test, Levene's test | Variance tests are sensitive to non-normality |
| Event counts per period | Counts | Poisson or negative binomial tests | Check overdispersion |
| Many simultaneous tests | Any | Bonferroni, Holm, or Benjamini-Hochberg | Control the family-wise error or false discovery rate |

**Nonparametric and resampling methods.** The **Mann-Whitney U** (Wilcoxon rank-sum) and **Wilcoxon signed-rank** tests use ranks and tolerate non-normality. A **permutation test** reshuffles group labels many times to build the null distribution of any statistic directly. The **bootstrap** resamples the observed data with replacement to approximate a statistic's sampling distribution and form confidence intervals. These require few distributional assumptions but still assume exchangeability or independence, and the bootstrap can behave poorly for extreme statistics and very heavy tails.

### Worked Examples

#### Example 1: One-Sample t-Test and Interval for a Mean

**Example**

An examiner expects a category of purchase orders to average $1,150 per order. A random sample of $n=25$ orders has mean $\bar{x}=\$1{,}250$ and standard deviation $s=\$300$. Test $H_0:\mu=1150$ against $H_1:\mu\ne1150$ at $\alpha=0.05$.

$$SE = \frac{300}{\sqrt{25}} = 60 \qquad t=\frac{1250-1150}{60}=1.667 \qquad df=24$$

The critical value is $t_{0.025,\,24}=2.064$. The 95% interval is:

$$1250 \pm 2.064(60) = 1250 \pm 123.8 \Rightarrow (1{,}126.2,\; 1{,}373.8)$$

**Output**

| Quantity | Value |
| --- | --- |
| Test statistic | $t=1.667$ with 24 degrees of freedom |
| Two-sided p-value | about 0.11 |
| Decision at $\alpha=0.05$ | Do not reject $H_0$ |
| 95% CI for the mean | ($1,126.2, $1,373.8) |

**Interpretation.** The interval contains $1,150, which agrees with the test. It also extends well above the benchmark, to about $224 over, so the result is imprecise and not evidence that the true mean equals $1,150. A sample of about 71 orders would be needed to detect a $100 difference with 80% power at $\alpha=0.05$ (two-sided), assuming $\sigma=300$. The calculation is in the sample-size example below.

#### Example 2: Exception Rate Versus a Tolerable Rate

**Example**

A control is tolerated if its exception rate is at most 4%. In a random sample of $n=200$ transactions, 14 exceptions are found ($\hat{p}=0.07$). Test $H_0:p\le0.04$ against $H_1:p>0.04$ at $\alpha=0.05$.

$$z=\frac{0.07-0.04}{\sqrt{0.04(0.96)/200}}=\frac{0.03}{0.013856}=2.165$$

The one-sided p-value is $P(Z\ge2.165)\approx0.015$.

Wilson 95% interval: the center is $\dfrac{0.07+0.009604}{1.019208}=0.0781$ and the half-width is $\dfrac{1.96\sqrt{0.000349510}}{1.019208}=0.03595$, giving approximately $(0.042,\;0.114)$.

**Output**

| Quantity | Value |
| --- | --- |
| Observed rate | 7.0% (14 of 200) |
| z statistic | 2.165 |
| One-sided p-value (normal approximation) | about 0.015 |
| Decision at $\alpha=0.05$ | Reject $H_0$: evidence the rate exceeds 4% |
| 95% Wilson interval | about (4.2%, 11.4%) |

**Interpretation.** Under random sampling, the data are not compatible with a true rate at or below 4%. The interval shows the rate could plausibly be anywhere from about 4% to 11%, so the extent of the problem is still uncertain. With only 14 exceptions the normal approximation is rough, so confirm with the exact binomial test (the code below computes it).

**Power of this design.** If the true rate were 7%, the test rejects when $\hat{p}>0.04+1.645(0.013856)=0.0628$. Under $p=0.07$ the standard error is $\sqrt{0.07(0.93)/200}=0.01804$, so:

$$\text{Power}=P\left(Z>\frac{0.0628-0.07}{0.01804}\right)=P(Z>-0.40)\approx0.655$$

A sample of 200 would therefore detect a true 7% rate only about 65% of the time.

#### Example 3: Comparing Two Groups with Welch's t-Test

**Example**

Payments approved by Approver A ($n_1=40$) average $4,820 with $s_1=\$1{,}100$. Payments approved by Approver B ($n_2=35$) average $4,310 with $s_2=\$950$. Test $H_0:\mu_1=\mu_2$ at $\alpha=0.05$ (two-sided).

$$SE=\sqrt{\frac{1100^2}{40}+\frac{950^2}{35}}=\sqrt{30{,}250+25{,}785.7}=236.7$$



$$t=\frac{4820-4310}{236.7}=2.154 \qquad \nu\approx73$$

The critical value is about $t_{0.025,\,73}\approx1.993$, and the 95% interval for the difference is $510\pm1.993(236.7)=510\pm471.8$.

Pooled standard deviation: $s_p=\sqrt{\dfrac{39(1{,}210{,}000)+34(902{,}500)}{73}}\approx1{,}033$, so Cohen's $d=510/1033\approx0.49$.

**Output**

| Quantity | Value |
| --- | --- |
| Difference in means | $510 |
| Welch t | 2.154 (about 73 degrees of freedom) |
| Two-sided p-value | about 0.035 |
| 95% CI for the difference | about ($38, $982) |
| Cohen's $d$ | about 0.49 |

**Interpretation.** The difference is statistically significant at 5%, but the interval is wide, and its lower end is only $38. The two approvers may handle different vendor mixes or transaction types, so the difference is a prompt to stratify and investigate, not evidence of improper approval.

#### Example 4: Last-Digit Chi-Square Goodness of Fit

**Example**

For a field of unrounded transaction amounts, the final digit is expected to be approximately uniform (10% per digit). A sample of $n=500$ amounts gives these last-digit counts, with expected count $E=50$ per digit:

| Digit | 0 | 1 | 2 | 3 | 4 | 5 | 6 | 7 | 8 | 9 |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| Observed | 92 | 45 | 47 | 44 | 51 | 68 | 42 | 40 | 36 | 35 |

$$\chi^2=\frac{42^2}{50}+\frac{5^2}{50}+\frac{3^2}{50}+\frac{6^2}{50}+\frac{1^2}{50}+\frac{18^2}{50}+\frac{8^2}{50}+\frac{10^2}{50}+\frac{14^2}{50}+\frac{15^2}{50}=54.88$$

With $df=9$, the 5% critical value is 16.92 and the 0.1% critical value is 27.88.

**Output**

| Quantity | Value |
| --- | --- |
| $\chi^2$ | 54.88 with 9 degrees of freedom |
| p-value | far below 0.001 |
| Pattern | Large excesses at digits 0 (92 vs 50) and 5 (68 vs 50) |

**Interpretation.** The uniformity null is strongly rejected. Excess final digits of 0 and 5 are consistent with rounding, estimation, or manually keyed approximate figures. This is a lead for review of the source of those amounts. The test is valid only when natural uniformity of last digits is a reasonable expectation. Prices set from catalogs, fixed fees, and currency conversions can produce non-uniform digits legitimately.

#### Example 5: Sample Size and Power Planning

**Example**

*Mean.* To detect a difference of $\delta=\$100$ with $\sigma=\$300$, two-sided $\alpha=0.05$, and power 0.80:

$$n=\left(\frac{(z_{\alpha/2}+z_{\beta})\,\sigma}{\delta}\right)^2=\left(\frac{(1.960+0.842)(300)}{100}\right)^2=70.6\Rightarrow n=71$$

*Proportion.* To detect a true rate of $p_1=0.07$ against $p_0=0.04$ with one-sided $\alpha=0.05$ and power 0.80:

$$n=\frac{\left[z_{\alpha}\sqrt{p_0(1-p_0)}+z_{\beta}\sqrt{p_1(1-p_1)}\right]^2}{(p_1-p_0)^2}=\frac{\left[1.645(0.1960)+0.842(0.2551)\right]^2}{0.03^2}=320.5\Rightarrow n=321$$

**Output**

| Design | Required $n$ |
| --- | --- |
| Detect a $100 shift in mean (with $\sigma=300$) | 71 |
| Detect 7% versus a 4% tolerable rate | 321 |

These are normal-approximation formulas, so a small upward adjustment is advisable for the t-based version. The planned detectable effect should be the smallest effect that would matter to the engagement.

#### Example 6: Multiple Testing Across Many Vendors

**Example**

An analyst tests each of 50 vendors for an unusual mean invoice amount at $\alpha=0.05$. If no vendor is truly anomalous and the tests are independent, the probability of at least one false positive is:

$$1-(1-0.05)^{50}=1-0.0769=0.923$$

The Bonferroni threshold is $0.05/50=0.001$.

For a smaller illustration, ten sorted p-values are: 0.001, 0.008, 0.021, 0.030, 0.041, 0.19, 0.32, 0.55, 0.71, 0.88. The Benjamini-Hochberg procedure at a false discovery rate of $q=0.05$ compares the $i$-th smallest p-value with $(i/10)(0.05)$:

| Rank $i$ | p-value | BH threshold $(i/10)(0.05)$ | Pass? |
| --- | --- | --- | --- |
| 1 | 0.001 | 0.005 | Yes |
| 2 | 0.008 | 0.010 | Yes |
| 3 | 0.021 | 0.015 | No |
| 4 | 0.030 | 0.020 | No |
| 5 | 0.041 | 0.025 | No |

The largest rank that passes is $i=2$, so BH rejects the two smallest p-values.

**Output**

| Approach | Items flagged |
| --- | --- |
| Unadjusted at 0.05 | 5 |
| Bonferroni (threshold 0.005 for $m=10$) | 1 |
| Benjamini-Hochberg ($q=0.05$) | 2 |

Bonferroni controls the probability of **any** false positive and is the most conservative. Benjamini-Hochberg controls the expected **proportion** of false discoveries among flagged items and is usually more powerful for screening.

#### Example 7: What a Significant Result Means When True Problems Are Rare

**Example**

Suppose 5% of tested vendors are truly anomalous ($\pi=0.05$), the test has power 0.80, and $\alpha=0.05$. The probability that a significant vendor is truly anomalous is:

$$P(\text{true}\mid\text{significant})=\frac{0.80(0.05)}{0.80(0.05)+0.05(0.95)}=\frac{0.040}{0.0875}\approx0.457$$

**Output**

Only about 46% of "significant" vendors would be truly anomalous, and 54% would be false positives. This base-rate effect is why significant results in forensic screens are **investigative leads** and why the p-value cannot be read as the probability that a vendor is clean or guilty. The numbers are hypothetical.

### Python Implementation

```python
import numpy as np
from scipy import stats

# ---------- Means ----------
def t_confint(x, conf=0.95):
    x = np.asarray(x, float)
    x = x[~np.isnan(x)]
    n = len(x)
    se = x.std(ddof=1) / np.sqrt(n)
    tcrit = stats.t.ppf(1 - (1 - conf) / 2, n - 1)
    return x.mean() - tcrit * se, x.mean() + tcrit * se

def one_sample_t_summary(mean, sd, n, mu0, conf=0.95):
    se = sd / np.sqrt(n)
    t = (mean - mu0) / se
    df = n - 1
    p = 2 * stats.t.sf(abs(t), df)
    tcrit = stats.t.ppf(1 - (1 - conf) / 2, df)
    return {"t": t, "df": df, "p_two_sided": p,
            "ci": (mean - tcrit * se, mean + tcrit * se)}

def welch_summary(m1, s1, n1, m2, s2, n2, conf=0.95):
    v1, v2 = s1**2 / n1, s2**2 / n2
    se = np.sqrt(v1 + v2)
    t = (m1 - m2) / se
    df = (v1 + v2) ** 2 / (v1**2 / (n1 - 1) + v2**2 / (n2 - 1))
    p = 2 * stats.t.sf(abs(t), df)
    tcrit = stats.t.ppf(1 - (1 - conf) / 2, df)
    sp = np.sqrt(((n1 - 1) * s1**2 + (n2 - 1) * s2**2) / (n1 + n2 - 2))
    diff = m1 - m2
    return {"diff": diff, "t": t, "df": df, "p_two_sided": p,
            "ci": (diff - tcrit * se, diff + tcrit * se), "cohens_d": diff / sp}

def fpc(N, n):
    """Finite population correction factor applied to a standard error."""
    return np.sqrt((N - n) / (N - 1))

# ---------- Proportions ----------
def proportion_z_test(x, n, p0, alternative="greater"):
    phat = x / n
    z = (phat - p0) / np.sqrt(p0 * (1 - p0) / n)
    if alternative == "greater":
        p = stats.norm.sf(z)
    elif alternative == "less":
        p = stats.norm.cdf(z)
    else:
        p = 2 * stats.norm.sf(abs(z))
    return z, p

def exact_binom_p(x, n, p0, alternative="greater"):
    """Exact binomial test (requires SciPy >= 1.7 for binomtest)."""
    return stats.binomtest(x, n, p0, alternative=alternative).pvalue

def wilson_ci(x, n, conf=0.95):
    z = stats.norm.ppf(1 - (1 - conf) / 2)
    p = x / n
    denom = 1 + z**2 / n
    center = (p + z**2 / (2 * n)) / denom
    half = z * np.sqrt(p * (1 - p) / n + z**2 / (4 * n**2)) / denom
    return center - half, center + half

def clopper_pearson_ci(x, n, conf=0.95):
    a = 1 - conf
    lo = 0.0 if x == 0 else stats.beta.ppf(a / 2, x, n - x + 1)
    hi = 1.0 if x == n else stats.beta.ppf(1 - a / 2, x + 1, n - x)
    return lo, hi

def exact_upper_bound(x, n, conf=0.95):
    """One-sided exact upper confidence bound for a binomial proportion."""
    return 1.0 if x == n else stats.beta.ppf(conf, x + 1, n - x)

# ---------- Categorical ----------
def last_digit_test(int_amounts):
    """Chi-square test that final digits are uniform. Assumes amounts with natural, unrounded digits."""
    digits = np.abs(np.asarray(int_amounts, dtype=np.int64)) % 10
    obs = np.bincount(digits, minlength=10)
    return stats.chisquare(obs)          # expected counts default to uniform

def independence_test(table):
    chi2, p, dof, expected = stats.chi2_contingency(np.asarray(table), correction=False)
    return {"chi2": chi2, "p": p, "dof": dof, "min_expected": expected.min()}

# ---------- Resampling ----------
def bootstrap_ci(x, stat=np.median, B=10000, conf=0.95, seed=0):
    rng = np.random.default_rng(seed)
    x = np.asarray(x, float)
    boots = np.array([stat(rng.choice(x, size=len(x), replace=True)) for _ in range(B)])
    a = (1 - conf) / 2
    return tuple(np.quantile(boots, [a, 1 - a]))

def permutation_test(a, b, B=20000, seed=0):
    """Two-sided permutation test for a difference in means."""
    rng = np.random.default_rng(seed)
    a, b = np.asarray(a, float), np.asarray(b, float)
    obs = a.mean() - b.mean()
    pooled = np.concatenate([a, b])
    na, count = len(a), 0
    for _ in range(B):
        rng.shuffle(pooled)
        d = pooled[:na].mean() - pooled[na:].mean()
        if abs(d) >= abs(obs):
            count += 1
    return obs, (count + 1) / (B + 1)    # add-one correction avoids p = 0

# ---------- Power and sample size ----------
def n_for_mean(sigma, delta, alpha=0.05, power=0.80, two_sided=True):
    za = stats.norm.ppf(1 - alpha / 2) if two_sided else stats.norm.ppf(1 - alpha)
    zb = stats.norm.ppf(power)
    return int(np.ceil(((za + zb) * sigma / delta) ** 2))

def n_for_proportion(p0, p1, alpha=0.05, power=0.80):
    """One-sided, normal approximation."""
    za, zb = stats.norm.ppf(1 - alpha), stats.norm.ppf(power)
    num = (za * np.sqrt(p0 * (1 - p0)) + zb * np.sqrt(p1 * (1 - p1))) ** 2
    return int(np.ceil(num / (p1 - p0) ** 2))

def power_proportion(p0, p1, n, alpha=0.05):
    """Power of the one-sided z test of H0: p <= p0 when the true rate is p1."""
    crit = p0 + stats.norm.ppf(1 - alpha) * np.sqrt(p0 * (1 - p0) / n)
    se1 = np.sqrt(p1 * (1 - p1) / n)
    return stats.norm.sf((crit - p1) / se1)

# ---------- Multiple testing ----------
def bonferroni(pvals, alpha=0.05):
    p = np.asarray(pvals, float)
    return p <= alpha / len(p)

def benjamini_hochberg(pvals, q=0.05):
    p = np.asarray(pvals, float)
    m = len(p)
    order = np.argsort(p)
    passed = p[order] <= q * np.arange(1, m + 1) / m
    reject = np.zeros(m, dtype=bool)
    if passed.any():
        k = np.max(np.where(passed)[0]) + 1
        reject[order[:k]] = True
    return reject

if __name__ == "__main__":
    print(one_sample_t_summary(1250, 300, 25, 1150))      # t about 1.667, CI about (1126, 1374)
    print(welch_summary(4820, 1100, 40, 4310, 950, 35))   # t about 2.154, df about 73
    print(proportion_z_test(14, 200, 0.04))               # z about 2.165
    print(exact_binom_p(14, 200, 0.04))                   # exact p-value for comparison
    print(wilson_ci(14, 200))                             # about (0.042, 0.114)
    print(n_for_mean(300, 100), n_for_proportion(0.04, 0.07))   # 71, 321
    print(round(power_proportion(0.04, 0.07, 200), 3))    # about 0.655
    p10 = [0.001, 0.008, 0.021, 0.030, 0.041, 0.19, 0.32, 0.55, 0.71, 0.88]
    print(benjamini_hochberg(p10).sum(), bonferroni(p10).sum())   # 2, 1
```

**Usage Notes**

- Reproduce the hand calculations in the worked examples as a first check. Small differences from rounding are expected.
- `stats.binomtest` requires SciPy 1.7 or later. Function names and defaults can differ across library versions.
- Interval methods differ across software packages. State whether a Wald, Wilson, or Clopper-Pearson interval is used.
- `last_digit_test` assumes the amounts have no systematic rounding and span enough magnitude that the last digit is uninformative about the value.
- Bootstrap and permutation results depend on the random seed and number of resamples. Record both.
- Verify that sampling was random and that the sample is independent before relying on any p-value or interval.

### Inference Workflow

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 330" width="640" height="330" role="img" aria-label="Rejection regions of a two-sided test (svg_diagram)">
<title>Two-Sided Test Rejection Regions and Confidence Region (svg_diagram)</title>
<rect x="0" y="0" width="640" height="330" fill="#ffffff" />
<text x="320" y="26" font-family="Arial, sans-serif" font-size="16" font-weight="bold" text-anchor="middle" fill="#1a1a1a">Sampling Distribution Under the Null Hypothesis (svg_diagram)</text>
<polygon points="80,250 80,248.1 120,242.5 160,227.0 163.2,225.1 163.2,250" fill="#f6c6c0" stroke="none" />
<polygon points="476.8,250 476.8,225.1 480,227.0 520,242.5 560,248.1 560,250" fill="#f6c6c0" stroke="none" />
<polygon points="163.2,250 163.2,225.1 200,194.8 240,146.9 280,100.0 320,80 360,100.0 400,146.9 440,194.8 476.8,225.1 476.8,250" fill="#dbe9f6" fill-opacity="0.7" stroke="none" />
<polyline points="80,248.1 120,242.5 160,227.0 200,194.8 240,146.9 280,100.0 320,80 360,100.0 400,146.9 440,194.8 480,227.0 520,242.5 560,248.1" fill="none" stroke="#1f5f8b" stroke-width="2.5" />
<line x1="60" y1="250" x2="580" y2="250" stroke="#444444" stroke-width="1.5" />
<line x1="163.2" y1="250" x2="163.2" y2="205" stroke="#444444" stroke-width="1.5" stroke-dasharray="5,4" />
<line x1="476.8" y1="250" x2="476.8" y2="205" stroke="#444444" stroke-width="1.5" stroke-dasharray="5,4" />
<line x1="320" y1="250" x2="320" y2="80" stroke="#444444" stroke-width="1" stroke-dasharray="3,4" />
<text x="163" y="268" font-family="Arial, sans-serif" font-size="12" text-anchor="middle" fill="#1a1a1a">-1.96</text>
<text x="320" y="268" font-family="Arial, sans-serif" font-size="12" text-anchor="middle" fill="#1a1a1a">0</text>
<text x="477" y="268" font-family="Arial, sans-serif" font-size="12" text-anchor="middle" fill="#1a1a1a">+1.96</text>
<text x="320" y="288" font-family="Arial, sans-serif" font-size="12" text-anchor="middle" fill="#1a1a1a">Test statistic (standardized)</text>
<text x="110" y="205" font-family="Arial, sans-serif" font-size="12" font-weight="bold" text-anchor="middle" fill="#1a1a1a">Reject H0</text>
<text x="110" y="221" font-family="Arial, sans-serif" font-size="11" text-anchor="middle" fill="#1a1a1a">area 0.025</text>
<text x="530" y="205" font-family="Arial, sans-serif" font-size="12" font-weight="bold" text-anchor="middle" fill="#1a1a1a">Reject H0</text>
<text x="530" y="221" font-family="Arial, sans-serif" font-size="11" text-anchor="middle" fill="#1a1a1a">area 0.025</text>
<text x="320" y="150" font-family="Arial, sans-serif" font-size="13" font-weight="bold" text-anchor="middle" fill="#1a1a1a">Do not reject H0</text>
<text x="320" y="168" font-family="Arial, sans-serif" font-size="12" text-anchor="middle" fill="#1a1a1a">central 95% of the null distribution</text>
<text x="320" y="312" font-family="Arial, sans-serif" font-size="12" text-anchor="middle" fill="#1a1a1a">Two-sided level 0.05. Failing to reject is not proof that H0 is true</text>
</svg>

```mermaid
flowchart TD
    A["Define the forensic question and population"] --> B["State H0 and H1, choose alpha and one or two sided"]
    B --> C["Plan sample size and power before sampling"]
    C --> D["Draw a random sample and check data quality"]
    D --> E{"Data type"}
    E -->|"Continuous"| F{"Roughly symmetric, adequate n?"}
    E -->|"Binary"| G["Exact binomial or Wilson interval"]
    E -->|"Categorical counts"| H["Chi-square or Fisher exact"]
    F -->|"Yes"| I["t test or Welch t test with CI"]
    F -->|"No"| J["Transform, rank test, permutation, or bootstrap"]
    I --> K["Compute statistic, p-value, and interval"]
    J --> K
    G --> K
    H --> K
    K --> L{"Many tests run?"}
    L -->|"Yes"| M["Adjust: Bonferroni, Holm, or Benjamini-Hochberg"]
    L -->|"No"| N["Interpret estimate, interval, and effect size"]
    M --> N
    N --> O["Trace flagged items to source documents"]
    O --> P["Document method, assumptions, and limitations"]
```

#### Step-by-Step Application

1. **Frame the question** in terms of a parameter that matters (a rate, a mean difference, a distribution) and a decision that depends on it.
2. **Define the population and sampling frame**, and confirm that the frame is complete and reconciled to control totals.
3. **Specify $H_0$, $H_1$, and $\alpha$** in advance. For audit-style conclusions, express $H_0$ as "the rate is at most the tolerable rate" so that evidence must be shown to reject it.
4. **Plan power.** Compute the sample size needed to detect the smallest important effect.
5. **Sample randomly**, and record the selection method and seed.
6. **Check assumptions**: independence, outliers, skewness, minimum expected counts, and equal variances where relevant.
7. **Compute the estimate, interval, test statistic, and p-value.** Prefer exact or robust methods when assumptions are doubtful.
8. **Adjust for multiplicity** when the analysis involves many comparisons.
9. **Interpret in context**: report effect size in business units, note the interval width, and avoid treating non-significance as proof of no problem.
10. **Document** the data extraction, software versions, parameters, and any exclusions so the work is reproducible and defensible.

### Hypothesis Testing in Forensic Contexts

| Forensic Question | Hypothesis Setup | Typical Method |
| --- | --- | --- |
| Does the control exception rate exceed the tolerable level? | $H_0:p\le p_{tol}$ vs $H_1:p>p_{tol}$ | Exact binomial test; one-sided upper confidence bound compared with the tolerable rate |
| Do two approvers, branches, or periods differ in average amount? | $H_0:\mu_1=\mu_2$ | Welch t-test, Mann-Whitney U, or permutation test |
| Did a control change reduce exceptions? | $H_0:p_{before}=p_{after}$ | Two-proportion z-test or Fisher's exact test |
| Are final digits in a field consistent with natural data? | $H_0$: digits uniform | Chi-square goodness of fit |
| Is the first-digit pattern of a population consistent with an expected law? | $H_0$: observed frequencies match the specified distribution | Chi-square or z-tests on digit proportions |
| Is mean discretionary accrual different from zero in an event sample? | $H_0:\mu=0$ | One-sample t-test, with robustness checks for outliers |
| Is a vendor's activity count unusual relative to its history? | $H_0:\lambda=\lambda_0$ | Poisson or negative binomial tail probability |
| Is vendor category associated with payment method? | $H_0$: independence | Chi-square test of independence |
| Is reported revenue growth out of line with peers or cash receipts? | $H_0:\rho=0$ or $H_0:\mu_{diff}=0$ | Correlation test, paired t-test, or bootstrap |
| What is the plausible range of the total misstatement? | Estimation, not testing | Confidence interval around an estimate (extrapolating sample findings to the population) |

#### Reporting Standards for Expert Work

- State the hypotheses, assumptions, sampling method, test, software, and parameters.
- Give point estimates and intervals, not only p-values.
- Distinguish statistical conclusions from forensic or legal conclusions. A test addresses data compatibility with a model, not guilt, intent, or causation.
- Disclose multiple testing, exploratory analyses, and data exclusions.
- Avoid the transposed conditional. Say "if the process were normal, results this extreme would occur about 1.5% of the time", not "there is a 98.5% chance of wrongdoing".
- In litigation, courts commonly look at whether a method has been tested and its known or potential error rate, so state error rates and limitations clearly. Admissibility standards vary by jurisdiction, so verify the applicable rules.

### Limitations and Pitfalls

#### Statistical Issues

- **Non-random samples.** Judgmental or convenience samples do not support the probability statements that the formulas assume.
- **Dependence.** Transactions from the same vendor, approver, or period are often correlated, so independence-based standard errors understate uncertainty.
- **Non-normality and heavy tails.** Amounts are usually right-skewed. t-intervals on raw skewed amounts may have poor coverage in modest samples. Consider logs, robust methods, or bootstrap intervals.
- **Outliers.** A few extreme values can dominate a mean and its variance. Report results with and without them and understand why they are there.
- **Small expected counts.** Chi-square approximations require adequate expected counts. Use exact tests for sparse tables.
- **Large-sample significance.** With hundreds of thousands of records, trivial departures are significant. Judge relevance by effect size and interval.
- **Peeking and optional stopping.** Looking at results repeatedly and stopping when they become significant inflates false-positive rates.
- **Multiple comparisons and data dredging.** Searching across many subsets until something is significant produces false findings. Pre-specify tests or adjust.
- **Estimated null parameters.** Fitting a distribution to the same data and then testing the fit with the standard KS test makes it too lenient, so use corrections such as Lilliefors or a parametric bootstrap.

#### Interpretation Issues

- **Not rejecting is not accepting.** Low power produces many non-significant results.
- **Intervals are not probability statements about the parameter** in the frequentist framework. Describe the procedure's coverage.
- **Statistical versus practical significance.** Always translate effects into currency or rate terms.
- **Base-rate effects.** When true irregularities are rare, a large share of significant results will be false positives.
- **Legal and ethical care.** Statistical flags are leads for corroboration with documents, interviews, and system data. They should not be presented as proof of intent.

### Practical Checklist

| Question | What to Verify |
| --- | --- |
| Is the question precise? | Parameter, population, direction (one- or two-sided) |
| Are hypotheses set in advance? | $H_0$, $H_1$, $\alpha$ documented before analysis |
| Is the sample random and adequate? | Selection method, frame completeness, power calculation |
| Are assumptions checked? | Independence, outliers, skew, expected counts, equal variances |
| Is the method appropriate? | Exact or robust methods for small, skewed, or sparse data |
| Are intervals reported? | CI with method named (Wilson, Clopper-Pearson, bootstrap, t) |
| Is effect size meaningful? | Difference in currency or rate terms, Cohen's $d$ where useful |
| Is multiplicity addressed? | Bonferroni, Holm, or Benjamini-Hochberg when screening many items |
| Are base rates considered? | Expected share of true positives among flagged items |
| Is the conclusion proportionate? | Avoid proof language, state limitations, and corroborate |
| Is the work reproducible? | Software and library versions, seeds, parameters, extraction rules |

**Conclusion**

Hypothesis testing and confidence intervals convert sample evidence into quantified statements about populations and processes. A test measures how surprising the data would be under a stated default claim. An interval shows the size of the effect and the precision of the estimate. In forensic accounting, the greatest value comes from sound design: random samples, pre-specified hypotheses, adequate power, robust methods for skewed monetary data, and adjustments for the many comparisons that screening involves. Results should be read as probabilistic evidence. Non-significant results do not establish that no problem exists, and significant results do not establish intent or wrongdoing. Documented effect sizes, intervals, and limitations make the findings defensible, and corroboration from source documents and other analyses turns statistical leads into conclusions.

**Related Topics**

- Sampling methods: attribute, discovery, and monetary unit sampling
- Descriptive statistics and probability distributions
- Benford's Law and digit-based tests
- Regression analysis and residual diagnostics
- Nonparametric tests and permutation methods
- Bootstrap and resampling inference
- Multiple testing corrections and false discovery rate control
- Bayesian inference and posterior probabilities for exception rates
- Statistical power analysis and sample size planning
- Presenting statistical evidence in litigation and regulatory proceedings
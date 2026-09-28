## Hypothesis Testing and Confidence Intervals


### Overview

Hypothesis testing and confidence intervals provide the formal statistical framework for drawing conclusions from sample data while quantifying uncertainty. In predictive maintenance, these tools answer questions such as whether a new sensor calibration procedure changes readings significantly, whether a maintenance intervention measurably reduced failure rates, or how confident to be in an estimated mean time between failures — moving beyond point estimates to statistically defensible claims.

### The Logic of Hypothesis Testing

**Key Points**

Hypothesis testing evaluates whether observed data provides sufficient evidence against a default assumption (the **null hypothesis**, $H_0$) in favor of an alternative claim ($H_1$ or $H_a$).

- **Null hypothesis ($H_0$)**: the default, no-effect, or no-difference assumption (e.g., "the new lubricant does not change bearing temperature").
- **Alternative hypothesis ($H_1$)**: the claim being tested (e.g., "the new lubricant changes bearing temperature").
- **Test statistic**: a value computed from sample data used to decide between $H_0$ and $H_1$.
- **p-value**: the probability of observing a test statistic at least as extreme as the one computed, assuming $H_0$ is true.
- **Significance level ($\alpha$)**: the pre-specified threshold (commonly 0.05) below which the p-value leads to rejecting $H_0$.

**Decision Rule**: reject $H_0$ if $p\text{-value} < \alpha$; otherwise, fail to reject $H_0$ (which is not the same as proving $H_0$ true).

### Type I and Type II Errors

|  | $H_0$ True | $H_0$ False |
| --- | --- | --- |
| **Reject $H_0$** | Type I Error (false positive), probability $\alpha$ | Correct decision (true positive), probability = power |
| **Fail to Reject $H_0$** | Correct decision (true negative) | Type II Error (false negative), probability $\beta$ |

**Statistical Power**: $1-\beta$, the probability of correctly rejecting a false null hypothesis.

In predictive maintenance, this maps directly onto alarm design: a **Type I error** is a false alarm (flagging a healthy machine as faulty based on a statistical test of sensor deviation), while a **Type II error** is a missed detection (failing to flag a genuinely developing fault). [Inference] The appropriate balance between these error types is generally a domain-specific engineering and business decision rather than a purely statistical one, since the cost of a missed catastrophic failure often differs substantially from the cost of an unnecessary inspection triggered by a false alarm.

Below is an SVG diagram illustrating Type I and Type II error regions on overlapping distributions:

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 460 220">
<text x="10" y="20" font-family="sans-serif" font-size="14" font-weight="bold">Type I / Type II Error Regions (svg_diagram)</text>
<path d="M 40 180 Q 120 40 200 180" fill="#4a90d9" fill-opacity="0.2" stroke="#4a90d9" stroke-width="2" />
<text x="90" y="200" font-family="sans-serif" font-size="10" fill="#4a90d9">H0: healthy distribution</text>
<path d="M 160 180 Q 280 60 400 180" fill="#e08a2f" fill-opacity="0.2" stroke="#e08a2f" stroke-width="2" />
<text x="290" y="200" font-family="sans-serif" font-size="10" fill="#c0691a">H1: faulty distribution</text>
<line x1="220" y1="30" x2="220" y2="185" stroke="#333" stroke-dasharray="4,3" />
<text x="225" y="40" font-family="sans-serif" font-size="10">decision threshold</text>
<text x="180" y="100" font-family="sans-serif" font-size="9" fill="#c0392b">Type I (α)</text>
<text x="200" y="150" font-family="sans-serif" font-size="9" fill="#8e44ad">Type II (β)</text>
</svg>

### Common Hypothesis Tests

**One-Sample t-test**

Tests whether a sample mean differs significantly from a known/hypothesized value.

$$t = \frac{\bar{x} - \mu_0}{s/\sqrt{n}}$$

```python
from scipy import stats

# Test whether current average bearing temperature differs from the historical baseline of 75°C
t_stat, p_value = stats.ttest_1samp(current_readings, popmean=75.0)
```

**Two-Sample t-test**

Tests whether two independent group means differ significantly.

```python
# Compare vibration levels before vs. after a lubrication maintenance intervention
t_stat, p_value = stats.ttest_ind(before_maintenance, after_maintenance, equal_var=False)
```

**Paired t-test**

Used when the same units are measured twice (e.g., same machines, before and after), accounting for the correlation between paired observations.

```python
t_stat, p_value = stats.ttest_rel(before_maintenance, after_maintenance)
```

**Chi-Square Test of Independence**

Tests whether two categorical variables are independent — e.g., whether fault type is independent of machine manufacturer.

```python
contingency_table = pd.crosstab(df["fault_type"], df["manufacturer"])
chi2_stat, p_value, dof, expected = stats.chi2_contingency(contingency_table)
```

**ANOVA (Analysis of Variance)**

Tests whether means differ across more than two groups — e.g., comparing average vibration across three or more machine models.

```python
f_stat, p_value = stats.f_oneway(model_a_vibration, model_b_vibration, model_c_vibration)
```

[Fact] Each of these tests is documented to rely on specific underlying assumptions (e.g., the standard t-test assumes approximate normality and, in its equal-variance form, similar variances between groups) — violating these assumptions can compromise the validity of the resulting p-value, which is why assumption checks or non-parametric alternatives are often considered alongside the parametric test itself.

### Non-Parametric Alternatives

When normality assumptions are questionable (common for skewed sensor data like vibration amplitude):

```python
# Mann-Whitney U test: non-parametric alternative to two-sample t-test
u_stat, p_value = stats.mannwhitneyu(before_maintenance, after_maintenance)

# Wilcoxon signed-rank test: non-parametric alternative to paired t-test
w_stat, p_value = stats.wilcoxon(before_maintenance, after_maintenance)

# Kruskal-Wallis test: non-parametric alternative to one-way ANOVA
h_stat, p_value = stats.kruskal(model_a_vibration, model_b_vibration, model_c_vibration)
```

### Confidence Intervals

A confidence interval provides a range of plausible values for a population parameter, with an associated confidence level (commonly 95%) indicating the long-run proportion of such intervals that would contain the true parameter if the sampling procedure were repeated many times.

**CI for a Mean (large sample or known variance)**

$$\bar{x} \pm z_{\alpha/2}\frac{\sigma}{\sqrt{n}}$$

**CI for a Mean (small sample, unknown variance)**

$$\bar{x} \pm t_{\alpha/2, n-1}\frac{s}{\sqrt{n}}$$

```python
import numpy as np
from scipy import stats

sample = current_readings
mean = np.mean(sample)
sem = stats.sem(sample)  # standard error of the mean
ci = stats.t.interval(confidence=0.95, df=len(sample)-1, loc=mean, scale=sem)
```

**Interpretation Caution**: a 95% confidence interval does **not** mean "there is a 95% probability the true parameter lies in this specific interval." The correct frequentist interpretation is that if the sampling and interval-construction procedure were repeated many times, approximately 95% of the resulting intervals would contain the true parameter.

### Bootstrap Confidence Intervals

For statistics without a simple analytical formula (e.g., the median, or a complex derived metric), bootstrap resampling provides an empirical confidence interval.

```python
import numpy as np

def bootstrap_ci(data, statistic_fn, n_bootstrap=10000, ci=0.95):
    boot_stats = [statistic_fn(np.random.choice(data, size=len(data), replace=True)) for _ in range(n_bootstrap)]
    lower = np.percentile(boot_stats, (1-ci)/2 * 100)
    upper = np.percentile(boot_stats, (1+ci)/2 * 100)
    return lower, upper

median_ci = bootstrap_ci(df["vibration_rms"].values, np.median)
```

[Fact] Bootstrap resampling is a documented non-parametric method that estimates the sampling distribution of a statistic by repeatedly resampling the observed data with replacement, making it applicable to statistics for which no closed-form standard error formula exists.

Below is a Mermaid diagram (fenced per specification) illustrating a hypothesis testing decision workflow for evaluating a maintenance intervention:

```mermaid
flowchart TD
    A[Collect Before/After Vibration Data] --> B{Data Approximately Normal?}
    B -->|Yes, Paired Samples| C[Paired t-test]
    B -->|No, Paired Samples| D[Wilcoxon Signed-Rank Test]
    B -->|Yes, Independent Samples| E[Two-Sample t-test]
    B -->|No, Independent Samples| F[Mann-Whitney U Test]
    C --> G[Compute p-value]
    D --> G
    E --> G
    F --> G
    G --> H{p-value less than alpha?}
    H -->|Yes| I[Reject H0: Intervention Had Significant Effect]
    H -->|No| J[Fail to Reject H0: Insufficient Evidence of Effect]
```

### Multiple Comparisons Problem

Running many hypothesis tests simultaneously (e.g., testing every sensor against a fault label individually) inflates the overall false-positive rate.

**Bonferroni Correction**

$$\alpha_{\text{adjusted}} = \frac{\alpha}{m}$$

where $m$ is the number of tests performed.

```python
from statsmodels.stats.multitest import multipletests

p_values = [0.01, 0.04, 0.03, 0.20, 0.001]  # one p-value per sensor tested
reject, p_adjusted, _, _ = multipletests(p_values, alpha=0.05, method="bonferroni")
```

[Inference] Bonferroni correction is generally considered conservative (reducing statistical power more than necessary) when many tests are performed, which is why less conservative alternatives such as the Benjamini-Hochberg procedure (controlling the false discovery rate rather than the family-wise error rate) are often preferred when screening many candidate sensor features simultaneously against a fault label, though the appropriate correction method depends on the relative cost of false positives versus false negatives in the specific screening context.

### Worked Example: Testing a Maintenance Intervention

A plant applies a new lubrication schedule to 20 pumps and measures average vibration RMS before and after, over a comparable time window:

```python
before = np.array([2.8, 3.1, 2.9, 3.4, 2.7, 3.0, 3.2, 2.9, 3.1, 3.3,
                    2.8, 3.0, 3.1, 2.9, 3.2, 2.7, 3.0, 3.1, 2.8, 3.3])
after  = np.array([2.5, 2.7, 2.6, 2.9, 2.4, 2.6, 2.8, 2.5, 2.7, 2.9,
                    2.5, 2.6, 2.7, 2.5, 2.8, 2.4, 2.6, 2.7, 2.5, 2.9])

t_stat, p_value = stats.ttest_rel(before, after)
mean_diff = np.mean(before - after)
ci = stats.t.interval(0.95, df=len(before)-1, loc=mean_diff, scale=stats.sem(before-after))
```

If this analysis yields, hypothetically, $p < 0.001$ with a 95% CI for the mean reduction entirely above zero, this would provide statistical evidence that the intervention is associated with reduced vibration — though [Unverified] establishing that the lubrication schedule specifically *caused* the reduction (rather than a confounding factor such as a concurrent seasonal temperature change) would require either a randomized controlled design or careful ruling-out of alternative explanations, which a simple before/after comparison alone does not guarantee.

### Common Pitfalls

- **Confusing statistical significance with practical significance**: a very large sensor dataset can produce a statistically significant p-value for a practically negligible difference (e.g., a 0.01°C temperature shift); effect size should always be reported and considered alongside the p-value.
- **P-hacking / multiple testing without correction**: running many tests (across many sensors, thresholds, or subgroups) and reporting only the significant results without correcting for multiple comparisons inflates the true false-positive rate substantially beyond the nominal $\alpha$.
- **Misinterpreting "fail to reject $H_0$" as "proving $H_0$ true"**: a non-significant result indicates insufficient evidence against $H_0$, not confirmation that no effect exists; this is especially relevant with small sample sizes, which have low statistical power.
- **Misinterpreting confidence intervals as probability statements about the true parameter**: a 95% CI does not mean a 95% probability the true value falls in that specific computed interval, a subtlety important when communicating results to non-statistical stakeholders.
- **Ignoring test assumptions**: applying a t-test to heavily skewed or small-sample data without checking normality assumptions can produce an unreliable p-value; non-parametric alternatives should be considered.
- **Confusing correlation-implied association with causation in before/after comparisons**: observing a significant before/after difference does not by itself establish that the intervention caused the change, absent a proper control group or experimental design ruling out confounders.

**Related Topics**

- Probability Theory Fundamentals
- Descriptive Statistics and Distributions
- Statistical Inference and Estimation Theory
- Reliability Engineering and Survival Analysis
- A/B Testing and Experimental Design for Maintenance Interventions
- Statistical Process Control and Control Charts
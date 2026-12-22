## T Tests and Analysis of Variance


### Overview and Learning Path

A **t test** compares means: one sample mean against a reference value, two group means against each other, or the average of paired differences against zero. **Analysis of variance (ANOVA)** extends this to three or more group means, and to designs with more than one factor, by comparing variation *between* groups to variation *within* groups. Both are widely used in biology to ask whether an observed difference is larger than the random variation expected from sampling.

The t test was published in 1908 by William Sealy Gosset under the pseudonym "Student". ANOVA was developed by Ronald Fisher in the 1920s, largely for agricultural field experiments.

**Learning progression:**

1. Prerequisites: the statistical vocabulary the tests are built from.
2. Concrete start: why a difference in means must be judged against variability.
3. The logic of the t test, then one-sample, two-sample, and paired versions with worked examples.
4. Assumptions, diagnostics, effect sizes, and power.
5. Why repeated t tests fail, which motivates ANOVA.
6. One-way ANOVA, post hoc comparisons, and assumptions.
7. Two-way ANOVA, interactions, repeated measures, and pseudoreplication.
8. Test selection, software, reporting, common errors, and practice.

---

### Prerequisites

We need these first, because every formula below is assembled from them.

| Term | Definition | Why it is needed |
| --- | --- | --- |
| **Mean** ($\bar{x}$) | The sum of observations divided by their number, $\bar{x} = \frac{1}{n}\sum x_i$. | The quantity being compared. |
| **Variance** ($s^2$) and **standard deviation** ($s$) | $s^2 = \frac{\sum (x_i - \bar{x})^2}{n-1}$ and $s = \sqrt{s^2}$. They describe spread among individual observations. | Variability sets the yardstick for judging differences. |
| **Standard error** (SE) | The standard deviation of a statistic across repeated samples. For a mean, $SE = s/\sqrt{n}$. | The denominator of every t statistic. |
| **Sampling distribution** | The distribution of a statistic (such as $\bar{x}$) over many hypothetical repeated samples. | Test statistics are judged against a sampling distribution. |
| **Normal distribution** | A symmetric, bell-shaped distribution described by its mean $\mu$ and standard deviation $\sigma$. | The assumed shape underlying t and F tests. |
| **Central Limit Theorem** | Means of many independent observations tend toward a normal distribution as $n$ grows, even when the raw data are not normal. | Explains why these tests often tolerate imperfect normality. |
| **Null hypothesis** ($H_0$) and **alternative** ($H_1$) | $H_0$ is a default claim of no effect or no difference. $H_1$ is its complement. | Every test evaluates data against $H_0$. |
| **$p$-value** | The probability of a test statistic at least as extreme as observed, *assuming $H_0$ is true*. | The standard summary of evidence against $H_0$. |
| **Significance level** ($\alpha$) | A pre-chosen cutoff, often 0.05, for declaring a result statistically significant. | Defines the decision rule and the Type I error rate. |
| **Type I and Type II error** | Type I: rejecting a true $H_0$ (probability $\alpha$). Type II: failing to reject a false $H_0$ (probability $\beta$). | Power is $1-\beta$. |
| **Degrees of freedom** (df) | The number of values free to vary after estimating parameters from the data. | The t and F distributions depend on df. |
| **Confidence interval** (CI) | A range computed by a procedure that captures the true parameter in a stated percentage of repeated studies. | Reports effect size and uncertainty together. |
| **Experimental unit** | The smallest entity independently assigned to a treatment (for example, a mouse, a plot, or a culture flask). | Determines the true sample size $n$. |
| **Independent versus paired observations** | Observations are paired when they come from the same subject or a matched set. | Determines which test is valid. |

---

### Starting Concretely: Signal Against Noise

A researcher measures plant height under a control and a fertilizer treatment. In both of two experiments the treated mean is 3 cm taller than the control mean. The only difference is how much the measurements scatter.

| Experiment | Difference in means | Standard error of the difference | Difference divided by SE |
| --- | --- | --- | --- |
| A (tight scatter) | 3 | 0.5 | 6 |
| B (wide scatter) | 3 | 3.0 | 1 |

**Observations to extract:**

- The same raw difference is convincing in Experiment A and unconvincing in Experiment B.
- The informative quantity is the *ratio* of the difference (signal) to its uncertainty (noise).
- A ratio near 0 to 1 is easily produced by chance; a ratio of 6 is not.

**Principle:** Both the t statistic and the F statistic are signal-to-noise ratios. The t test compares the difference between means with the standard error of that difference. ANOVA compares variation among group means with variation within groups.

---

### The Logic of the t Test

#### The General Form

$$t = \frac{\text{estimate} - \text{hypothesized value}}{\text{standard error of the estimate}}$$

#### Steps of a Hypothesis Test

1. State $H_0$ and $H_1$ (and decide on a one-tailed or two-tailed test before seeing the data).
2. Choose $\alpha$.
3. Check that the design and assumptions suit the test.
4. Compute the test statistic.
5. Obtain the $p$-value (or compare with a critical value).
6. Report the effect size, a confidence interval, and a conclusion in context.

#### The t Distribution

When the population standard deviation is unknown and replaced by the sample standard deviation $s$, the standardized mean no longer follows a normal distribution. It follows a **Student's t distribution**, which is bell-shaped and symmetric like the normal but has **heavier tails**, reflecting the extra uncertainty from estimating $s$. The shape depends on the degrees of freedom, and as df increases the t distribution approaches the standard normal.

**Why df is $n-1$ for one sample:** Deviations from the sample mean always sum to zero, so once $n-1$ deviations are known, the last is fixed. Only $n-1$ are free to vary.

**Two-tailed critical values at $\alpha = 0.05$:**

| df | 1 | 2 | 5 | 7 | 10 | 12 | 20 | 30 | 60 | $\infty$ |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| $t_{crit}$ | 12.706 | 4.303 | 2.571 | 2.365 | 2.228 | 2.179 | 2.086 | 2.042 | 2.000 | 1.960 |

Small samples need a larger t statistic to reach significance.

#### Tails

- **Two-tailed test:** $H_1$ says the means differ in either direction. This is the default.
- **One-tailed test:** $H_1$ specifies a direction. It must be justified before data collection. Choosing the direction after seeing the data inflates the false-positive rate.

#### Confidence Intervals and Tests

A $(1-\alpha)$ confidence interval for a mean (or a mean difference) is:

$$\text{estimate} \pm t_{\alpha/2,\,df} \times SE$$

For a two-sided test, the 95% CI excludes the null value exactly when $p < 0.05$. The CI is usually more informative because it shows both the size and the precision of the effect.

#### What a $p$-Value Is and Is Not

| A $p$-value is | A $p$-value is not |
| --- | --- |
| The probability of data this extreme or more, *if $H_0$ were true and the assumptions held* | The probability that $H_0$ is true |
| A measure of compatibility of the data with $H_0$ | The probability that the result occurred "by chance" in a simple sense |
| Dependent on sample size | A measure of effect size or biological importance |

---

### One-Sample t Test

**Question:** Does the mean of one population differ from a known or hypothesized reference value $\mu_0$?

$$t = \frac{\bar{x} - \mu_0}{s/\sqrt{n}}, \qquad df = n - 1$$

**Worked Example:** A laboratory standard states that an enzyme preparation has activity 50 units. Eight independent samples (illustrative data) give: 52, 55, 49, 58, 54, 51, 56, 53.

- $\bar{x} = 428/8 = 53.5$.
- Deviations from the mean: $-1.5,\ 1.5,\ -4.5,\ 4.5,\ 0.5,\ -2.5,\ 2.5,\ -0.5$. The sum of squares is $SS = 58$.
- $s^2 = 58/7 \approx 8.286$, so $s \approx 2.879$.
- $SE = 2.879/\sqrt{8} \approx 1.018$.
- $t = (53.5 - 50)/1.018 \approx 3.44$ with $df = 7$.
- Critical value $t_{0.025,7} = 2.365$. Since $3.44 > 2.365$, reject $H_0$; the two-tailed $p \approx 0.011$.
- 95% CI: $53.5 \pm 2.365 \times 1.018 = [51.1,\ 55.9]$.
- Cohen's $d = (53.5-50)/2.879 \approx 1.22$.

**Conclusion of the example:** The preparation's mean activity differs from 50 units. The interval shows the plausible range is roughly 1 to 6 units above 50.

---

### Two-Sample t Tests (Independent Groups)

**Question:** Do the means of two independent groups differ?

**Hypotheses:** $H_0: \mu_1 = \mu_2$ against $H_1: \mu_1 \neq \mu_2$.

#### Welch's t Test (Unequal Variances Allowed)

$$t = \frac{\bar{x}_1 - \bar{x}_2}{\sqrt{\dfrac{s_1^2}{n_1} + \dfrac{s_2^2}{n_2}}}$$

The degrees of freedom come from the Welch–Satterthwaite approximation, which is usually not an integer:

$$df \approx \frac{\left(\dfrac{s_1^2}{n_1} + \dfrac{s_2^2}{n_2}\right)^2}{\dfrac{(s_1^2/n_1)^2}{n_1-1} + \dfrac{(s_2^2/n_2)^2}{n_2-1}}$$

#### Student's Pooled t Test (Equal Variances Assumed)

$$s_p^2 = \frac{(n_1-1)s_1^2 + (n_2-1)s_2^2}{n_1+n_2-2}, \qquad t = \frac{\bar{x}_1 - \bar{x}_2}{s_p\sqrt{\dfrac{1}{n_1} + \dfrac{1}{n_2}}}, \qquad df = n_1 + n_2 - 2$$

Many statisticians recommend Welch's test as the default because it performs well whether or not variances are equal, and because choosing between the two tests with a preliminary variance test can distort error rates. Conventions differ between fields.

**Worked Example (illustrative data):** Plant height (cm) with $n = 6$ per group.

| Group | Observations | $n$ | Mean | $SS$ | Variance |
| --- | --- | --- | --- | --- | --- |
| Control | 10, 12, 11, 13, 9, 11 | 6 | 11.0 | 10 | 2.0 |
| Treated | 12, 17, 14, 16, 11, 14 | 6 | 14.0 | 26 | 5.2 |

**Welch's test:**

- $SE = \sqrt{2.0/6 + 5.2/6} = \sqrt{1.2} \approx 1.095$.
- $t = (14 - 11)/1.095 \approx 2.74$.
- $df = \dfrac{(1.2)^2}{(0.333)^2/5 + (0.867)^2/5} \approx 8.35$.
- $p \approx 0.025$.
- Approximate 95% CI for the difference: $3 \pm 2.29 \times 1.095 \approx [0.5,\ 5.5]$ cm.

**Student's pooled test:**

- $s_p^2 = (10 + 26)/10 = 3.6$, so $s_p \approx 1.897$.
- With equal group sizes the standard error is the same, so $t \approx 2.74$, but $df = 10$ and $p \approx 0.021$.
- Cohen's $d = 3/1.897 \approx 1.58$.
- Note that $t^2 = 7.5$ here, which equals the F statistic from a one-way ANOVA on the same two groups.

**Key insight:** With equal $n$, the two tests give the same t statistic and differ only in df. With unequal $n$ *and* unequal variances, the pooled test can have a distorted Type I error rate, which is the main reason for preferring Welch.

---

### Paired t Test

**Question:** Is the mean of within-pair differences different from zero?

Pairing arises with before and after measurements on the same individuals, two treatments applied to the same subject, matched pairs, or paired sites. The analysis reduces each pair to a single difference $d_i$ and then runs a one-sample t test on the differences against 0:

$$t = \frac{\bar{d}}{s_d/\sqrt{n}}, \qquad df = n - 1$$

where $n$ is the **number of pairs**.

**Worked Example (illustrative data):** Resting heart rate (beats per minute) in six individuals before and after a training program.

| Individual | Before | After | Difference (before $-$ after) |
| --- | --- | --- | --- |
| 1 | 72 | 68 | 4 |
| 2 | 68 | 66 | 2 |
| 3 | 75 | 71 | 4 |
| 4 | 80 | 75 | 5 |
| 5 | 70 | 69 | 1 |
| 6 | 77 | 72 | 5 |

- $\bar{d} = 21/6 = 3.5$.
- $SS_d = 13.5$, so $s_d^2 = 2.7$ and $s_d \approx 1.643$.
- $SE = 1.643/\sqrt{6} \approx 0.671$.
- $t = 3.5/0.671 \approx 5.22$ with $df = 5$; $p \approx 0.003$.
- 95% CI: $3.5 \pm 2.571 \times 0.671 \approx [1.8,\ 5.2]$ bpm.
- Standardized effect for paired data: $d_z = 3.5/1.643 \approx 2.13$.

**Why the pairing matters:** Treating the same numbers as two independent groups ignores the fact that some people simply have higher heart rates than others.

| Analysis of the same data | $t$ | df | $p$ |
| --- | --- | --- | --- |
| Paired t test | 5.22 | 5 | $\approx 0.003$ |
| Welch two-sample t test (inappropriate) | 1.55 | $\approx 9$ | $\approx 0.15$ |

Between-individual differences inflate the unpaired standard error. Pairing removes that variation, which makes the paired test far more sensitive. The design, however, must truly be paired: the pairing is a property of how the data were collected, not a choice made after looking at the results.

**Design cautions:** Randomize or counterbalance the order of conditions where possible, and watch for carryover effects between measurements on the same subject.

**Key Points**

- One-sample: compare one mean with a reference value; $df = n-1$.
- Two-sample: compare independent groups; prefer Welch unless there is strong reason to pool.
- Paired: analyze within-pair differences; $df$ = number of pairs $-1$.
- Every t statistic is an estimate divided by its standard error.

**Checkpoint 1:** A sample of $n = 25$ has $\bar{x} = 20$, $s = 5$, and $H_0: \mu = 18$. Compute $t$ and decide at $\alpha = 0.05$ (two-tailed).

*Answer:* $SE = 5/\sqrt{25} = 1$, so $t = 2/1 = 2.0$ with $df = 24$. The critical value is about 2.064, so the result narrowly fails to reach significance ($p \approx 0.057$).

**Checkpoint 2:** Why does the paired t test often detect effects that an unpaired test misses on the same data?

*Answer:* It uses the standard deviation of the within-pair differences, which excludes the stable differences between subjects that inflate the standard error in an unpaired analysis.

---

### Assumptions and Diagnostics

| Assumption | Applies to | How to check | If violated |
| --- | --- | --- | --- |
| **Independence** of observations (or of pairs) | All tests | Study design: how were units sampled and assigned? | Statistical fixes rarely rescue it; use a model that reflects the dependence (see mixed models below) |
| **Approximate normality** of the data within groups (one- and two-sample) or of the differences (paired); for ANOVA, of the residuals | All tests | Histogram, Q-Q plot, sometimes a formal test such as Shapiro–Wilk | Transform, use a rank-based test, or use a permutation or bootstrap test |
| **Equal variances** across groups | Pooled t test, standard ANOVA | Compare group standard deviations; box plots; Levene or Brown–Forsythe test | Use Welch's t test or Welch's ANOVA |
| **Continuous (interval or ratio) scale** | All tests | Consider how the variable was measured | Ordinal data need rank-based methods |
| **Random sampling or random assignment** | All tests | Study design | Conclusions apply only to the units studied |

**Robustness:**

- With moderate to large samples, means are approximately normal by the Central Limit Theorem, so t tests tolerate mild non-normality. How large is "large enough" depends on skewness and outliers; a common rule of thumb of $n \geq 30$ is not a guarantee.
- A rough rule of thumb for equal-variance concerns in ANOVA is a ratio of largest to smallest group SD above about 2, particularly with unequal group sizes.
- Formal normality and variance tests have low power in small samples and flag trivial departures in large ones, so use them to supplement plots and subject-matter knowledge.

**Common transformations:**

| Data pattern | Transformation |
| --- | --- |
| Right-skewed positive data, variance grows with the mean | $\log(x)$ |
| Counts | $\sqrt{x}$ (or a model designed for counts) |
| Proportions | Logit or arcsine square-root (or a model designed for proportions) |

Transformed analyses test hypotheses about the transformed scale, so interpret the results accordingly.

**Rank-based and resampling alternatives:**

| Parametric test | Alternative when assumptions fail |
| --- | --- |
| One-sample or paired t test | Wilcoxon signed-rank test |
| Two-sample t test | Mann–Whitney U (Wilcoxon rank-sum) test, or a permutation test |
| One-way ANOVA | Kruskal–Wallis test |
| Repeated-measures ANOVA | Friedman test |

Rank-based tests are not merely "tests of medians"; the Mann–Whitney test compares medians only under extra conditions (for example, groups with the same distribution shape). Rank tests also have somewhat lower power than the t test when the data are truly normal.

---

### Effect Size, Confidence Intervals, and Power

#### Effect Size

A significant result can be biologically trivial, and a non-significant result can hide a large effect measured imprecisely. Report the effect size alongside the $p$-value.

| Measure | Formula | Use |
| --- | --- | --- |
| **Raw mean difference** | $\bar{x}_1 - \bar{x}_2$ | Most interpretable when the units are meaningful |
| **Cohen's $d$** | $d = \dfrac{\bar{x}_1 - \bar{x}_2}{s_p}$ | Standardized difference for two groups |
| **Hedges' $g$** | $d$ with a small-sample bias correction | Preferred for small $n$ |
| **$d_z$ (paired)** | $\bar{d}/s_d$ | Standardized paired effect |

Cohen's conventional benchmarks (about 0.2 small, 0.5 medium, 0.8 large) are rough conventions and should not replace judgment about what size of effect matters in a given biological system.

#### Power and Sample Size

**Power** is the probability of rejecting a false $H_0$. It increases with larger effect size, larger sample size, larger $\alpha$, and smaller variability. For a two-sample comparison with equal group size $n$ per group, a normal-approximation formula is:

$$n \approx \frac{2\,(z_{1-\alpha/2} + z_{1-\beta})^2}{d^2}$$

With $\alpha = 0.05$ (two-tailed) and power 0.80, $z_{0.975} = 1.960$ and $z_{0.80} = 0.842$, so $(1.960 + 0.842)^2 \approx 7.85$.

| Target effect size $d$ | Approximate $n$ per group (normal approximation) | Exact t-based requirement (slightly larger) |
| --- | --- | --- |
| 0.2 | 393 | about 394 |
| 0.5 | 63 | about 64 |
| 0.8 | 25 | about 26 |

Plan sample size before collecting data, using an effect size that is plausible and important for the biological question, and use software for designs other than the simplest.

---

### Why Not Many t Tests? The Multiple Comparison Problem

With $k$ groups there are $k(k-1)/2$ pairwise comparisons. If each is tested at $\alpha = 0.05$ and the comparisons were independent, the probability of at least one false positive (the **familywise error rate**) when all null hypotheses are true is:

$$1 - (1 - \alpha)^m$$

| Groups ($k$) | Pairwise tests ($m$) | Familywise error rate |
| --- | --- | --- |
| 2 | 1 | 0.050 |
| 3 | 3 | 0.143 |
| 4 | 6 | 0.265 |
| 5 | 10 | 0.401 |

The tests are not truly independent when they share groups, so these numbers are approximations, but the inflation is real. ANOVA addresses this by first asking one overall question: are the group means all equal?

---

### One-Way ANOVA

**Question:** Do the means of $k \geq 2$ independent groups differ?

$$H_0: \mu_1 = \mu_2 = \dots = \mu_k \qquad H_1: \text{at least one mean differs}$$

#### The Core Idea: Partitioning Variation

Total variation in the data is split into variation *between* group means and variation *within* groups (the random scatter of individuals around their own group mean). If $H_0$ is true, both reflect the same underlying noise, so their ratio should be near 1. If group means truly differ, the between-group variation is larger.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 350" width="640" height="350" role="img">
<title>Between-group and within-group variation (svg_diagram)</title>
<text x="320" y="22" font-size="15" font-family="sans-serif" text-anchor="middle" fill="#888">Between-group and within-group variation (svg_diagram)</text>
<line x1="60" y1="50" x2="60" y2="310" stroke="#888" stroke-width="1.5" />
<line x1="60" y1="310" x2="600" y2="310" stroke="#888" stroke-width="1.5" />
<text x="50" y="314" font-size="11" font-family="sans-serif" text-anchor="end" fill="#888">8</text>
<text x="50" y="234" font-size="11" font-family="sans-serif" text-anchor="end" fill="#888">12</text>
<text x="50" y="154" font-size="11" font-family="sans-serif" text-anchor="end" fill="#888">16</text>
<text x="50" y="74" font-size="11" font-family="sans-serif" text-anchor="end" fill="#888">20</text>
<text x="18" y="180" font-size="12" font-family="sans-serif" text-anchor="middle" fill="#888" transform="rotate(-90 18 180)">Response (units)</text>
<line x1="60" y1="183" x2="600" y2="183" stroke="#888" stroke-width="1.5" stroke-dasharray="6 4" />
<line x1="110" y1="250" x2="210" y2="250" stroke="#c0392b" stroke-width="3" />
<line x1="270" y1="190" x2="370" y2="190" stroke="#c0392b" stroke-width="3" />
<line x1="430" y1="110" x2="530" y2="110" stroke="#c0392b" stroke-width="3" />
<circle cx="136" cy="270" r="5" fill="#2b6cb0" />
<circle cx="148" cy="230" r="5" fill="#2b6cb0" />
<circle cx="160" cy="250" r="5" fill="#2b6cb0" />
<circle cx="172" cy="290" r="5" fill="#2b6cb0" />
<circle cx="184" cy="210" r="5" fill="#2b6cb0" />
<circle cx="296" cy="190" r="5" fill="#2b6cb0" />
<circle cx="308" cy="170" r="5" fill="#2b6cb0" />
<circle cx="320" cy="210" r="5" fill="#2b6cb0" />
<circle cx="332" cy="150" r="5" fill="#2b6cb0" />
<circle cx="344" cy="230" r="5" fill="#2b6cb0" />
<circle cx="456" cy="130" r="5" fill="#2b6cb0" />
<circle cx="468" cy="90" r="5" fill="#2b6cb0" />
<circle cx="480" cy="150" r="5" fill="#2b6cb0" />
<circle cx="492" cy="70" r="5" fill="#2b6cb0" />
<circle cx="504" cy="110" r="5" fill="#2b6cb0" />
<text x="160" y="332" font-size="12" font-family="sans-serif" text-anchor="middle" fill="#888">Control</text>
<text x="320" y="332" font-size="12" font-family="sans-serif" text-anchor="middle" fill="#888">Low dose</text>
<text x="480" y="332" font-size="12" font-family="sans-serif" text-anchor="middle" fill="#888">High dose</text>
<circle cx="78" cy="58" r="5" fill="#2b6cb0" />
<text x="90" y="62" font-size="11" font-family="sans-serif" fill="#888">individual observation (scatter around group mean = within-group variation)</text>
<line x1="72" y1="78" x2="84" y2="78" stroke="#c0392b" stroke-width="3" />
<text x="90" y="82" font-size="11" font-family="sans-serif" fill="#888">group mean</text>
<line x1="72" y1="98" x2="84" y2="98" stroke="#888" stroke-width="1.5" stroke-dasharray="4 3" />
<text x="90" y="102" font-size="11" font-family="sans-serif" fill="#888">grand mean (spread of group means around it = between-group variation)</text>
</svg>

#### Sums of Squares, Mean Squares, and F

With $k$ groups, $n_i$ observations in group $i$, $N$ total observations, group means $\bar{x}_i$, and grand mean $\bar{x}$:

$$SS_{total} = \sum_{i}\sum_{j}(x_{ij} - \bar{x})^2 = SS_{between} + SS_{within}$$



$$SS_{between} = \sum_i n_i(\bar{x}_i - \bar{x})^2, \qquad SS_{within} = \sum_i\sum_j (x_{ij} - \bar{x}_i)^2$$



$$MS_{between} = \frac{SS_{between}}{k-1}, \qquad MS_{within} = \frac{SS_{within}}{N-k}, \qquad F = \frac{MS_{between}}{MS_{within}}$$

Under $H_0$ and the assumptions, $F$ follows an **F distribution** with $(k-1,\ N-k)$ degrees of freedom. $MS_{within}$ is the pooled variance estimate (the same idea as $s_p^2$ in the pooled t test). The F test is inherently one-tailed: only large values of $F$ count as evidence against $H_0$.

**Relation to the t test:** For $k = 2$, the one-way ANOVA F statistic equals the square of the pooled two-sample t statistic ($F = t^2$), and the two tests give the same $p$-value.

#### Worked Example (Illustrative Data)

A response variable is measured under a control, a low dose, and a high dose, with $n = 5$ per group.

| Group | Observations | Mean | $SS$ within group |
| --- | --- | --- | --- |
| Control | 10, 12, 11, 9, 13 | 11.0 | 10 |
| Low dose | 14, 15, 13, 16, 12 | 14.0 | 10 |
| High dose | 17, 19, 16, 20, 18 | 18.0 | 10 |

- Grand mean: $215/15 \approx 14.333$.
- $SS_{between} = 5[(11-14.333)^2 + (14-14.333)^2 + (18-14.333)^2] = 5(11.111 + 0.111 + 13.444) \approx 123.33$.
- $SS_{within} = 10 + 10 + 10 = 30$.
- $SS_{total} = 153.33$ (confirmed directly: $3235 - 215^2/15 = 153.33$).

**ANOVA table:**

| Source | SS | df | MS | F |
| --- | --- | --- | --- | --- |
| Between groups | 123.33 | 2 | 61.67 | 24.67 |
| Within groups | 30.00 | 12 | 2.50 |  |
| Total | 153.33 | 14 |  |  |

- The critical value $F_{0.05;\,2,12} = 3.885$. Since $24.67 > 3.885$, reject $H_0$.
- For $df_1 = 2$ the tail probability has a closed form: $p = (1 + 2F/12)^{-6} \approx 5.6 \times 10^{-5}$.

**Effect size for ANOVA:**

$$\eta^2 = \frac{SS_{between}}{SS_{total}} = \frac{123.33}{153.33} \approx 0.80$$



$$\omega^2 = \frac{SS_{between} - (k-1)MS_{within}}{SS_{total} + MS_{within}} = \frac{123.33 - 5}{155.83} \approx 0.76$$

$\eta^2$ is the proportion of total variation associated with group membership, but it is biased upward in small samples. $\omega^2$ is a less biased estimate. Cohen's $f = \sqrt{\eta^2/(1-\eta^2)} \approx 2.03$ is another common standardized effect size for ANOVA.

**What the F test does not say:** A significant F indicates that *at least one* mean differs. It does not say which groups differ. That requires follow-up comparisons.

---

### Post Hoc Tests and Planned Comparisons

#### Common Procedures

| Procedure | Compares | Controls | Notes |
| --- | --- | --- | --- |
| **Tukey's HSD** | All pairwise comparisons | Familywise error rate | Assumes equal variances; the **Tukey–Kramer** version handles unequal group sizes |
| **Games–Howell** | All pairwise comparisons | Familywise error rate (approximately) | Does not assume equal variances |
| **Dunnett's test** | Each treatment against one control | Familywise error rate | More powerful than Tukey when only control comparisons matter |
| **Bonferroni** | A chosen set of $m$ comparisons, each at $\alpha/m$ | Familywise error rate | Simple but conservative when $m$ is large |
| **Holm** | A chosen set of comparisons, stepwise | Familywise error rate | Uniformly at least as powerful as Bonferroni |
| **Benjamini–Hochberg** | Many comparisons | False discovery rate | Common when screening many hypotheses |
| **Planned contrasts** | Specific comparisons stated before the experiment | Depends on number of contrasts | Can be tested regardless of the omnibus F result when properly planned and controlled |

#### Worked Example: Tukey's HSD

For the dose-response data, $k = 3$, $df_{within} = 12$, and the studentized range critical value $q_{0.05;\,3,12} = 3.773$. With equal group size $n = 5$:

$$HSD = q\sqrt{\frac{MS_{within}}{n}} = 3.773\sqrt{\frac{2.5}{5}} = 3.773 \times 0.707 \approx 2.67$$

Any pair of means differing by more than 2.67 is significant at the 5% familywise level.

| Comparison | Mean difference | $q = \text{difference}/\sqrt{MS_{within}/n}$ | Decision at $\alpha = 0.05$ | 95% simultaneous CI |
| --- | --- | --- | --- | --- |
| Low dose $-$ Control | 3 | 4.24 | Significant ($0.01 < p < 0.05$) | $[0.33,\ 5.67]$ |
| High dose $-$ Low dose | 4 | 5.66 | Significant ($p < 0.01$) | $[1.33,\ 6.67]$ |
| High dose $-$ Control | 7 | 9.90 | Significant ($p < 0.001$) | $[4.33,\ 9.67]$ |

All three doses differ from each other, with the low-dose comparison only moderately clear.

```mermaid
flowchart LR
    A["Design the study and check assumptions"] --> B["Omnibus F test"]
    B --> C{"Is F significant?"}
    C -- "No" --> D["Report the overall result with effect size and confidence interval"]
    C -- "Yes" --> E["Post hoc tests or planned contrasts with error control"]
    E --> F["Report effect sizes and confidence intervals for each comparison"]
```

---

### ANOVA Assumptions and Alternatives

The assumptions parallel those of the t test, applied to the residuals (each observation minus its group mean): independence, approximately normal residuals, and equal variances across groups. ANOVA with equal group sizes is fairly robust to modest departures from normality and unequal variance; with unequal group sizes it is less robust to unequal variances.

| Problem | Option |
| --- | --- |
| Unequal variances | **Welch's ANOVA** (with Games–Howell post hoc tests) |
| Non-normal residuals or ordinal data | **Kruskal–Wallis test** (post hoc: Dunn's test with adjustment) |
| Skewed positive data | Log or other transformation, then ANOVA |
| Counts or proportions | Models designed for these data (generalized linear models) |
| Non-independence (repeated measures, clusters) | Repeated-measures ANOVA or mixed-effects models |

---

### Two-Way ANOVA and Interaction

A **factorial design** crosses two (or more) factors so that every combination of levels is studied. Two-way ANOVA tests three things at once:

1. The **main effect** of factor A (averaged over levels of B).
2. The **main effect** of factor B (averaged over levels of A).
3. The **interaction** $A \times B$: whether the effect of one factor depends on the level of the other.

**Model:**

$$y_{ijk} = \mu + \alpha_i + \beta_j + (\alpha\beta)_{ij} + \varepsilon_{ijk}$$

**Degrees of freedom (balanced design with $a$ levels of A, $b$ levels of B, $n$ replicates per cell):**

| Source | df |
| --- | --- |
| A | $a - 1$ |
| B | $b - 1$ |
| A $\times$ B | $(a-1)(b-1)$ |
| Error | $ab(n-1)$ |

Each effect is tested with an F ratio, $MS_{effect}/MS_{error}$.

**Worked Example of an Interaction (cell means, illustrative):** Plant growth (g) under two light levels and with or without fertilizer.

|  | No fertilizer | Fertilizer | Fertilizer effect |
| --- | --- | --- | --- |
| Low light | 10 | 12 | $+2$ |
| High light | 14 | 24 | $+10$ |

- Main effect of fertilizer (average over light): $(12 + 24)/2 - (10 + 14)/2 = 18 - 12 = 6$.
- Main effect of light (average over fertilizer): $(14 + 24)/2 - (10 + 12)/2 = 19 - 11 = 8$.
- Interaction contrast: $(24 - 14) - (12 - 10) = 8$.

The fertilizer effect is five times larger under high light than under low light. Reporting "fertilizer adds 6 g" would misrepresent both conditions.

**Interpreting an interaction:**

- If the interaction is significant, avoid interpreting main effects alone. Examine the **simple effects**, meaning the effect of one factor at each level of the other, and plot the cell means (an interaction plot with non-parallel lines is the typical visual signature).
- If the interaction is negligible, the effects are approximately **additive**, and main effects can be interpreted directly.

**Further notes:**

- **Balanced versus unbalanced designs:** With unequal cell sizes the sums of squares for different effects overlap, and software offers different conventions (Type I, II, and III sums of squares) that test different hypotheses. State which was used.
- **Fixed versus random factors:** A **fixed** factor has levels chosen for their own interest (for example, drug A versus drug B). A **random** factor has levels sampled from a larger population of possible levels (for example, litters, batches, or individual subjects). Random factors require mixed models or modified F ratios.
- **Analysis of covariance (ANCOVA)** adds a continuous covariate (for example, initial body mass) to adjust group comparisons.

**Checkpoint 3:** Cell means are $A_1B_1 = 20$, $A_1B_2 = 30$, $A_2B_1 = 25$, $A_2B_2 = 35$. Is there an interaction?

*Answer:* The interaction contrast is $(35 - 25) - (30 - 20) = 0$. The effect of B is $+10$ at both levels of A, so the lines are parallel and the effects are additive.

**Checkpoint 4:** An experiment with $k = 4$ groups and $N = 24$ has $SS_{between} = 60$ and $SS_{within} = 90$. Compute $F$ and $\eta^2$.

*Answer:* $df_{between} = 3$, $df_{within} = 20$, $MS_{between} = 20$, $MS_{within} = 4.5$, so $F \approx 4.44$. The critical value $F_{0.05;\,3,20} = 3.098$, so the result is significant at $\alpha = 0.05$. $\eta^2 = 60/150 = 0.40$.

---

### Repeated Measures, Blocking, and Pseudoreplication

#### Repeated Measures and Blocked Designs

When the same subjects are measured under several conditions or times, observations within a subject are correlated. A **repeated-measures ANOVA** (the extension of the paired t test) removes between-subject variation. A **randomized block design** does the same for matched groups of units (for example, plots in the same field or animals from the same litter).

- Repeated-measures ANOVA assumes **sphericity**, meaning equal variances of the differences between all pairs of conditions. When it is violated, corrections such as Greenhouse–Geisser or Huynh–Feldt adjust the degrees of freedom.
- **Linear mixed-effects models** are commonly recommended for repeated measures, missing data, and unbalanced designs because they model the correlation structure directly.

#### Nested Data and Pseudoreplication

**Pseudoreplication** is treating non-independent measurements as independent replicates. It inflates the apparent sample size and the false-positive rate.

**Example:** Three mice per treatment group, with 10 cells measured per mouse. The experimental unit for a treatment given to mice is the **mouse**, so $n = 3$ per group, not 30. Analyzing the 30 cells as independent observations treats within-mouse similarity as if it were independent evidence about the treatment.

**Remedies:**

- Average the technical or sub-sample measurements per experimental unit, then analyze the unit means.
- Use a mixed-effects model that includes the experimental unit (mouse, plot, flask) as a random effect.
- Distinguish **biological replicates** (independent experimental units) from **technical replicates** (repeated measurements of the same unit, which describe measurement precision).

---

### Choosing a Test

```mermaid
flowchart TD
    A["What is the outcome variable?"] --> B{"Continuous with roughly symmetric residuals?"}
    B -- "No: ordinal or strongly non-normal" --> N["Consider a transformation, rank-based test, or permutation test"]
    B -- "Yes" --> C{"How many groups or conditions?"}
    C -- "One group against a reference value" --> T1["One-sample t test"]
    C -- "Two groups" --> D{"Same subjects or matched pairs?"}
    D -- "Yes" --> T2["Paired t test"]
    D -- "No" --> T3["Welch two-sample t test"]
    C -- "Three or more groups" --> E{"Same subjects measured repeatedly?"}
    E -- "Yes" --> R["Repeated-measures ANOVA or mixed-effects model"]
    E -- "No" --> F{"One factor or two?"}
    F -- "One factor" --> G["One-way ANOVA, or Welch ANOVA if variances differ"]
    F -- "Two factors" --> H["Two-way ANOVA with interaction"]
```

This flow is a teaching heuristic and does not replace judgment about the study design.

---

### Software Implementation

The following Python script reproduces the worked examples. Results are rounded and approximate, and function behavior and output formatting can vary with the SciPy version (for example, `stats.tukey_hsd` requires SciPy 1.8 or later).

```python
import numpy as np
from scipy import stats

# 1. One-sample t test against a reference value of 50
enzyme = np.array([52, 55, 49, 58, 54, 51, 56, 53])
r1 = stats.ttest_1samp(enzyme, popmean=50)
print(f"one-sample: t={r1.statistic:.3f}, p={r1.pvalue:.4f}")

# 2. Welch and pooled two-sample t tests
control = np.array([10, 12, 11, 13, 9, 11])
treated = np.array([12, 17, 14, 16, 11, 14])
welch = stats.ttest_ind(treated, control, equal_var=False)
pooled = stats.ttest_ind(treated, control, equal_var=True)
print(f"Welch:  t={welch.statistic:.3f}, p={welch.pvalue:.4f}")
print(f"Pooled: t={pooled.statistic:.3f}, p={pooled.pvalue:.4f}")

# Cohen's d using the pooled standard deviation
sp = np.sqrt(((6-1)*control.var(ddof=1) + (6-1)*treated.var(ddof=1)) / (6+6-2))
print(f"Cohen's d = {(treated.mean() - control.mean()) / sp:.2f}")

# 3. Paired t test versus an (inappropriate) unpaired analysis
before = np.array([72, 68, 75, 80, 70, 77])
after = np.array([68, 66, 71, 75, 69, 72])
paired = stats.ttest_rel(before, after)
unpaired = stats.ttest_ind(before, after, equal_var=False)
print(f"paired:   t={paired.statistic:.3f}, p={paired.pvalue:.4f}")
print(f"unpaired: t={unpaired.statistic:.3f}, p={unpaired.pvalue:.4f}")

# 4. One-way ANOVA, variance check, effect size, and Tukey's HSD
a = np.array([10, 12, 11, 9, 13])
b = np.array([14, 15, 13, 16, 12])
c = np.array([17, 19, 16, 20, 18])
F, p = stats.f_oneway(a, b, c)
print(f"ANOVA: F={F:.3f}, p={p:.2e}")
print("Levene:", stats.levene(a, b, c))

groups = [a, b, c]
grand = np.concatenate(groups).mean()
ss_between = sum(len(g) * (g.mean() - grand) ** 2 for g in groups)
ss_total = ((np.concatenate(groups) - grand) ** 2).sum()
print(f"eta squared = {ss_between / ss_total:.3f}")

print(stats.tukey_hsd(a, b, c))
```

**Output** (approximate, rounded):



```
one-sample: t=3.439, p=0.0108
Welch:  t=2.739, p=0.0247
Pooled: t=2.739, p=0.0209
Cohen's d = 1.58
paired:   t=5.217, p=0.0034
unpaired: t=1.554, p=0.1545
ANOVA: F=24.667, p=5.6e-05
Levene: statistic = 0.0, p = 1.0
eta squared = 0.804
(Tukey's HSD table: all three pairwise differences flagged significant at 0.05)
```

The Levene statistic is exactly 0 only because the constructed example data have identical spread in every group. Real data will rarely do this.

**R equivalents:**

```r
t.test(enzyme, mu = 50)                       # one-sample
t.test(treated, control)                      # Welch is the default
t.test(treated, control, var.equal = TRUE)    # pooled
t.test(before, after, paired = TRUE)          # paired
fit <- aov(y ~ group, data = df)              # one-way ANOVA
summary(fit)
TukeyHSD(fit)                                 # post hoc comparisons
oneway.test(y ~ group, data = df)             # Welch ANOVA
kruskal.test(y ~ group, data = df)            # rank-based alternative
```

---

### Reporting Results

Report the test, the degrees of freedom, the test statistic, the $p$-value, an effect size with a confidence interval, and the sample sizes. Do not report only "significant" or "not significant".

**Template (two groups; illustrative data):**

> Plants given the treatment were taller than controls (treated mean 14.0 cm, control mean 11.0 cm; Welch's t test, $t(8.35) = 2.74$, $p = 0.025$; mean difference 3.0 cm, 95% CI approximately 0.5 to 5.5 cm; Cohen's $d = 1.58$; $n = 6$ per group).

**Template (ANOVA; illustrative data):**

> Response differed among dose groups (one-way ANOVA, $F(2, 12) = 24.67$, $p < 0.001$, $\eta^2 = 0.80$). Tukey's HSD indicated that all three groups differed from each other at the 5% familywise level.

**Good practice:**

- Show individual data points alongside means, particularly with small samples.
- State whether error bars show SD, SEM, or a confidence interval.
- Say which assumption checks were done and which alternatives were considered.
- State whether the analysis was planned in advance (confirmatory) or exploratory.
- Report exact $p$-values (for example, $p = 0.025$) rather than only "$p < 0.05$", except for very small values.

---

### Common Errors and Misconceptions

| Error | Correction |
| --- | --- |
| **Running many t tests instead of ANOVA** | Familywise error inflates quickly (about 14% for three groups, 40% for five). Use an omnibus test and a suitable post hoc procedure. |
| **Treating a non-significant result as "no effect"** | It may reflect low power or imprecision. Look at the confidence interval. |
| **Equating significance with importance** | Large samples can make trivial differences significant. Report effect sizes. |
| **Using an unpaired test on paired data (or the reverse)** | Match the test to the design. An unpaired analysis of paired data loses power. |
| **Pseudoreplication** | Count experimental units, not measurements. Use unit means or mixed models. |
| **Interpreting main effects when a strong interaction is present** | Examine simple effects and plot cell means. |
| **Interpreting a significant F as showing every group differs** | F says at least one mean differs. Use post hoc tests to locate differences. |
| **Choosing a one-tailed test after seeing the data** | Specify direction in advance, or use two-tailed. |
| **Testing normality only with a formal test** | Use plots too, and consider sample size. Remember that the assumption concerns residuals, not raw pooled data. |
| **Interpreting $p$ as the probability that $H_0$ is true** | $p$ is computed assuming $H_0$ is true. |
| **Dropping outliers only because they weaken the result** | Decide on exclusion rules in advance, and report analyses with and without questionable points. |
| **Dichotomizing a continuous predictor to use a t test** | This discards information. Consider regression. |
| **Applying parametric tests to ordinal ratings without consideration** | Consider rank-based or ordinal methods. |

---

### Reference Formulas

| Concept | Formula |
| --- | --- |
| Standard error of a mean | $s/\sqrt{n}$ |
| One-sample t | $t = (\bar{x} - \mu_0)/(s/\sqrt{n})$, $df = n-1$ |
| Welch t | $t = (\bar{x}_1 - \bar{x}_2)/\sqrt{s_1^2/n_1 + s_2^2/n_2}$ |
| Pooled variance | $s_p^2 = [(n_1-1)s_1^2 + (n_2-1)s_2^2]/(n_1+n_2-2)$ |
| Pooled t | $t = (\bar{x}_1 - \bar{x}_2)/[s_p\sqrt{1/n_1 + 1/n_2}]$, $df = n_1+n_2-2$ |
| Paired t | $t = \bar{d}/(s_d/\sqrt{n})$, $df = n-1$ |
| Confidence interval | estimate $\pm\ t_{\alpha/2,df} \times SE$ |
| Cohen's $d$ | $(\bar{x}_1 - \bar{x}_2)/s_p$ |
| One-way ANOVA F | $F = MS_{between}/MS_{within}$, $df = (k-1,\ N-k)$ |
| Eta squared | $\eta^2 = SS_{between}/SS_{total}$ |
| Omega squared | $[SS_{between} - (k-1)MS_{within}]/[SS_{total} + MS_{within}]$ |
| Tukey HSD | $q\sqrt{MS_{within}/n}$ |
| Familywise error | $1 - (1-\alpha)^m$ |
| Two-sample size (approx.) | $n \approx 2(z_{1-\alpha/2} + z_{1-\beta})^2/d^2$ per group |

---

### Practice Exercises

1. Five measurements (4.1, 3.9, 4.3, 4.0, 4.2) are tested against $\mu_0 = 4.0$. Compute $t$ and decide at $\alpha = 0.05$.

   *Answer:* $\bar{x} = 4.1$, $SS = 0.10$, $s^2 = 0.025$, $s \approx 0.158$, $SE \approx 0.0707$, $t \approx 1.41$ with $df = 4$. The critical value is 2.776, so $H_0$ is not rejected ($p \approx 0.23$).
2. Two groups have $n_1 = n_2 = 10$, $s_1^2 = 4$, and $s_2^2 = 6$. Compute the pooled variance and the standard error of the difference.

   *Answer:* $s_p^2 = (9 \times 4 + 9 \times 6)/18 = 5$, and $SE = \sqrt{5 \times (1/10 + 1/10)} = \sqrt{1} = 1$.
3. Ten paired measurements give $\bar{d} = 2.0$ and $s_d = 3.0$. Compute $t$ and the 95% CI.

   *Answer:* $SE = 3/\sqrt{10} \approx 0.949$, $t \approx 2.11$ with $df = 9$ (critical value 2.262, not significant at 0.05). The 95% CI is $2.0 \pm 2.262 \times 0.949 \approx [-0.15,\ 4.15]$, which includes 0, consistent with the test.
4. A researcher compares 6 treatments with all pairwise t tests at $\alpha = 0.05$. How many tests are performed, and what is the approximate familywise error rate if all nulls are true?

   *Answer:* $6 \times 5/2 = 15$ tests; $1 - 0.95^{15} \approx 0.54$ (an approximation, since the tests are not independent).
5. A study uses 4 mice per group and measures 25 neurons per mouse. What is the sample size for a comparison between two treatments given to mice, and why?

   *Answer:* $n = 4$ per group, because the treatment was applied at the level of the mouse. Neurons from the same mouse are not independent replicates of the treatment.
6. Explain why $F = t^2$ for two groups, and state what the $p$-value comparison implies.

   *Answer:* With two groups the between-group mean square equals the squared mean difference scaled by group size, and the within-group mean square equals the pooled variance, so the F ratio equals the square of the pooled t statistic. The two tests are equivalent and give the same $p$-value.

---

### Summary Table

| Topic | Core idea |
| --- | --- |
| t statistic | Estimate divided by its standard error, referred to a t distribution |
| One-sample t | A mean against a reference value; $df = n-1$ |
| Two-sample t | Independent groups; Welch by default |
| Paired t | One-sample test on within-pair differences |
| Assumptions | Independence, approximate normality, and (for pooled tests) equal variances |
| Effect size and power | Report effect size and CI; plan $n$ before the study |
| Multiple comparisons | Many t tests inflate the familywise error rate |
| One-way ANOVA | Ratio of between-group to within-group mean squares |
| Post hoc tests | Tukey, Dunnett, Holm, and others locate differences while controlling error |
| Two-way ANOVA | Main effects plus interaction; interpret interaction first |
| Repeated measures and nesting | Model dependence; count experimental units, not measurements |

**Key Points**

- The t and F statistics are signal-to-noise ratios: differences among means relative to variability.
- Choose the test from the design: how many groups, whether observations are independent or paired, and how many factors.
- Check assumptions with plots and design logic, and know the alternatives (Welch, transformations, rank-based tests, mixed models).
- A significant ANOVA needs follow-up comparisons with error control, and a significant interaction changes how main effects are read.
- Effect sizes and confidence intervals convey importance and precision; $p$-values alone do not.
- Count experimental units correctly to avoid pseudoreplication.

**Conclusion**

T tests and ANOVA form the backbone of group comparisons in experimental biology. They share one logic: compare the observed difference among means with the variation expected from random sampling. Using them well means matching the test to the design, verifying assumptions, controlling error across multiple comparisons, and reporting effect sizes with confidence intervals so that the size and certainty of an effect are visible. When the assumptions cannot be met, the same questions can be addressed with Welch-type corrections, transformations, rank-based tests, or mixed-effects models.

**Next Steps**

- Practice computing t and F statistics by hand on small datasets, then verify them with software.
- Learn power analysis and sample-size planning for t tests and ANOVA designs.
- Study linear models and mixed-effects models, which generalize t tests and ANOVA.
- Practice identifying the experimental unit in published experimental designs.

**Related Topics**

- Probability Rules and Distributions
- Confidence Intervals and Hypothesis Testing
- Experimental Design, Randomization, and Blocking
- Multiple Testing Correction and False Discovery Rate
- Nonparametric Tests
- Linear Regression and ANCOVA
- Linear Mixed-Effects Models
- Statistical Power and Sample Size Estimation
- Effect Sizes and Reproducibility
- Permutation Tests and Bootstrapping
## Statistical Power and Effect Size


### Overview

A statistical test answers a narrow question: how surprising would the observed data be if the null hypothesis were true? It does not say how large an effect is, nor whether the study was capable of detecting an effect that really exists. **Effect size** quantifies the magnitude of a phenomenon in a form that can be interpreted and compared. **Statistical power** is the probability that a test will detect an effect of a specified size when that effect truly exists. The two concepts are linked through sample size, variability, and the significance level, and together they govern whether a biological study is informative.

This reference covers:

- The logic of Type I and Type II errors and the definition of power
- The four interlinked quantities: effect size, sample size, significance level, and power
- Effect size measures for means, proportions, correlations, associations, variance explained, survival, and fold change
- Power and sample size calculations for common designs, with formulas and Python code
- Simulation-based power analysis for complex designs
- Confidence intervals, equivalence testing, and precision-based planning
- Pitfalls: underpowered studies, post hoc power, the winner's curse, and multiplicity
- Application to omics, animal studies, and clinical research
- Reporting standards and misconceptions

### Foundational Concepts

| Term | Working definition |
| --- | --- |
| **Null hypothesis ($H_0$)** | The default statement of no effect or no difference. |
| **Alternative hypothesis ($H_1$)** | The statement that an effect or difference exists. |
| **Type I error** | Rejecting $H_0$ when it is true (a false positive). Its probability is $\alpha$. |
| **Type II error** | Failing to reject $H_0$ when it is false (a false negative). Its probability is $\beta$. |
| **Significance level ($\alpha$)** | The Type I error rate the analyst is willing to accept, often 0.05. |
| **Power ($1-\beta$)** | The probability of rejecting $H_0$ when a specified true effect exists. |
| **Effect size** | A quantitative measure of the magnitude of a difference or association. |
| **Standardized effect size** | An effect size expressed in units of variability, so it is unitless. |
| **Unstandardized (raw) effect size** | An effect size in the original measurement units. |
| **Noncentrality parameter** | A parameter describing how far the test statistic's distribution under $H_1$ is shifted from its null distribution. |
| **Minimum clinically (biologically) important difference** | The smallest effect that would matter in practice. |
| **Smallest effect size of interest (SESOI)** | The smallest effect considered meaningful, used to plan studies. |
| **A priori power analysis** | Planning sample size before data collection. |
| **Sensitivity analysis** | Determining the smallest effect detectable given a fixed sample size and power. |
| **Post hoc (observed) power** | Power computed from the observed result after the study. It is not informative. |
| **Positive predictive value (PPV)** | The probability that a statistically significant result reflects a true effect. |

### Hypothesis Testing Errors

#### The Decision Table

|  | $H_0$ true (no effect) | $H_0$ false (effect exists) |
| --- | --- | --- |
| **Reject $H_0$** | Type I error (probability $\alpha$) | Correct decision (probability $1-\beta$, the power) |
| **Fail to reject $H_0$** | Correct decision (probability $1-\alpha$) | Type II error (probability $\beta$) |

Reducing one error type generally increases the other when sample size is fixed. Only larger samples, less noise, or better designs reduce both.

#### Visualizing Power

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 780 360" width="780" height="360" role="img" aria-label="Null and alternative distributions with alpha, beta, and power (svg_diagram)">
<title>Null and Alternative Distributions, Alpha, Beta, and Power (svg_diagram)</title>
<text x="390" y="26" text-anchor="middle" font-size="16" font-weight="bold" fill="currentColor">Null and Alternative Distributions, Alpha, Beta, and Power (svg_diagram)</text>
<path d="M60,300 C120,300 150,296 180,270 C210,240 230,130 260,100 C275,86 285,86 300,100 C330,130 350,240 380,270 C410,296 440,300 500,300 Z" fill="#9bb7d4" fill-opacity="0.45" stroke="#2e6fb5" stroke-width="1.5" />
<path d="M260,300 C320,300 350,296 380,270 C410,240 430,130 460,100 C475,86 485,86 500,100 C530,130 550,240 580,270 C610,296 640,300 700,300 Z" fill="#e0a8a0" fill-opacity="0.45" stroke="#c0392b" stroke-width="1.5" />
<path d="M420,300 L420,196 C440,166 455,120 460,100 C475,86 485,86 500,100 C530,130 550,240 580,270 C610,296 640,300 700,300 Z" fill="#c0392b" fill-opacity="0.35" />
<path d="M420,300 L420,238 C435,252 450,270 470,285 C490,295 500,300 500,300 Z" fill="#2e6fb5" fill-opacity="0.55" />
<line x1="420" y1="70" x2="420" y2="300" stroke="currentColor" stroke-width="1.5" stroke-dasharray="6,4" />
<line x1="40" y1="300" x2="740" y2="300" stroke="currentColor" stroke-width="1.5" />
<g font-size="12" fill="currentColor" text-anchor="middle">
<text x="280" y="78">Null distribution</text>
<text x="480" y="78">Alternative distribution</text>
<text x="420" y="62">Critical value</text>
<text x="480" y="322">Area right of the dashed line under the alternative = power (1 - beta)</text>
<text x="330" y="332">Area left of the line under the alternative = beta</text>
<text x="460" y="278" fill="#1a1a1a">alpha</text>
</g>
<text x="390" y="350" text-anchor="middle" font-size="11" fill="currentColor">Schematic illustration only: shapes are not drawn to scale</text>
</svg>

In the schematic, the tail of the null distribution beyond the critical value is $\alpha$. The portion of the alternative distribution that falls beyond the critical value is power. The remainder is $\beta$. Moving the alternative distribution further right (a larger effect), narrowing both curves (larger $n$ or smaller variance), or moving the critical value left (larger $\alpha$) all increase power.

### Definition and Determinants of Power

Power is conditional on a **specific** assumed effect. A statement such as "the study has 80% power" is incomplete without stating the effect size, $\alpha$, sample size, variance, test, and sidedness.

#### The Four Interlinked Quantities

| Quantity | Effect on power when increased |
| --- | --- |
| Effect size (true difference) | Power increases |
| Sample size $n$ | Power increases |
| Variability $\sigma$ | Power decreases |
| Significance level $\alpha$ | Power increases, at the cost of more false positives |
| Two-sided rather than one-sided test | Power decreases for an effect in the predicted direction |
| Allocation imbalance between groups | Power decreases for a fixed total $N$ |
| Measurement reliability | Power increases when noise is reduced |
| Pairing or blocking that removes nuisance variance | Power increases |

Given any three of effect size, $n$, $\alpha$, and power, the fourth can be calculated. This relation is the basis of power analysis.

```mermaid
flowchart LR
    ES["Effect size"] --> P["Power"]
    N["Sample size"] --> P
    A["Significance level alpha"] --> P
    V["Variability and design efficiency"] --> P
    P --> D["Probability of detecting a real effect"]
    A --> T1["Type I error rate"]
    P --> T2["Type II error rate equals 1 minus power"]
```

#### Conventional Targets

- $\alpha = 0.05$ and power of 0.80 are widely used conventions. They are not laws of nature.
- Some fields use 0.90 or higher for confirmatory or high-stakes studies.
- Stricter $\alpha$ is used when many tests are run (see the multiplicity section).
- The ratio of $\beta$ to $\alpha$ implied by the 0.80 and 0.05 convention (4:1) reflects an assumed judgment that Type I errors are worse than Type II errors. This judgment should be revisited for each study.

### Effect Size

#### Why Effect Size Matters

A $p$-value mixes together the size of an effect and the sample size. A very small effect can give $p < 0.001$ in a huge sample, and a large effect can give $p > 0.05$ in a small one. Effect sizes separate magnitude from sample size, allow comparison across studies, support meta-analysis, and feed sample size planning. They should accompany every inferential result along with a confidence interval.

#### Raw versus Standardized Effect Sizes

| Type | Example | Advantage | Limitation |
| --- | --- | --- | --- |
| **Raw** | Difference in mean blood pressure of 6 mmHg | Directly interpretable in biological or clinical terms | Depends on the measurement scale |
| **Standardized** | Cohen's $d = 0.5$ | Unitless, comparable across measures, usable in meta-analysis | Depends on the variability of the sample, which differs across populations and designs |

Raw effect sizes are preferable when the units are meaningful. Standardized measures should not be the sole reporting form. A standardized effect shrinks when the sample is more homogeneous or measurement is noisier, even though the underlying biological difference is unchanged.

#### Families of Effect Sizes

| Family | Measures | Typical context |
| --- | --- | --- |
| **Differences between means** | Cohen's $d$, Hedges' $g$, Glass's $\Delta$ | t-tests, group comparisons |
| **Variance explained** | $R^2$, $\eta^2$, partial $\eta^2$, $\omega^2$, Cohen's $f$, $f^2$ | Regression, ANOVA |
| **Association** | Pearson's $r$, Spearman's $\rho_s$ | Correlation |
| **Categorical association** | Odds ratio, relative risk, risk difference, $\phi$, Cramér's $V$, Cohen's $h$, Cohen's $w$ | Contingency tables, proportions |
| **Time to event** | Hazard ratio | Survival analysis |
| **Nonparametric** | Probability of superiority, Cliff's $\delta$, rank-biserial correlation | Rank-based tests |
| **Expression and ratio data** | Log fold change | Omics, qPCR |
| **Agreement and reliability** | Intraclass correlation coefficient, Cohen's $\kappa$ | Measurement studies |

### Effect Sizes for Means

#### Cohen's $d$

For two independent groups with means $\bar{x}_1$, $\bar{x}_2$ and a pooled standard deviation $s_p$:

$$d = \frac{\bar{x}_1 - \bar{x}_2}{s_p}, \qquad s_p = \sqrt{\frac{(n_1-1)s_1^2 + (n_2-1)s_2^2}{n_1+n_2-2}}$$

$d$ expresses the difference in units of the standard deviation. The population analogue is $\delta = (\mu_1-\mu_2)/\sigma$.

**Example: Computing $d$**

Control mice have a mean body weight of 28.4 g (SD 2.6, $n = 12$). Treated mice have a mean of 25.9 g (SD 2.9, $n = 12$).

$$s_p = \sqrt{\frac{11(2.6^2) + 11(2.9^2)}{22}} = \sqrt{\frac{74.36 + 92.51}{22}} \approx 2.754$$



$$d = \frac{28.4 - 25.9}{2.754} \approx 0.91$$

**Output**

```text
Pooled SD ≈ 2.75 g
Cohen's d ≈ 0.91 (control minus treated), a large effect by conventional benchmarks
```

#### Hedges' $g$ (Small-Sample Correction)

Cohen's $d$ is biased upward in small samples. Hedges' $g$ applies a correction factor $J$:

$$g = J\,d, \qquad J \approx 1 - \frac{3}{4(n_1+n_2)-9}$$

For $n_1+n_2 = 24$, $J \approx 1 - 3/87 \approx 0.966$, so $g \approx 0.88$.

#### Other Standardizers

- **Glass's $\Delta$** divides by the control group's SD, which is useful when treatment may change variance.
- For **paired designs**, $d_z = \bar{d}/s_d$ uses the SD of the differences, whereas $d_{av}$ uses the average of the two condition SDs. The two are not interchangeable, and which one is used must be stated. They are related through the correlation $\rho$ between conditions: $d_z = d_{av}/\sqrt{2(1-\rho)}$ when both SDs are equal.

#### Cohen's Benchmarks and Their Limits

Cohen's widely cited rough labels for $d$ are 0.2 (small), 0.5 (medium), and 0.8 (large). Cohen himself described these as conventions for use when nothing better is known. They are not universal thresholds. A "small" effect can matter greatly for a widely used treatment, while a "large" standardized effect may be biologically trivial if the raw difference is minute. Prefer benchmarks from the specific field, prior literature, or the SESOI.

#### Probability of Superiority

Under normality with equal variances, the **common language effect size** (probability that a random observation from group 1 exceeds one from group 2) is:

$$\text{PS} = \Phi\!\left(\frac{d}{\sqrt{2}}\right)$$

where $\Phi$ is the standard normal cumulative distribution function. For $d = 0.91$, $\text{PS} = \Phi(0.643) \approx 0.74$. A randomly chosen control mouse would be heavier than a randomly chosen treated mouse about 74% of the time, which may communicate magnitude better than $d$ alone.

### Effect Sizes for Variance Explained

#### Regression and Correlation

For a correlation, $r$ is itself an effect size, and $r^2$ is the proportion of variance explained. For multiple regression:

$$f^{2} = \frac{R^{2}}{1-R^{2}}$$

Cohen's rough benchmarks are $f^2 = 0.02$ (small), 0.15 (medium), and 0.35 (large), with the same caveat as above. For the incremental contribution of a set of predictors, $f^2 = (R^2_{AB} - R^2_A)/(1 - R^2_{AB})$.

The relation between $d$ and $r$ for two equal-sized groups is:

$$r = \frac{d}{\sqrt{d^{2} + 4}}$$

For $d = 0.5$, $r \approx 0.24$.

#### ANOVA

For a one-way ANOVA with $k$ groups:

$$\eta^2 = \frac{SS_{between}}{SS_{total}}, \qquad \omega^2 = \frac{SS_{between} - (k-1)MS_{within}}{SS_{total} + MS_{within}}$$

$\eta^2$ is positively biased as an estimate of the population value, and $\omega^2$ (or $\varepsilon^2$) is less biased. Partial $\eta^2$ divides by $SS_{effect} + SS_{error}$ rather than $SS_{total}$ and is not comparable across designs with different numbers of factors. Cohen's $f$ relates to $\eta^2$:

$$f = \sqrt{\frac{\eta^2}{1-\eta^2}}$$

Benchmarks for $f$ are 0.10, 0.25, and 0.40, and for $\eta^2$ roughly 0.01, 0.06, and 0.14, again as conventions only.

### Effect Sizes for Proportions and Categorical Data

For two groups with event probabilities $p_1$ (exposed or treated) and $p_0$ (reference):

| Measure | Formula | Interpretation |
| --- | --- | --- |
| **Risk difference** | $p_1 - p_0$ | Absolute change in risk |
| **Relative risk (risk ratio)** | $p_1 / p_0$ | Multiplicative change in risk |
| **Odds ratio** | $\dfrac{p_1/(1-p_1)}{p_0/(1-p_0)}$ | Ratio of odds, which approximates relative risk only when events are rare |
| **Number needed to treat** | $1/\lvert p_1 - p_0\rvert$ | Patients treated per additional event avoided or caused |
| **Cohen's $h$** | $2\arcsin\sqrt{p_1} - 2\arcsin\sqrt{p_0}$ | Variance-stabilized difference between proportions |
| **Cohen's $w$** | $\sqrt{\sum \dfrac{(P_{1,i}-P_{0,i})^2}{P_{0,i}}}$ | Chi-square goodness-of-fit or contingency effect |
| **Cramér's $V$** | $\sqrt{\dfrac{\chi^2}{N(\min(r,c)-1)}}$ | Strength of association in $r \times c$ tables |

**Example**

If 30% of control animals and 15% of treated animals develop a tumor:

```text
Risk difference     = 0.15 - 0.30 = -0.15
Relative risk       = 0.15 / 0.30 = 0.50
Odds ratio          = (0.15/0.85) / (0.30/0.70) = 0.1765 / 0.4286 ≈ 0.41
Number needed to treat ≈ 1 / 0.15 ≈ 6.7, so about 7 animals
Cohen's h           = 2*asin(sqrt(0.15)) - 2*asin(sqrt(0.30)) ≈ 0.8013 - 1.1593 = -0.358
```

The odds ratio (0.41) looks more extreme than the relative risk (0.50) because the outcome is not rare. Reporting only odds ratios can exaggerate the apparent effect to readers who interpret them as risk ratios.

### Effect Sizes for Survival, Rank-Based, and Omics Data

- **Hazard ratio (HR):** The ratio of instantaneous event rates between groups. An HR of 0.70 means a 30% lower hazard at any time under proportional hazards. Power for survival studies depends mainly on the **number of events**, not the number of participants.
- **Cliff's $\delta$ and rank-biserial correlation:** Nonparametric effect sizes based on the probability that one group's values exceed the other's. They range from $-1$ to $1$.
- **Log fold change:** In expression and abundance studies, the effect is typically $\log_2(\text{treated}/\text{control})$. A $\log_2$ fold change of 1 is a twofold increase. A fold change threshold can be combined with a significance threshold, since a statistically significant but tiny fold change may lack biological relevance, and a large fold change measured with high variance may not be significant.
- **Intraclass correlation (ICC):** The proportion of variance attributable to between-group (for example, between-litter or between-subject) differences. It determines the design effect in clustered studies.

### Conventions Summary

| Measure | Small | Medium | Large |
| --- | --- | --- | --- |
| Cohen's $d$ | 0.2 | 0.5 | 0.8 |
| Pearson's $r$ | 0.1 | 0.3 | 0.5 |
| Cohen's $f$ (ANOVA) | 0.10 | 0.25 | 0.40 |
| $f^2$ (regression) | 0.02 | 0.15 | 0.35 |
| Cohen's $w$ | 0.1 | 0.3 | 0.5 |
| Cohen's $h$ | 0.2 | 0.5 | 0.8 |

These are Cohen's original general-purpose conventions. They are not substitutes for context-specific judgment, and many fields, including parts of genetics and psychology, have observed typical effects that are smaller than these labels suggest.

### Power Analysis for Common Designs

#### Normal Approximation for Two Independent Means

For a two-sided test comparing two means with equal group size $n$ per group, common SD $\sigma$, and true difference $\Delta$:

$$n \approx \frac{2\,(z_{1-\alpha/2} + z_{1-\beta})^{2}\,\sigma^{2}}{\Delta^{2}} = \frac{2\,(z_{1-\alpha/2} + z_{1-\beta})^{2}}{d^{2}}$$

For $\alpha = 0.05$ and power 0.80, $(z_{1-\alpha/2}+z_{1-\beta})^2 = (1.960 + 0.842)^2 \approx 7.85$, so:

$$n \approx \frac{15.7}{d^{2}} \text{ per group}$$

| Standardized effect $d$ | Approx. $n$ per group (power 0.80) | Approx. $n$ per group (power 0.90) |
| --- | --- | --- |
| 0.2 | 393 | 526 |
| 0.5 | 63 | 85 |
| 0.8 | 26 | 34 |
| 1.0 | 17 | 22 |
| 1.5 | 8 | 11 |

Values are for a two-sided $\alpha = 0.05$ and are based on the normal approximation plus a small-sample adjustment, with exact t-test calculations yielding numbers within a few animals or participants of those shown. Exact numbers depend on software, and a rule of thumb is to add about 1 to 2 per group to the normal approximation when $n$ is small.

#### Exact Power with the Noncentral $t$ Distribution

For an independent two-sample $t$-test with $n$ per group, the test statistic under $H_1$ follows a noncentral $t$ distribution with $df = 2n-2$ and noncentrality parameter:

$$\lambda = d\sqrt{\frac{n}{2}}$$

Power is the probability that $|T|$ exceeds the critical value $t_{1-\alpha/2,\,df}$ under this distribution.

**Example: Power and Sample Size with Python**

```python
from statsmodels.stats.power import TTestIndPower

analysis = TTestIndPower()

# Sample size per group for d = 0.5, alpha = 0.05, power = 0.80, two-sided
n = analysis.solve_power(effect_size=0.5, alpha=0.05, power=0.80,
                         ratio=1.0, alternative='two-sided')
print(f"n per group = {n:.1f}")

# Power for n = 12 per group and d = 0.91
pw = analysis.solve_power(effect_size=0.91, nobs1=12, alpha=0.05,
                          ratio=1.0, alternative='two-sided')
print(f"power at n=12, d=0.91 = {pw:.3f}")

# Minimum detectable effect for n = 12 per group at 80% power
d_min = analysis.solve_power(nobs1=12, alpha=0.05, power=0.80,
                             ratio=1.0, alternative='two-sided')
print(f"minimum detectable d = {d_min:.2f}")
```

**Output**

```text
n per group = 63.8
power at n=12, d=0.91 = 0.68
minimum detectable d = 1.23
```

Always round sample size **up** (here, 64 per group). The values above are approximate and should be confirmed by running the code. The final lines show a **sensitivity analysis**: with 12 animals per group, only large effects ($d \gtrsim 1.2$) can be detected with 80% power, so the observed effect of $d = 0.91$ could be missed about one time in three.

#### Paired Design

For paired data, the relevant effect size is $d_z = \Delta/\sigma_d$, where $\sigma_d$ is the SD of the within-pair differences. When both conditions have SD $\sigma$ and correlation $\rho$:

$$\sigma_d = \sigma\sqrt{2(1-\rho)}$$

Higher within-subject correlation reduces $\sigma_d$ and raises power. A one-sample or paired t-test requires:

$$n_{pairs} \approx \frac{(z_{1-\alpha/2} + z_{1-\beta})^{2}}{d_z^{2}} + \text{small-sample adjustment}$$

If $\rho = 0.5$, pairing leaves $\sigma_d = \sigma$, so the paired design needs about half the total number of observations of an unpaired design for the same $d$ ($n$ pairs, giving $2n$ measurements, compared with $2n$ per group in a two-group study). If $\rho = 0$, pairing offers no advantage.

#### Unequal Group Sizes

If the allocation ratio is $k = n_2/n_1$, the required total sample size increases. The total sample size relative to equal allocation is approximately:

$$\frac{N_{unequal}}{N_{equal}} = \frac{(1+k)^2}{4k}$$

For $k = 2$ (2:1 allocation), the total rises by a factor of $9/8 = 1.125$. A 2:1 ratio costs about 12.5% more total observations, but may be justified when treatment samples are cheap or when more information on the treated group is needed. Splitting a fixed total $N$ unequally lowers power.

#### Two Proportions

For comparing proportions $p_1$ and $p_2$ with equal group sizes, a standard normal-approximation formula is:

$$n \approx \frac{\left[z_{1-\alpha/2}\sqrt{2\bar{p}(1-\bar{p})} + z_{1-\beta}\sqrt{p_1(1-p_1)+p_2(1-p_2)}\right]^{2}}{(p_1-p_2)^{2}}, \qquad \bar{p} = \frac{p_1+p_2}{2}$$

**Example: Tumor Incidence**

For $p_1 = 0.30$ (control) and $p_2 = 0.15$ (treated), $\alpha = 0.05$, power 0.80:

```python
from statsmodels.stats.power import NormalIndPower
from statsmodels.stats.proportion import proportion_effectsize

h = proportion_effectsize(0.30, 0.15)     # Cohen's h
n = NormalIndPower().solve_power(effect_size=h, alpha=0.05, power=0.80,
                                 ratio=1.0, alternative='two-sided')
print(f"Cohen's h = {h:.3f}")
print(f"n per group = {n:.1f}")
```

**Output**

```text
Cohen's h = 0.358
n per group = 122.5
```

About 123 animals per group would be required (rounding up). The result is approximate and depends on the method (arcsine, pooled normal, or exact test). Detecting differences in proportions generally requires substantially larger samples than detecting comparable standardized differences in continuous measurements, partly because a binary outcome discards information.

#### Correlation

For detecting a population correlation $\rho$ using the Fisher transformation:

$$n \approx \left(\frac{z_{1-\alpha/2} + z_{1-\beta}}{\operatorname{arctanh}(\rho)}\right)^{2} + 3$$

| True $\rho$ | Approx. $n$ for power 0.80, $\alpha = 0.05$ |
| --- | --- |
| 0.10 | 783 |
| 0.20 | 194 |
| 0.30 | 85 |
| 0.50 | 29 |
| 0.70 | 13 |

#### One-Way ANOVA

For $k$ groups with equal $n$ per group and Cohen's $f$, the noncentrality parameter of the $F$ test is:

$$\lambda = f^{2}\,N, \qquad N = k\,n$$

Power is the probability that a noncentral $F$ with $(k-1,\ N-k)$ degrees of freedom and noncentrality $\lambda$ exceeds the critical $F$.

```python
from statsmodels.stats.power import FTestAnovaPower

n_total = FTestAnovaPower().solve_power(effect_size=0.25, alpha=0.05,
                                        power=0.80, k_groups=4)
print(f"total N = {n_total:.0f}, per group ≈ {n_total/4:.0f}")
```

**Output**

```text
total N = 180, per group ≈ 45
```

Values are approximate. In `statsmodels`, the returned quantity for `FTestAnovaPower` is the total number of observations. The software convention and meaning of the result should be checked in the documentation of the version in use. Omnibus ANOVA power does not equal power for specific pairwise contrasts, which usually require more samples after multiplicity correction. Planned contrasts have different power than the omnibus test, so design the analysis around the actual primary question.

#### Regression

For testing a set of $u$ predictors in multiple regression, power is computed from the noncentral $F$ distribution with noncentrality $\lambda = f^2 (u + v + 1)$, where $v$ is the denominator degrees of freedom. A practical planning rule is that sample size must be large enough to estimate all coefficients stably (often at least 10 to 20 observations per predictor), and adequate power for the smallest effect of interest is a separate requirement.

#### Survival Analysis

For a two-group comparison with the log-rank test under proportional hazards and equal allocation, the number of **events** needed is approximately (Schoenfeld):

$$d_{events} \approx \frac{4\,(z_{1-\alpha/2} + z_{1-\beta})^{2}}{(\ln \text{HR})^{2}}$$

**Example**

For HR = 0.60, $\alpha = 0.05$, power 0.80:

$$d_{events} \approx \frac{4 \times 7.85}{(\ln 0.60)^2} = \frac{31.4}{0.261} \approx 120$$

**Output**

```text
Required events ≈ 120
```

The number of subjects to enroll is then derived from the expected event rate, follow-up duration, and dropout. If only 40% of enrolled animals or patients are expected to have an event, about 300 subjects are needed.

#### Clustered and Hierarchical Data

When observations are nested (cells within animals, pups within litters, patients within clinics), responses within a cluster are correlated with intraclass correlation $\rho_{ICC}$. The variance of a mean is inflated by the **design effect**:

$$DEFF = 1 + (m-1)\,\rho_{ICC}$$

where $m$ is the cluster size. The effective sample size is $N_{eff} = N/DEFF$.

**Example**

With 5 pups per litter and $\rho_{ICC} = 0.3$, $DEFF = 1 + 4(0.3) = 2.2$. A study with 100 pups has an effective size of about 45 independent observations. Adding pups within litters yields diminishing returns, while adding **litters** (the experimental unit when treatment is applied to the dam) raises power far more efficiently.

### Simulation-Based Power Analysis

When no closed-form formula exists, as in mixed models, nonparametric tests, unusual distributions, multi-stage designs, or complex covariate structures, power can be estimated by simulation.

```mermaid
flowchart TD
    A["Specify data-generating model and effect size"] --> B["Simulate a dataset with sample size n"]
    B --> C["Run the planned analysis and record whether p < alpha"]
    C --> D{"Repeated for many simulations?"}
    D -->|"No"| B
    D -->|"Yes"| E["Power = proportion of significant results"]
    E --> F{"Power adequate?"}
    F -->|"No"| G["Increase n or improve the design"]
    F -->|"Yes"| H["Document assumptions and finalize design"]
    G --> B
```

**Example: Simulating Power for a Mann–Whitney Test with Skewed Data**

```python
import numpy as np
from scipy import stats

rng = np.random.default_rng(42)

def sim_power(n, shift, n_sims=5000, alpha=0.05):
    hits = 0
    for _ in range(n_sims):
        control = rng.lognormal(mean=0.0, sigma=0.6, size=n)
        treated = rng.lognormal(mean=0.0 + shift, sigma=0.6, size=n)
        p = stats.mannwhitneyu(control, treated, alternative='two-sided').pvalue
        hits += p < alpha
    return hits / n_sims

for n in (10, 15, 20, 30):
    print(f"n={n:>2} per group: power ≈ {sim_power(n, shift=0.5):.2f}")
```

**Output**

```text
n=10 per group: power ≈ 0.55
n=15 per group: power ≈ 0.74
n=20 per group: power ≈ 0.86
n=30 per group: power ≈ 0.96
```

These numbers are approximate and vary with the random seed and number of simulations. The Monte Carlo error in an estimated power $\hat{P}$ from $B$ simulations is about $\sqrt{\hat{P}(1-\hat{P})/B}$, which is roughly 0.007 at $\hat{P} = 0.8$ and $B = 5000$. Use enough simulations for the precision required, and run the simulation under several plausible assumptions about variance and effect size, not just a single optimistic scenario.

### Power, Confidence Intervals, and Precision

A confidence interval conveys both the estimated effect size and its uncertainty. Interval width is a function of sample size and variability and therefore connects directly to power.

#### Interpreting Results with Confidence Intervals

| Situation | Interpretation |
| --- | --- |
| Interval excludes 0 and lies entirely above the SESOI | Evidence of a meaningful effect |
| Interval excludes 0 but includes trivial values | Statistically detectable but possibly unimportant |
| Interval includes 0 and also includes meaningful effects | Inconclusive: the study may be underpowered |
| Interval includes 0 and excludes all meaningful effects | Evidence that any effect is negligible |

"No significant difference" is not evidence of equivalence. A wide interval that spans 0 reflects ignorance and not absence of an effect.

#### Precision-Based Planning

Instead of planning for power against a hypothesized effect, a study may target a desired interval width $w$ (**accuracy in parameter estimation**). For a mean with known SD $\sigma$, the half-width $E$ of a $(1-\alpha)$ interval requires:

$$n \approx \left(\frac{z_{1-\alpha/2}\,\sigma}{E}\right)^{2}$$

For $\sigma = 10$ and $E = 3$ with 95% confidence, $n \approx (1.96 \times 10/3)^2 \approx 42.7$, so 43 observations. This approach is useful when the aim is to estimate a quantity (a prevalence, a heritability, a reference range) and not to test a hypothesis.

#### Equivalence and Non-Inferiority Testing

To show that two treatments are practically the same, the null hypothesis is that the difference is **at least as large** as a margin $\pm\Delta_{eq}$. The **two one-sided tests (TOST)** procedure rejects both $H_{01}: \mu_1-\mu_2 \le -\Delta_{eq}$ and $H_{02}: \mu_1-\mu_2 \ge \Delta_{eq}$. Equivalence holds if the $(1-2\alpha)$ confidence interval lies entirely within $(-\Delta_{eq},\ \Delta_{eq})$. The margin must be justified biologically before data collection, and a narrow margin demands a large sample. Bioequivalence studies of generic drugs commonly use a pre-specified ratio margin on a log scale, and the exact margins are set by regulators and differ by agency and product. Non-inferiority tests use only one side of the margin.

### Pitfalls and Interpretation Problems

#### Underpowered Studies

A study with low power has a reduced chance of detecting true effects. The consequences are broader than missed discoveries:

1. **Reduced positive predictive value.** If $\pi$ is the prior probability that a tested hypothesis is true, the probability that a significant result is a true positive is:

$$PPV = \frac{(1-\beta)\,\pi}{(1-\beta)\,\pi + \alpha\,(1-\pi)}$$

For $\pi = 0.10$, $\alpha = 0.05$, and power of 0.80, $PPV = 0.08/(0.08 + 0.045) = 0.64$. With power of 0.20 and the same $\pi$, $PPV = 0.02/(0.02 + 0.045) \approx 0.31$, so fewer than a third of the significant findings are real. The prior $\pi$ is generally unknown, so such numbers are illustrative.

2. **Exaggerated effect sizes (winner's curse, Type M error).** When power is low, only estimates that happen to be large cross the significance threshold, so significant estimates overestimate the true effect. Gelman and Carlin call overestimation of magnitude a **Type M error** and an incorrect sign a **Type S error**. These risks are highest when power is low.
3. **Poor replicability.** Effects found by underpowered studies are less likely to replicate and, when they do, tend to be smaller.
4. **Ethical cost.** In animal and clinical research, an underpowered study may expose subjects to risk without the ability to answer the question, whereas an overpowered study wastes resources and may use more subjects than necessary.

#### Overpowered Studies

Very large samples can make trivial effects statistically significant. Interpretation should rest on effect sizes and the SESOI, not on the $p$-value alone. In big data settings such as biobank-scale genomics, nearly every association is statistically detectable, so effect size and replication matter more than significance.

#### Post Hoc (Observed) Power

Computing power from the **observed** effect size after a study is completed is circular. Observed power is a one-to-one function of the $p$-value: a non-significant result always corresponds to low observed power (about 50% when $p = 0.05$ exactly and lower when $p$ is larger), so it adds no information beyond the $p$-value. It should not be used to argue that a null result "must reflect low power" or "reflects true absence". Appropriate alternatives are:

- Report the effect estimate with its confidence interval.
- Report a sensitivity analysis showing the effect sizes the study could have detected with, for example, 80% power.
- Use equivalence testing to support a claim of no meaningful effect.

#### Choosing the Effect Size for Planning

| Source for the assumed effect | Comment |
| --- | --- |
| **SESOI or minimum clinically important difference** | Preferred, because it targets the smallest effect worth detecting |
| **Pilot study estimate** | Highly uncertain, especially for small pilots. Using it directly often yields underpowered studies because of the winner's curse. Consider a conservative bound of the pilot interval. |
| **Published literature** | Often inflated by publication bias. Consider shrinking the estimate. |
| **Meta-analytic estimate** | More stable, though still subject to bias |
| **Cohen's conventional benchmarks** | A last resort when nothing else is known |
| **Mechanistic or biological reasoning** | Useful when thresholds follow from the system |

Variance estimates from pilots are also uncertain. A small pilot with 5 observations per group yields a very imprecise SD estimate. Using an upper confidence limit of the SD or running a sensitivity analysis across a range of plausible values is prudent. Adaptive designs with a pre-specified interim sample size re-estimation can mitigate this uncertainty, subject to proper statistical control.

#### Multiplicity

When many hypotheses are tested, the per-test $\alpha$ must be reduced to control the family-wise error rate or the false discovery rate, and power declines for fixed $n$.

| Approach | Approximate effect on power planning |
| --- | --- |
| Bonferroni ($\alpha/m$) | Use $\alpha/m$ in the sample size formula, which can increase required $n$ markedly |
| Holm and other step-down methods | Slightly more powerful than Bonferroni while controlling family-wise error |
| Benjamini–Hochberg (FDR) | Controls the expected proportion of false discoveries and is common in omics |
| Hierarchical or gatekeeping testing | Preserves power for a prespecified primary hypothesis |

For $\alpha = 0.05$ and $m = 20$ tests, the Bonferroni per-test level is 0.0025, and $z_{1-\alpha/2}$ rises from 1.96 to about 3.02. For power of 0.80 the sum $z_{1-\alpha/2}+z_{1-\beta}$ increases from about 2.80 to about 3.86, so $n$ scales by $(3.86/2.80)^2 \approx 1.9$, roughly doubling the required sample. Pre-specifying a single primary outcome avoids this penalty.

#### Other Common Pitfalls

- Treating the 0.80 power target as a requirement independent of context.
- Using technical replicates or repeated cells from the same animal as the sample size, which is **pseudoreplication** and inflates apparent $n$ and power.
- Assuming normality, equal variance, or independence in the power calculation without checking whether the analysis will actually meet them.
- Ignoring dropout, attrition, failed assays, and exclusion criteria. Inflate the target sample size by the anticipated loss (for example, $n_{enrolled} = n_{required}/(1 - \text{loss rate})$).
- Calculating power for a one-sided test chosen after seeing the data.
- Changing the primary outcome or analysis after the study begins, which invalidates the planned power.
- Conflating statistical significance with biological importance.
- Using small samples with many covariates, so that estimated coefficients are unstable.
- Interpreting a single non-significant finding from a small study as proof of no effect.
- Using unpublished sample sizes "that worked in the lab before" without a formal rationale.

### Application Areas in Biology

#### Laboratory and Animal Studies

- Sample size must be justified for ethical review. Frameworks such as the **3Rs** (Replacement, Reduction, Refinement) require using the number of animals needed for reliable results, which a power analysis helps establish.
- The **experimental unit** is the smallest independent unit to which a treatment is randomly assigned. It may be a cage, a litter, or a dish and not the individual animal or cell. Power depends on the number of experimental units.
- Blocking (for example, by litter, cage, or batch) and paired or crossover designs can increase power by removing nuisance variance.
- Reporting guidelines such as **ARRIVE 2.0** require a statement of how the sample size was determined.

#### Genomics and Other High-Dimensional Data

- Power per feature varies with expression level, variance, and effect size. Lowly expressed genes have higher relative variance and lower power.
- Both the number of biological replicates and the sequencing depth influence power, but additional replicates generally contribute more than additional depth once moderate depth is reached. This general pattern is supported by multiple benchmarking studies, but the exact trade-off depends on the assay.
- For genome-wide association studies, the stringent significance threshold commonly used is about $5\times10^{-8}$, so sample sizes must be very large to detect the small per-variant effects typical of complex traits. Power depends on the allele frequency and effect size, as the variance explained by a variant is roughly $2p(1-p)\beta^2$, where $p$ is the allele frequency and $\beta$ is the per-allele effect in SD units.
- Tools exist for RNA-seq and single-cell power analysis, and users should check that the underlying model fits their data type.

**Example: Variance Explained by a Variant**

For a variant with minor allele frequency 0.2 and a per-allele effect of 0.1 SD:

$$2p(1-p)\beta^2 = 2(0.2)(0.8)(0.01) = 0.0032$$

**Output**

```text
Variance explained ≈ 0.32% of the trait variance
Approximate N for 80% power at α = 5e-8: roughly 2 to 3 thousand ... in the order of several thousand (approximate)
```

A single-marker test with noncentrality $\lambda \approx N \times 0.0032$ needs $\lambda$ of roughly 30 at $\alpha = 5\times10^{-8}$ for 80% power, so $N$ is about 9,000 to 10,000 [Inference: based on the standard one-degree-of-freedom chi-square approximation with a critical value near 29.7]. The earlier phrase "several thousand" is an order-of-magnitude statement, and exact calculations require specific software and assumptions.

#### Clinical and Epidemiological Studies

- Phase III trials are usually powered at 80% to 90% for a pre-specified primary endpoint and minimum clinically important difference.
- Time-to-event trials are driven by the number of events.
- Cluster-randomized trials must account for the design effect.
- Sequential and adaptive designs allow interim analyses, with alpha-spending methods to control Type I error.
- Registered protocols and statistical analysis plans document the power calculation in advance.

#### Ecology and Field Biology

- Natural variability is often large, effects are small, and replication at the correct level (sites, not samples within sites) is often limited. Power may be low, so confidence intervals, effect sizes, and meta-analysis are especially important.
- Before-after-control-impact (BACI) designs and mixed models are common, and simulation is the typical route to power estimation.

### Workflow for Planning a Study

```mermaid
flowchart TD
    A["State the primary question and outcome"] --> B["Define the experimental unit and design"]
    B --> C["Choose the statistical test and sidedness"]
    C --> D["Specify the smallest effect size of interest"]
    D --> E["Estimate variability from prior data, pilot, or literature"]
    E --> F["Set alpha and target power, adjusting for multiplicity"]
    F --> G["Compute n by formula, software, or simulation"]
    G --> H["Inflate for attrition and failed samples"]
    H --> I["Run sensitivity analysis over plausible variance and effect sizes"]
    I --> J{"Feasible and ethical?"}
    J -->|"No"| K["Revise design: reduce noise, block, pair, add outcomes, or change aims"]
    K --> C
    J -->|"Yes"| L["Pre-register or document the analysis plan"]
    L --> M["Collect data, analyze, and report effect sizes with intervals"]
```

#### Stepwise Procedure

1. **Define the question** and identify one primary outcome.
2. **Identify the experimental unit** and the correct replication level.
3. **Select the analysis** (test, model, and one- or two-sided).
4. **Set the SESOI** using biological or clinical reasoning.
5. **Estimate variance** from reliable sources, and consider an upper bound.
6. **Choose $\alpha$ and power**, with adjustment for multiplicity.
7. **Calculate** $n$ using validated software (for example, G*Power, R packages such as `pwr` or `simr`, or Python's `statsmodels`) or simulation.
8. **Adjust** for attrition and exclusions.
9. **Stress-test** the plan with a sensitivity analysis.
10. **Document** all assumptions and justify the final sample size in the protocol.
11. **After the study**, report effect sizes with confidence intervals and interpret them relative to the SESOI, without computing observed power.

### Methods to Increase Power Without Increasing $n$

| Strategy | How it helps | Caution |
| --- | --- | --- |
| **Reduce measurement error** | Lower $\sigma$ through better assays and standardized protocols | May cost more per sample |
| **Use paired or repeated-measures designs** | Remove between-subject variance | Check carryover effects |
| **Block on nuisance factors** | Remove variance from known sources | Requires the factor to be measured |
| **Include informative covariates** (ANCOVA) | Reduce residual variance | Pre-specify covariates |
| **Increase the true effect (dose or contrast)** | Larger separation between conditions | Must remain biologically relevant |
| **Use a continuous rather than dichotomized outcome** | Retains information | Choose clinically meaningful measures |
| **Repeat measurements within units** | Averages out measurement noise | Does not reduce between-unit variance, so it has limits |
| **Use a one-sided test** | Raises power in one direction | Justify strongly in advance, and avoid if effects in the other direction would matter |
| **Optimize allocation** | Allocate more to the more variable group | Usually modest gains |
| **Use more efficient estimators or sequential designs** | Fewer subjects for the same power | Requires proper planning and alpha control |

### Reporting Standards

A transparent description of power and effect size should include:

1. **The primary outcome** and the statistical test used.
2. **The assumed effect size** (raw and standardized) and its justification (SESOI, pilot, literature).
3. **The assumed variability** and its source.
4. **Significance level and target power**, with sidedness.
5. **The calculated sample size**, software and version, and the adjustment for attrition.
6. **Final analyzed $n$** per group and the experimental unit.
7. **Observed effect sizes with 95% confidence intervals**, using the same measure that was planned.
8. **Handling of multiplicity**.
9. **Sensitivity analysis** when the final $n$ differs from the plan.
10. **No post hoc power** claims. Use confidence intervals and equivalence tests instead.

Example wording: "A sample size of 64 animals per group was calculated to detect a standardized mean difference of 0.5 (two-sided $\alpha = 0.05$, power 0.80, independent-samples $t$-test; G*Power 3.1). The observed difference was 2.5 g (95% CI 0.9 to 4.1 g; Hedges' $g = 0.88$)."

### Common Misconceptions

| Misconception | Clarification |
| --- | --- |
| A non-significant result means there is no effect. | It may reflect low power. Examine the confidence interval and use equivalence testing to support a claim of no meaningful effect. |
| A small $p$-value means a large effect. | $p$ depends on both effect size and $n$. |
| Power is a property of the test alone. | It depends on the assumed effect size, variability, $\alpha$, $n$, and design. |
| 80% power is a universal standard. | It is a convention. The appropriate level depends on the cost of errors. |
| Post hoc power explains a null result. | Observed power is a function of the $p$-value and carries no extra information. |
| Larger $n$ always makes a study better. | Excessive samples can detect trivial effects and waste resources, and bias or confounding is not reduced by larger $n$. |
| Cohen's labels (small, medium, large) are fixed standards. | They are rough conventions that must be checked against the field and context. |
| A high-powered study guarantees a significant result. | Power is a probability, so a study with 80% power fails to detect a true effect 20% of the time. |
| Significant results from low-power studies are reliable. | They are more likely to be false positives or to overstate the effect. |
| Standardized effect sizes are always comparable across studies. | They depend on the study's variability and design and may differ even when the raw effect is the same. |
| Adding technical replicates raises the effective sample size. | Technical replicates reduce measurement noise only. The number of independent biological units determines inferential power. |
| Power depends on the sample size only. | Reducing noise or using a better design can matter as much as increasing $n$. |

**Key Points**

- **Power** ($1-\beta$) is the probability of rejecting a false null hypothesis for a specified true effect. It is determined jointly by effect size, sample size, variability, $\alpha$, and design.
- **Effect size** expresses the magnitude of a result independent of sample size, and should be reported in raw and, where useful, standardized form with confidence intervals.
- Common effect size measures include Cohen's $d$ and Hedges' $g$ for means, $r$, $R^2$, $\eta^2$, and $f$ for variance explained, odds ratios, relative risks, and Cohen's $h$ for categorical data, hazard ratios for survival, and log fold changes for omics.
- Plan studies **a priori** using the smallest effect size of interest, realistic variance estimates, and the correct experimental unit, and round sample sizes up and inflate for attrition.
- Use noncentral distributions, validated software, or **simulation** for exact or complex designs.
- Underpowered studies yield low positive predictive value, exaggerated effects (Type M error), and poor replicability.
- Never use **post hoc observed power**. Use confidence intervals, sensitivity analysis, and equivalence tests.
- Account for **multiplicity**, **clustering** (design effect), and **pseudoreplication**, which strongly affect real power.
- Increase power through reduced noise, pairing, blocking, covariates, and better designs, not only through larger $n$.
- Report the assumptions, calculations, and effect sizes with intervals so that others can evaluate the study's informativeness.

**Conclusion**

Statistical power and effect size shift attention from asking whether an effect exists to asking how large it is and whether a study could reliably detect effects of biological importance. Rigorous planning links a justified smallest effect of interest, realistic variability, an appropriate design, and the correct unit of replication to a defensible sample size. Interpreting results through effect estimates and confidence intervals, rather than $p$-values alone, protects against both false positives and unfounded claims of "no effect". These practices underlie reproducible laboratory, clinical, ecological, and genomic research and support responsible use of animals, participants, and resources.

**Related Topics**

- Hypothesis testing, $p$-values, and confidence intervals
- Type I and Type II error control and multiple testing correction
- Experimental design: randomization, blocking, and replication
- t-tests, ANOVA, and nonparametric alternatives
- Correlation and linear regression
- Meta-analysis and pooled effect size estimation
- Equivalence and non-inferiority testing
- Mixed-effects models and clustered data
- Survival analysis and event-driven trial design
- Bayesian approaches to sample size and evidence
- Reproducibility, preregistration, and reporting guidelines (ARRIVE, CONSORT)
- Power analysis in genomics, GWAS, and RNA-seq
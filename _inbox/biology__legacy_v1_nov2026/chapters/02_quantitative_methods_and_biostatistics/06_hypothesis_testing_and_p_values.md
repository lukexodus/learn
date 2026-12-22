## Hypothesis Testing and P Values


### Overview

**Hypothesis testing** is a formal framework for deciding whether observed data are compatible with a specified statistical model, usually one that represents "no effect" or "no difference." The **$p$ value** is the central quantity reported by most tests. It summarizes how surprising the observed data (or more extreme data) would be if that model, called the **null hypothesis**, were true.

In biology, hypothesis tests are used to compare treatment and control groups, assess associations between variables, test whether allele frequencies depart from expectation, evaluate differential gene expression, and judge whether model terms contribute to explaining variation.

| Term | Definition | Biological Example |
| --- | --- | --- |
| Null hypothesis ($H_0$) | A specific statement of no effect, no difference, or no association | Mean enzyme activity is equal in mutant and wild-type cells |
| Alternative hypothesis ($H_1$ or $H_A$) | The complement of $H_0$ within the model, what is concluded if $H_0$ is rejected | Mean enzyme activity differs between mutant and wild type |
| Test statistic | A function of the data that measures departure from $H_0$ | $t$, $z$, $\chi^2$, $F$ |
| Null distribution | Distribution of the test statistic assuming $H_0$ is true | A $t$ distribution with $\nu$ degrees of freedom |
| $p$ value | Probability, assuming $H_0$ and all model assumptions hold, of obtaining a test statistic at least as extreme as the one observed | $p = 0.03$ |
| Significance level ($\alpha$) | Pre-specified threshold for rejecting $H_0$, equal to the tolerated Type I error rate | $\alpha = 0.05$ |
| Effect size | Magnitude of the difference or association | Mean difference, odds ratio, Cohen's $d$ |
| Power ($1-\beta$) | Probability of rejecting $H_0$ when a specified alternative is true | 80% |

**Key Points**

- A $p$ value is a statement about the data under an assumed model. It is not the probability that the null hypothesis is true.
- A small $p$ value indicates that the data are unusual under the full set of assumptions, which includes the null hypothesis plus assumptions such as independence, random sampling, and distributional form.
- Statistical significance is not biological importance. Effect sizes and uncertainty intervals are needed to judge relevance.
- The Neyman–Pearson decision framework and Fisher's significance-testing framework are historically distinct, and modern practice often blends them.

### The Logic of Hypothesis Testing

```mermaid
flowchart TD
    A["Biological question"] --> B["State H0 and H1"]
    B --> C["Choose alpha, test, and sample size before data collection"]
    C --> D["Collect data under the design"]
    D --> E["Check assumptions"]
    E --> F["Compute test statistic"]
    F --> G["Compute p value from null distribution"]
    G --> H{"p <= alpha?"}
    H -->|"Yes"| I["Reject H0: data inconsistent with null model"]
    H -->|"No"| J["Fail to reject H0: data do not provide sufficient evidence against it"]
    I --> K["Report effect size, confidence interval, and limitations"]
    J --> K
```

The reasoning resembles **proof by contradiction in a probabilistic form**: assume $H_0$, ask how probable data like these would be, and if that probability is very small, doubt the assumption. Failing to reject $H_0$ is not evidence that $H_0$ is true. It indicates only that the data were not sufficiently inconsistent with it, which may reflect low power.

### Part 1: Formulating Hypotheses

#### Null and Alternative Hypotheses

| Test Type | $H_0$ | $H_1$ | Rejection Region |
| --- | --- | --- | --- |
| Two-sided (two-tailed) | $\mu_1 = \mu_2$ | $\mu_1 \neq \mu_2$ | Both tails |
| One-sided, upper | $\mu_1 \leq \mu_2$ | $\mu_1 > \mu_2$ | Upper tail |
| One-sided, lower | $\mu_1 \geq \mu_2$ | $\mu_1 < \mu_2$ | Lower tail |

- Hypotheses concern **population parameters**, never sample statistics.
- Choose one- or two-sided tests **before** seeing the data. A one-sided test is justified only when an effect in the opposite direction would be treated the same as no effect (or is impossible), and the direction was specified in advance.
- A **point null** (for example, $\mu_1 - \mu_2 = 0$) is rarely exactly true in biology. In large samples, trivially small differences become statistically significant, which is why effect sizes matter.

#### Scientific Versus Statistical Hypotheses

A **scientific hypothesis** is a proposed explanation (for example, "a drug inhibits kinase activity"). A **statistical hypothesis** is a testable statement about parameters of a probability model (for example, "mean phosphorylation is lower in treated than untreated cells"). Rejecting a statistical null does not by itself confirm the scientific hypothesis, because other explanations (confounding, batch effects, measurement artifacts) may produce the same data.

#### Equivalence and Non-Inferiority Hypotheses

Standard tests are poorly suited to demonstrating that two treatments are similar. **Equivalence testing** reverses the roles: the null states that the difference is at least as large as a pre-specified margin $\Delta$, and the alternative states that the difference lies within $(-\Delta, +\Delta)$. The **two one-sided tests (TOST)** procedure rejects both $H_0: \theta \leq -\Delta$ and $H_0: \theta \geq +\Delta$. The margin $\Delta$ must be justified on biological grounds before data collection.

### Part 2: The P Value in Detail

#### Formal Definition

For an observed test statistic $t_{obs}$ and a null distribution $T$:

$$p_{\text{two-sided}} = P\left(|T| \geq |t_{obs}| \;\middle|\; H_0\right)$$



$$p_{\text{upper}} = P\left(T \geq t_{obs} \;\middle|\; H_0\right)$$

For a standard normal test statistic, a $z$ value of $1.96$ gives a two-sided $p \approx 0.05$.

#### What the P Value Is and Is Not

| Statement | Correct? | Explanation |
| --- | --- | --- |
| "The probability of data at least this extreme if $H_0$ and all assumptions are true" | Yes | The definition |
| "The probability that $H_0$ is true" | No | That is a posterior probability requiring prior information (Bayesian) |
| "The probability that the result occurred by chance alone" | No (misleading) | The $p$ value is computed assuming chance alone, so it cannot be the probability of that assumption |
| "The probability of replicating the result" | No | Replication probability depends on the true effect and power |
| "$1 - p$ is the probability that the alternative is true" | No | Same error as above |
| "A small $p$ means a large or important effect" | No | $p$ depends on both effect size and sample size |
| "$p > 0.05$ means no effect" | No | Absence of evidence is not evidence of absence |
| "The $p$ value measures compatibility of data with the null model" | Yes | The statistical interpretation endorsed by the American Statistical Association's 2016 statement |

The American Statistical Association (2016) emphasized six principles: $p$ values can indicate incompatibility between data and a specified model, they do not measure the probability that a hypothesis is true, conclusions should not rest solely on whether $p$ passes a threshold, proper inference requires full reporting and transparency, a $p$ value does not measure effect size or importance, and by itself a $p$ value is not a good measure of evidence about a model.

#### Distribution of P Values

If $H_0$ is true and the test is valid with a continuous test statistic, $p$ values are **uniformly distributed** on $[0, 1]$. If a real effect exists, the distribution is skewed toward small values, with greater skew for higher power. This property underlies methods such as the false discovery rate and diagnostic histograms of $p$ values in genomics.

```python
import numpy as np
from scipy import stats

rng = np.random.default_rng(seed=10)
n_sim, n = 10_000, 20

# Under H0: both groups from the same distribution
p_null = np.array([
    stats.ttest_ind(rng.normal(0, 1, n), rng.normal(0, 1, n)).pvalue
    for _ in range(n_sim)
])

# Under H1: true difference of 0.8 SD
p_alt = np.array([
    stats.ttest_ind(rng.normal(0, 1, n), rng.normal(0.8, 1, n)).pvalue
    for _ in range(n_sim)
])

print(f"Under H0: P(p < 0.05) = {(p_null < 0.05).mean():.3f}")
print(f"Under H0: P(p < 0.50) = {(p_null < 0.50).mean():.3f}")
print(f"Under H1: P(p < 0.05) = {(p_alt  < 0.05).mean():.3f}   (empirical power)")
```

**Output** (illustrative, simulation results vary with seed and library version)



```
Under H0: P(p < 0.05) = 0.050
Under H0: P(p < 0.50) = 0.500
Under H1: P(p < 0.05) = 0.690
```

**Conclusion:** Under a true null the proportion of $p$ values below any threshold $c$ is approximately $c$, which is the signature of uniformity and the reason the false positive rate equals $\alpha$. Under the alternative, small $p$ values are more common, and the proportion below $0.05$ estimates power.

#### Dependence on Sample Size

For a fixed true effect, the expected $p$ value shrinks as $n$ grows, so a trivially small difference can yield a tiny $p$ value in a very large study. For a two-sample comparison with equal group sizes $n$ and common standard deviation $\sigma$:

$$z \approx \frac{\bar{x}_1 - \bar{x}_2}{\sigma\sqrt{2/n}}$$

so the test statistic grows with $\sqrt{n}$ for a fixed mean difference.

### Part 3: Errors, Significance Level, and Power

#### Decision Table

|  | $H_0$ true | $H_0$ false |
| --- | --- | --- |
| **Reject $H_0$** | Type I error (false positive), probability $\alpha$ | Correct decision, probability $1-\beta$ (power) |
| **Fail to reject $H_0$** | Correct decision, probability $1-\alpha$ | Type II error (false negative), probability $\beta$ |

- **Type I error rate** is controlled by the choice of $\alpha$ (if assumptions hold).
- **Type II error rate** $\beta$ depends on effect size, variability, sample size, and $\alpha$.
- Lowering $\alpha$ reduces false positives but, at fixed $n$, increases false negatives.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 330" width="640" height="330" role="img" aria-label="Null and alternative sampling distributions showing alpha, beta, and power">
<rect width="640" height="330" fill="#ffffff" />
<text x="320" y="26" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#1a1a1a">Type I Error, Type II Error, and Power (svg_diagram)</text>
<line x1="40" y1="260" x2="600" y2="260" stroke="#37474f" stroke-width="2" />
<path d="M60,260 C110,260 150,60 220,60 C290,60 330,260 380,260 Z" fill="#bbdefb" fill-opacity="0.6" stroke="#1565c0" stroke-width="2" />
<path d="M200,260 C250,260 290,60 360,60 C430,60 470,260 520,260 Z" fill="#ffe0b2" fill-opacity="0.6" stroke="#ef6c00" stroke-width="2" />
<line x1="330" y1="70" x2="330" y2="260" stroke="#c62828" stroke-width="2" stroke-dasharray="6,4" />
<text x="330" y="285" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#c62828">critical value</text>
<text x="220" y="52" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#1565c0">Null distribution</text>
<text x="360" y="52" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#ef6c00">Alternative distribution</text>
<text x="355" y="245" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#1a1a1a">alpha</text>
<text x="290" y="245" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#1a1a1a">beta</text>
<text x="420" y="200" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#1a1a1a">power = 1 - beta</text>
<text x="320" y="312" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#546e7a">Schematic only. Areas are not drawn to scale.</text>
</svg>

#### Power and Sample Size

**Power** is the probability of detecting a true effect of a specified size. It increases with larger effect size, larger $n$, smaller variability, and larger $\alpha$.

For a two-sample comparison of means with equal group sizes, the approximate sample size per group is:

$$n \approx \frac{2\,(z_{1-\alpha/2} + z_{1-\beta})^2\,\sigma^2}{\delta^2}$$

where $\delta$ is the smallest biologically meaningful difference and $\sigma$ is the common standard deviation.

**Example:** To detect $\delta = 5$ units with $\sigma = 8$, $\alpha = 0.05$ (two-sided), and 80% power:

$$n \approx \frac{2(1.96 + 0.84)^2 (8)^2}{5^2} = \frac{2(7.84)(64)}{25} \approx 40.1$$

so about 41 per group (slightly more with the exact $t$ distribution).

```python
from statsmodels.stats.power import TTestIndPower

analysis = TTestIndPower()
d = 5 / 8   # Cohen's d = delta / sigma

n_per_group = analysis.solve_power(effect_size=d, alpha=0.05, power=0.80,
                                   ratio=1.0, alternative="two-sided")
print(f"Required n per group: {n_per_group:.1f}")

achieved = analysis.power(effect_size=d, nobs1=20, alpha=0.05, ratio=1.0)
print(f"Power with n = 20 per group: {achieved:.2f}")
```

**Output** (approximate, depends on library version)



```
Required n per group: 41.6
Power with n = 20 per group: 0.43
```

**Conclusion:** The exact $t$-based calculation requires about 42 per group, slightly above the normal approximation. With only 20 per group the test would detect this effect less than half the time, so a nonsignificant result would be uninformative. Power analysis should be performed before data collection using a biologically justified effect size, not an effect size estimated from the same dataset (post hoc or "observed" power adds no information beyond the $p$ value).

#### Consequences of Low Power

- Many true effects go undetected.
- Significant results from underpowered studies tend to overestimate effect sizes (the "winner's curse" or Type M error), and have a higher chance of having the wrong sign (Type S error).
- The proportion of significant findings that are true positives (the positive predictive value) falls as power and prior plausibility fall.

$$PPV = \frac{(1-\beta)\,\pi}{(1-\beta)\,\pi + \alpha\,(1-\pi)}$$

where $\pi$ is the prior probability that a tested hypothesis is truly non-null.

**Example:** With $\pi = 0.10$, $\alpha = 0.05$, and power $= 0.80$:

$$PPV = \frac{0.80 \times 0.10}{0.80 \times 0.10 + 0.05 \times 0.90} = \frac{0.080}{0.125} = 0.64$$

so only 64% of "significant" results would be true effects. With power $= 0.20$, $PPV = \frac{0.02}{0.02 + 0.045} \approx 0.31$.

### Part 4: Common Tests and When to Use Them

#### Test Selection by Data and Question

| Question | Data | Parametric Test | Non-Parametric or Alternative |
| --- | --- | --- | --- |
| One sample mean vs a reference | Continuous | One-sample $t$ test | Wilcoxon signed-rank test |
| Two independent group means | Continuous | Welch's $t$ test (or pooled $t$ if variances equal) | Mann–Whitney $U$ (Wilcoxon rank-sum) |
| Two paired measurements | Continuous | Paired $t$ test | Wilcoxon signed-rank test |
| Three or more group means | Continuous | One-way ANOVA | Kruskal–Wallis test |
| Two factors | Continuous | Two-way ANOVA | Permutation or rank-based methods |
| Repeated or clustered data | Continuous | Linear mixed-effects model | Generalized estimating equations |
| Association of two continuous variables | Continuous | Pearson correlation, linear regression | Spearman or Kendall correlation |
| Association of two categorical variables | Counts | Chi-square test of independence | Fisher's exact test |
| Observed vs expected category counts | Counts | Chi-square goodness-of-fit | Exact multinomial test |
| Proportion vs a reference | Binary | One-sample $z$ test for proportion | Exact binomial test |
| Count outcomes | Counts | Poisson or negative binomial regression | Permutation tests |
| Binary outcome with predictors | Binary | Logistic regression | Exact logistic regression |
| Time-to-event | Survival | Log-rank test, Cox regression | Permutation approaches |
| Equality of variances | Continuous | Levene's test, Brown–Forsythe | Fligner–Killeen test |

```mermaid
flowchart TD
    A["Outcome variable type"] --> B{"Continuous?"}
    B -->|"Yes"| C{"How many groups?"}
    B -->|"No"| D{"Categorical counts or binary?"}
    C -->|"One or two"| E{"Paired?"}
    C -->|"Three or more"| F{"Assumptions met?"}
    E -->|"Yes"| G["Paired t test or Wilcoxon signed-rank"]
    E -->|"No"| H["Welch t test or Mann-Whitney U"]
    F -->|"Yes"| I["ANOVA with post hoc comparisons"]
    F -->|"No"| J["Kruskal-Wallis or permutation test"]
    D --> K{"Expected counts at least 5?"}
    K -->|"Yes"| L["Chi-square test"]
    K -->|"No"| M["Fisher exact test"]
```

#### The $t$ Tests

**One-sample $t$ test** compares a sample mean $\bar{x}$ with a hypothesized value $\mu_0$:

$$t = \frac{\bar{x} - \mu_0}{s/\sqrt{n}}, \qquad \nu = n - 1$$

**Welch's two-sample $t$ test** does not assume equal variances:

$$t = \frac{\bar{x}_1 - \bar{x}_2}{\sqrt{\dfrac{s_1^2}{n_1} + \dfrac{s_2^2}{n_2}}}$$

with Welch–Satterthwaite degrees of freedom:

$$\nu \approx \frac{\left(\dfrac{s_1^2}{n_1} + \dfrac{s_2^2}{n_2}\right)^2}{\dfrac{(s_1^2/n_1)^2}{n_1-1} + \dfrac{(s_2^2/n_2)^2}{n_2-1}}$$

**Paired $t$ test** analyzes the within-pair differences $d_i$:

$$t = \frac{\bar{d}}{s_d/\sqrt{n}}, \qquad \nu = n-1$$

Assumptions: independent observations (or independent pairs), approximately normal sampling distribution of the mean (satisfied in larger samples by the central limit theorem, although strongly skewed or heavy-tailed data need larger $n$), and no extreme outliers. Welch's version is generally recommended as the default for two independent groups.

**Example: Welch's $t$ test with effect size and confidence interval**

```python
import numpy as np
from scipy import stats

# Relative expression of a gene (arbitrary units), independent biological replicates
wild_type = np.array([1.02, 0.95, 1.10, 0.89, 1.05, 0.98, 1.12, 0.93])
mutant    = np.array([1.41, 1.28, 1.55, 1.19, 1.47, 1.36, 1.60, 1.33])

res = stats.ttest_ind(mutant, wild_type, equal_var=False)

n1, n2 = len(mutant), len(wild_type)
m1, m2 = mutant.mean(), wild_type.mean()
v1, v2 = mutant.var(ddof=1), wild_type.var(ddof=1)

diff = m1 - m2
se = np.sqrt(v1 / n1 + v2 / n2)
df = (v1/n1 + v2/n2)**2 / ((v1/n1)**2/(n1-1) + (v2/n2)**2/(n2-1))
tcrit = stats.t.ppf(0.975, df)
ci = (diff - tcrit * se, diff + tcrit * se)

sp = np.sqrt(((n1-1)*v1 + (n2-1)*v2) / (n1 + n2 - 2))
cohens_d = diff / sp

print(f"Mean difference = {diff:.3f}")
print(f"Welch t({df:.1f}) = {res.statistic:.2f}, p = {res.pvalue:.2e}")
print(f"95% CI for difference = ({ci[0]:.3f}, {ci[1]:.3f})")
print(f"Cohen's d = {cohens_d:.2f}")
```

**Output** (approximate)



```
Mean difference = 0.375
Welch t(13.9) = 9.61, p = 1.4e-07
95% CI for difference = (0.291, 0.459)
Cohen's d = 4.80
```

**Conclusion:** The mutant shows higher mean expression, with a confidence interval that excludes zero and a very large standardized effect. A complete report states the estimate, its uncertainty, the test statistic with degrees of freedom, the $p$ value, and the design (here, independent biological replicates). A $p$ value alone would not convey that the difference is about $0.38$ units.

#### Chi-Square Tests

For observed counts $O_i$ and expected counts $E_i$:

$$\chi^2 = \sum_{i} \frac{(O_i - E_i)^2}{E_i}$$

- **Goodness-of-fit:** $\nu = k - 1 - m$, where $k$ is the number of categories and $m$ is the number of parameters estimated from the data.
- **Test of independence** in an $r \times c$ table: $E_{ij} = \dfrac{(\text{row}_i)(\text{column}_j)}{N}$ and $\nu = (r-1)(c-1)$.
- Expected counts are conventionally required to be at least about 5 in most cells. Fisher's exact test or simulation-based $p$ values are preferred otherwise.

**Example: Mendelian ratio**

A dihybrid cross is expected to yield a 9:3:3:1 phenotypic ratio. In 160 offspring, the observed counts are 86, 31, 29, and 14.

| Phenotype | Observed | Expected ($160 \times$ proportion) |
| --- | --- | --- |
| A_B_ | 86 | 90 |
| A_bb | 31 | 30 |
| aaB_ | 29 | 30 |
| aabb | 14 | 10 |

$$\chi^2 = \frac{(86-90)^2}{90} + \frac{(31-30)^2}{30} + \frac{(29-30)^2}{30} + \frac{(14-10)^2}{10} = 0.178 + 0.033 + 0.033 + 1.600 = 1.844$$

With $\nu = 3$, the critical value at $\alpha = 0.05$ is $7.815$, and the corresponding $p \approx 0.61$.

```python
from scipy import stats

observed = [86, 31, 29, 14]
total = sum(observed)
expected = [total * r / 16 for r in (9, 3, 3, 1)]

chi2, p = stats.chisquare(f_obs=observed, f_exp=expected)
print(f"chi2 = {chi2:.3f}, df = 3, p = {p:.3f}")
```

**Output**



```
chi2 = 1.844, df = 3, p = 0.605
```

**Conclusion:** The data do not depart detectably from the 9:3:3:1 expectation. This does not prove the ratio is exactly correct. It indicates that departures of this size are common by chance with 160 offspring.

#### Fisher's Exact Test

For a $2 \times 2$ table, Fisher's exact test computes the probability of the observed table (and more extreme ones) from the hypergeometric distribution, conditional on the margins. It is appropriate for small counts.

```python
from scipy import stats

#                 survived  died
table = [[9, 1],   # treated
         [4, 6]]   # control

odds_ratio, p = stats.fisher_exact(table, alternative="two-sided")
print(f"Odds ratio (sample) = {odds_ratio:.1f}, p = {p:.3f}")
```

**Output** (approximate)



```
Odds ratio (sample) = 13.5, p = 0.057
```

**Conclusion:** The sample odds ratio is large, but with only 20 animals the evidence against the null is borderline at the conventional threshold, and the odds ratio's confidence interval would be extremely wide. This illustrates why the $p$ value and the estimate must be interpreted together.

#### Analysis of Variance (ANOVA)

One-way ANOVA tests $H_0: \mu_1 = \mu_2 = \cdots = \mu_k$ by comparing between-group variability to within-group variability:

$$F = \frac{MS_{between}}{MS_{within}} = \frac{SS_B/(k-1)}{SS_W/(N-k)}$$

A significant $F$ indicates that at least one mean differs, but does not say which. **Post hoc procedures** (Tukey's HSD, Dunnett's test for comparison with a control, Holm-adjusted pairwise tests) identify which groups differ while controlling the family-wise error rate. Planned contrasts specified in advance have greater power than post hoc comparisons.

| ANOVA Assumption | Check | If Violated |
| --- | --- | --- |
| Independence | Study design | Mixed models, blocking |
| Normal residuals | Q–Q plot of residuals | Transformation, non-parametric test, robust methods |
| Homogeneity of variance | Residual plots, Levene's test | Welch's ANOVA, variance-stabilizing transformation |

Effect size for ANOVA: $\eta^2 = \dfrac{SS_B}{SS_{total}}$, the proportion of total variance explained by the grouping factor. Partial $\eta^2$ and $\omega^2$ (less biased) are common alternatives.

#### Non-Parametric and Permutation Tests

- **Rank-based tests** replace values with ranks and assume fewer distributional conditions, although the Mann–Whitney test compares distributions generally and only addresses medians if the distributions have the same shape.
- **Permutation tests** build the null distribution by randomly reassigning group labels many times and recomputing the statistic. Under random assignment or exchangeability, they provide valid $p$ values without a parametric distribution.

```python
import numpy as np

rng = np.random.default_rng(seed=5)

a = np.array([12.1, 14.3, 11.8, 15.0, 13.2, 12.9])
b = np.array([15.4, 16.1, 14.8, 17.3, 15.9, 16.6])

obs = b.mean() - a.mean()
pooled = np.concatenate([a, b])
n_a = len(a)

n_perm = 20_000
count = 0
for _ in range(n_perm):
    rng.shuffle(pooled)
    diff = pooled[n_a:].mean() - pooled[:n_a].mean()
    if abs(diff) >= abs(obs):
        count += 1

# Add 1 to numerator and denominator so p is never exactly zero
p_perm = (count + 1) / (n_perm + 1)
print(f"Observed difference = {obs:.2f}, permutation p = {p_perm:.4f}")
```

**Output** (approximate)



```
Observed difference = 3.37, permutation p = 0.0020
```

**Conclusion:** With 6 per group there are only $\binom{12}{6} = 924$ distinct label arrangements, so the smallest achievable two-sided exact $p$ value is $2/924 \approx 0.0022$. The Monte Carlo estimate is consistent with that bound. The test makes no normality assumption but still requires exchangeability under $H_0$.

#### Correlation and Regression Tests

For a simple linear regression $y = \beta_0 + \beta_1 x + \varepsilon$, the test of $H_0: \beta_1 = 0$ uses:

$$t = \frac{\hat{\beta}_1}{SE(\hat{\beta}_1)}, \qquad \nu = n - 2$$

For Pearson's $r$, the equivalent statistic is $t = r\sqrt{\dfrac{n-2}{1-r^2}}$. A significant slope indicates evidence of a linear association, not causation, and the coefficient of determination $R^2$ describes how much variance is explained.

### Part 5: Confidence Intervals and Their Relation to Tests

A $(1-\alpha)$ confidence interval is a range computed by a procedure that, over repeated sampling, would contain the true parameter in $(1-\alpha)$ of repetitions. For a mean:

$$\bar{x} \pm t_{1-\alpha/2,\,n-1}\,\frac{s}{\sqrt{n}}$$

| Relationship | Statement |
| --- | --- |
| Duality | A two-sided test of $H_0: \theta = \theta_0$ at level $\alpha$ rejects exactly when $\theta_0$ lies outside the $(1-\alpha)$ interval (for tests and intervals constructed from the same statistic) |
| Information | The interval displays the size and precision of the estimate, which the $p$ value does not |
| Interpretation | An interval is not a probability statement about the fixed parameter for a given dataset. The 95% refers to the long-run coverage of the procedure |
| Overlap rule | Overlapping 95% intervals for two group means do not necessarily imply a nonsignificant difference. Compare the interval for the difference itself |

Reporting estimates with intervals shifts attention from a binary decision to the **range of effects compatible with the data**, which supports judgments about biological relevance.

### Part 6: Multiple Testing

#### The Problem

When $m$ independent true-null tests are each performed at level $\alpha$, the probability of at least one false positive (the **family-wise error rate**, FWER) is:

$$FWER = 1 - (1-\alpha)^m$$

**Example:** With $\alpha = 0.05$ and $m = 20$, $FWER = 1 - 0.95^{20} \approx 0.64$. In an RNA-seq experiment testing 20,000 genes, about $20{,}000 \times 0.05 = 1{,}000$ false positives are expected if every gene were truly null.

#### Error Rates

| Quantity | Definition | Typical Use |
| --- | --- | --- |
| Per-comparison error rate | Probability of a Type I error for a single test | Single pre-specified test |
| Family-wise error rate (FWER) | Probability of at least one Type I error among all tests | Confirmatory studies, small families of tests |
| False discovery rate (FDR) | Expected proportion of rejected nulls that are false | Exploratory, high-dimensional data (genomics, proteomics) |

#### Correction Procedures

| Method | Controls | Rule | Notes |
| --- | --- | --- | --- |
| Bonferroni | FWER | Reject if $p_i \leq \alpha/m$ | Simple, conservative, valid under any dependence |
| Holm (step-down) | FWER | Order $p_{(1)} \le \cdots \le p_{(m)}$, reject $p_{(i)}$ while $p_{(i)} \leq \alpha/(m-i+1)$ | Uniformly more powerful than Bonferroni |
| Tukey HSD | FWER | Studentized range distribution | All pairwise comparisons after ANOVA |
| Dunnett | FWER | Comparisons with one control | More powerful than all-pairs methods when appropriate |
| Benjamini–Hochberg (BH) | FDR | Find the largest $i$ with $p_{(i)} \leq \dfrac{i}{m}q$, reject all with rank $\leq i$ | Valid for independent or positively dependent tests |
| Benjamini–Yekutieli | FDR | BH with a harmonic-sum penalty | Valid under arbitrary dependence, more conservative |
| Storey's $q$ value | FDR | Estimates proportion of true nulls, $\hat{\pi}_0$ | Often more powerful when many true effects exist |

**Example**

```python
import numpy as np
from statsmodels.stats.multitest import multipletests

pvals = np.array([0.001, 0.008, 0.013, 0.021, 0.040, 0.095, 0.320, 0.610])

for method in ("bonferroni", "holm", "fdr_bh"):
    reject, p_adj, _, _ = multipletests(pvals, alpha=0.05, method=method)
    print(f"{method:>10}: rejections = {reject.sum()}, adjusted p = {np.round(p_adj, 3)}")
```

**Output**



```
bonferroni: rejections = 2, adjusted p = [0.008 0.064 0.104 0.168 0.32  0.76  1.    1.   ]
      holm: rejections = 2, adjusted p = [0.008 0.056 0.091 0.126 0.2   0.38  0.64  0.64 ]
    fdr_bh: rejections = 4, adjusted p = [0.008 0.032 0.035 0.042 0.064 0.127 0.366 0.61 ]
```

**Conclusion:** The FDR procedure is the least conservative of the three, rejecting four hypotheses while the FWER methods reject two. The choice should be justified by the goal: FWER control for confirmatory claims where any false positive is costly, FDR control for screening where a small, known proportion of false leads is acceptable.

#### Guidance

- Define the **family of tests** before analysis, and report how many tests were performed.
- Distinguish **confirmatory** (pre-specified) from **exploratory** analyses, and apply corrections accordingly.
- A single pre-specified primary hypothesis does not require correction, whereas data dredging across many outcomes, subgroups, or time points does.

### Part 7: Assumptions, Robustness, and Diagnostics

Every $p$ value is conditional on a full model, not only on the null hypothesis.

| Assumption | Consequence of Violation | Diagnostic or Remedy |
| --- | --- | --- |
| Independence of observations | Inflated Type I error (underestimated standard errors) | Design check, mixed models, cluster-robust SEs |
| Random sampling or random assignment | Bias, invalid inference to the population or causal claims | Randomization, careful design |
| Normality (for $t$, ANOVA, regression residuals) | Mild effects when $n$ is moderate and distributions are symmetric, more serious with heavy tails or small $n$ | Q–Q plots, transformation, permutation or rank tests |
| Homogeneity of variance | Poor error control, especially with unequal group sizes | Welch corrections, robust SEs, transformation |
| Correct model specification | Bias and invalid $p$ values | Residual diagnostics, model comparison |
| Expected counts adequate (chi-square) | Poor approximation | Exact or simulation-based tests |

**Pseudoreplication** is a specific and common violation of independence: treating repeated measurements on the same animal, plant, plate, or pond as independent replicates. The **unit of replication** is the smallest unit to which a treatment is independently applied, and the degrees of freedom should reflect it.

**Preliminary testing of assumptions** (for example, testing normality before choosing a $t$ test) can distort the overall error rates of the two-stage procedure, so graphical diagnostics and robust default methods (such as Welch's test) are often preferred.

### Part 8: Misuse and Reproducibility Problems

| Problem | Description | Safeguard |
| --- | --- | --- |
| $p$-hacking | Trying multiple analyses, exclusions, or outcomes until $p < 0.05$ | Pre-registration, a written analysis plan |
| HARKing | Presenting post hoc hypotheses as if formulated in advance | Label exploratory findings as such |
| Optional stopping | Collecting data until significance appears, then stopping | Fixed sample size or valid sequential designs |
| Dichotomania | Treating $p = 0.049$ and $p = 0.051$ as categorically different | Report exact $p$, estimates, and intervals |
| Selective reporting | Publishing only significant outcomes | Report all pre-specified outcomes, registered reports |
| "Difference of significance" error | Concluding two effects differ because one is significant and the other is not | Test the difference directly (interaction test) |
| Pseudoreplication | Inflated sample size from non-independent units | Correct unit of analysis, mixed models |
| Confusing statistical and practical significance | Large $n$ makes trivial effects significant | Interpret effect sizes against minimal important differences |
| Misinterpreting a nonsignificant result | Treating $p > 0.05$ as proof of no effect | Report intervals, use equivalence tests, consider power |
| Circular analysis ("double dipping") | Using the same data to select hypotheses and to test them | Independent validation data, cross-validation, data splitting |

**Optional stopping demonstration**

```python
import numpy as np
from scipy import stats

rng = np.random.default_rng(seed=99)
n_sim = 2000
false_pos = 0

for _ in range(n_sim):
    a, b = list(rng.normal(0, 1, 10)), list(rng.normal(0, 1, 10))   # H0 is true
    for _ in range(10):                                              # peek after each batch
        if stats.ttest_ind(a, b).pvalue < 0.05:
            false_pos += 1
            break
        a += list(rng.normal(0, 1, 5))
        b += list(rng.normal(0, 1, 5))

print(f"False positive rate with repeated peeking: {false_pos / n_sim:.3f}")
```

**Output** (approximate)



```
False positive rate with repeated peeking: 0.19
```

**Conclusion:** Even though the null is true, testing repeatedly and stopping at the first significant result raises the false positive rate far above the nominal 5%. Group-sequential or Bayesian designs with proper error accounting are the valid alternatives.

#### The Replication Context

Widespread concerns about irreproducibility have been linked to low power, flexible analysis, selective reporting, and low prior probabilities of tested hypotheses. Some journals and communities have proposed stricter thresholds (for example, $p < 0.005$ for claims of new discoveries) while others have argued for abandoning fixed thresholds in favor of estimation and graded interpretation. These positions are actively debated, and no single threshold is universally accepted.

### Part 9: Alternative and Complementary Frameworks

| Approach | Core Idea | Strengths | Limitations |
| --- | --- | --- | --- |
| Estimation with confidence intervals | Report effect sizes and uncertainty | Conveys magnitude and precision | Still frequentist, interpretation is often misunderstood |
| Bayesian inference | Update prior beliefs with data to a posterior distribution | Direct probability statements about parameters, incorporates prior information | Requires prior specification, computation can be demanding |
| Bayes factor | Ratio of marginal likelihoods under two hypotheses | Quantifies relative support for $H_1$ versus $H_0$ | Sensitive to priors |
| Likelihood ratio and information criteria | Compare models by fit with complexity penalty (AIC, BIC) | Model comparison without null hypothesis testing | Not a test of a specific null, requires interpretation |
| Equivalence testing | Test whether effect lies within a margin | Supports claims of similarity | Requires justified margin |
| Resampling (bootstrap, permutation) | Empirical sampling distributions | Fewer distributional assumptions | Requires exchangeability or representative sample |
| Second-generation $p$ values and compatibility ("surprisal") reporting | Scale $p$ in bits, $s = -\log_2 p$ | Intuitive scale ($p = 0.05$ is about 4.3 bits, like four heads in a row) | Not yet standard |

**Bayes' theorem** for the relationship between $p$-type evidence and the probability of a hypothesis:

$$P(H_0 \mid D) = \frac{P(D \mid H_0)\,P(H_0)}{P(D)}$$

Note that $P(D \mid H_0)$, the quantity a $p$ value approximates (for the tail event), differs from $P(H_0 \mid D)$, the quantity people often assume it to be. Converting one to the other requires prior probabilities.

### Part 10: Reporting Hypothesis Tests

**Key Points**

- State the hypotheses, the test, whether it was one- or two-sided, $\alpha$, and the software and version.
- Report the test statistic, degrees of freedom, exact $p$ value (using $p < 0.001$ for very small values), effect size, and a confidence interval.
- State the sample size per group and the unit of replication.
- Describe assumption checks and what was done when they were doubtful.
- Declare whether each analysis was pre-specified or exploratory, and how multiple comparisons were handled.
- Interpret results in biological terms, and avoid language such as "proves," "confirms," or "no effect" based on a nonsignificant result alone.

**Example reporting statement**

> Mutant cells showed higher relative expression than wild-type cells (mean difference = 0.38 units, 95% CI 0.29 to 0.46; Welch's $t_{13.9} = 9.61$, $p < 0.001$, Cohen's $d = 4.8$; $n = 8$ independent cultures per genotype). The comparison was pre-specified as the primary outcome.

### Part 11: Worked Example, End-to-End Analysis

**Scenario:** Researchers compare seed germination time (days) among three soil treatments (control, compost, biochar) with 12 pots per treatment, using pot as the unit of replication.

```python
import numpy as np
import pandas as pd
from scipy import stats
from statsmodels.stats.multicomp import pairwise_tukeyhsd

rng = np.random.default_rng(seed=21)
df = pd.DataFrame({
    "days": np.concatenate([
        rng.normal(9.5, 1.5, 12),    # control
        rng.normal(8.0, 1.5, 12),    # compost
        rng.normal(8.8, 1.5, 12),    # biochar
    ]),
    "treatment": ["control"] * 12 + ["compost"] * 12 + ["biochar"] * 12,
})

groups = [g["days"].values for _, g in df.groupby("treatment")]

# 1. Assumption checks
print("Levene p =", round(stats.levene(*groups).pvalue, 3))

# 2. Omnibus test
f_stat, p_anova = stats.f_oneway(*groups)
ss_between = sum(len(g) * (g.mean() - df.days.mean())**2 for g in groups)
ss_total = ((df.days - df.days.mean())**2).sum()
eta2 = ss_between / ss_total
print(f"ANOVA: F(2, 33) = {f_stat:.2f}, p = {p_anova:.4f}, eta^2 = {eta2:.2f}")

# 3. Post hoc comparisons with family-wise error control
print(pairwise_tukeyhsd(df["days"], df["treatment"], alpha=0.05).summary())
```

**Interpretation workflow:**

1. **Check assumptions:** Levene's test and residual plots assess variance homogeneity and normality.
2. **Run the omnibus test:** A significant $F$ indicates that at least one treatment mean differs.
3. **Run post hoc tests:** Tukey's HSD identifies which pairs differ, controlling the family-wise error rate.
4. **Report effect sizes and intervals:** Give each mean difference with a confidence interval, and $\eta^2$ for the overall effect.
5. **Interpret biologically:** A difference of one day in germination may or may not matter depending on the ecological or agricultural context, which the $p$ value cannot determine.

Because the data are simulated, the numerical results vary with seed and library version, and are not reproduced here.

### Common Misconceptions

| Misconception | Clarification |
| --- | --- |
| "$p = 0.03$ means a 3% chance that $H_0$ is true." | The $p$ value is computed assuming $H_0$ is true. The probability that $H_0$ is true needs prior information and Bayesian reasoning. |
| "$p = 0.03$ means a 97% chance the result will replicate." | Replication depends on the true effect size and the power of the replication study. |
| "A nonsignificant result shows no difference." | It shows insufficient evidence against $H_0$ given the data, and may reflect low power. |
| "Smaller $p$ means a larger effect." | $p$ depends on effect size, variability, and sample size jointly. |
| "$\alpha = 0.05$ is a law of nature." | It is a convention attributed largely to Fisher's practical suggestions, and appropriate thresholds depend on the costs of errors and the field. |
| "Significant in group A but not in group B means A and B differ." | The difference between significant and nonsignificant is not itself statistically significant. Test the difference directly. |
| "A 95% CI contains the true value with 95% probability." | The 95% describes the long-run coverage of the procedure. For a fixed interval, the parameter is either inside or not. |
| "Non-parametric tests have no assumptions." | They require independence and, for interpretation, assumptions about distribution shape. |
| "Increasing $n$ until significance is fine." | Data-dependent stopping inflates the Type I error rate unless the design accounts for it. |
| "Post hoc power is useful for interpreting a nonsignificant result." | Observed power is a one-to-one function of the $p$ value and adds no new information. Confidence intervals are more informative. |

### Review Questions

1. State the formal definition of a $p$ value. *Answer:* The probability, computed assuming the null hypothesis and all model assumptions are true, of obtaining a test statistic at least as extreme as the observed one.
2. Why is $p = 0.04$ not "a 96% probability that the effect is real"? *Answer:* The $p$ value is a conditional probability of the data given $H_0$. Probabilities of hypotheses given data require Bayes' theorem and a prior.
3. How do Type I and Type II errors differ, and how does each respond to a lower $\alpha$? *Answer:* Type I is rejecting a true null, and Type II is failing to reject a false null. Lowering $\alpha$ reduces the Type I rate but, at fixed $n$ and effect size, raises the Type II rate.
4. A study tests 40 independent true-null hypotheses at $\alpha = 0.05$. What is the probability of at least one false positive? *Answer:* $1 - 0.95^{40} \approx 0.87$.
5. With $\pi = 0.05$ prior probability of true effects, $\alpha = 0.05$, and power $0.80$, what is the positive predictive value? *Answer:* $PPV = \dfrac{0.80 \times 0.05}{0.80 \times 0.05 + 0.05 \times 0.95} = \dfrac{0.04}{0.0875} \approx 0.46$.
6. Why is Welch's $t$ test recommended over the pooled-variance test as a default? *Answer:* It maintains approximate Type I error control when variances or group sizes differ, with little loss of power when they are equal.
7. When is the Benjamini–Hochberg procedure preferred to Bonferroni correction? *Answer:* In exploratory, high-dimensional settings (such as differential expression), where controlling the proportion of false discoveries is acceptable and more powerful than controlling the probability of any false positive.
8. A treated group shows a significant effect ($p = 0.03$) and the control group's change is not significant ($p = 0.20$). Why can't one conclude the treatments differ? *Answer:* The comparison between the groups must itself be tested (for example, via a group-by-treatment interaction), because the difference between significant and nonsignificant is not necessarily significant.
9. What problem occurs when each of 5 plants provides 10 leaf measurements and all 50 leaves are analyzed as independent in a treatment comparison applied at the plant level? *Answer:* Pseudoreplication. The true unit of replication is the plant, so the effective sample size is closer to 5 than 50, and $p$ values are too small.

**Related Topics**

- Confidence intervals, effect sizes, and estimation statistics
- Statistical power analysis and sample size planning
- Multiple comparisons, false discovery rate, and $q$ values in genomics
- Linear models, ANOVA, and mixed-effects models
- Non-parametric, permutation, and bootstrap methods
- Bayesian inference and Bayes factors in biology
- Experimental design: randomization, blocking, and pseudoreplication
- Pre-registration, registered reports, and reproducibility
- Equivalence and non-inferiority testing
- Survival analysis and log-rank tests
- Generalized linear models for count and binary data
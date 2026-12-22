## Nonparametric Tests


### Overview

**Nonparametric tests** (also called distribution-free or rank-based methods) are statistical procedures that make fewer assumptions about the form of the population distribution than classical parametric tests such as the $t$ test or ANOVA. Many of them replace raw values with their **ranks**, or build a null distribution directly from the data by permutation, so that the validity of the test does not depend on the data following a normal distribution.

The term is slightly misleading. These tests still carry assumptions (independence, random sampling or assignment, and often a particular structure of the alternative), but they do not assume a specific parametric family such as the normal distribution with unknown mean and variance.

In biology, nonparametric tests are widely used for skewed measurements (concentrations, counts, reaction times, expression values), ordinal scores (pain scales, disease severity grades, behavioral scores), small samples where normality cannot be checked, and data with outliers.

| Term | Definition | Biological Example |
| --- | --- | --- |
| Parametric test | Assumes data come from a specified distribution family with parameters to estimate | $t$ test on normally distributed body mass |
| Nonparametric test | Makes weaker distributional assumptions, often uses ranks or resampling | Mann–Whitney $U$ on skewed cytokine levels |
| Rank | The position of an observation in the ordered sample (1 = smallest) | Ranking 10 plants by height |
| Ties | Two or more observations with the same value | Repeated integer counts of offspring |
| Location shift | An alternative in which one distribution is the other displaced by a constant | Treatment raises all values by a similar amount |
| Stochastic dominance | One variable tends to take larger values than another | Treated animals tend to score higher |
| Asymptotic relative efficiency (ARE) | Ratio of sample sizes needed by two tests to achieve the same power in large samples | Wilcoxon test versus $t$ test |
| Exact test | A test whose $p$ value is computed from the exact null distribution, not an approximation | Fisher's exact test, small-sample Wilcoxon |

**Key Points**

- Nonparametric tests are most valuable when normality is implausible, sample sizes are small, data are ordinal, or outliers are influential.
- Rank-based tests are robust to outliers because extreme values are replaced by their rank, which limits their influence.
- Rank-based tests lose little power relative to parametric tests when data are normal and can be considerably more powerful when data are heavy-tailed or skewed.
- Being "assumption-light" does not remove the need for independent observations. Pseudoreplication invalidates nonparametric tests as it does parametric ones.
- Nonparametric tests typically test a different quantity (distributions or ranks) than parametric tests (means), which affects interpretation.

### Choosing Between Parametric and Nonparametric Tests

```mermaid
flowchart TD
    A["Define question and outcome type"] --> B{"Outcome type?"}
    B -->|"Nominal categories"| C["Chi-square, Fisher exact, McNemar"]
    B -->|"Ordinal or ranked"| D["Rank-based nonparametric tests"]
    B -->|"Continuous"| E{"Distribution reasonable for parametric test?"}
    E -->|"Yes, moderate n, no strong outliers"| F["Parametric test, e.g. Welch t or ANOVA"]
    E -->|"Skewed, heavy tails, outliers, or tiny n"| G{"Transformation appropriate?"}
    G -->|"Yes, and interpretable"| F
    G -->|"No"| D
    D --> H["Check independence, ties, and design"]
    F --> H
    C --> H
```

| Situation | Preferred Approach | Reason |
| --- | --- | --- |
| Ordinal data (Likert scale, disease grade) | Rank-based test | Means of ordinal categories are not well defined |
| Small $n$ with clear skew or outliers | Rank-based or permutation test | Normal approximation is unreliable |
| Large $n$, mild non-normality | Parametric test often adequate | Central limit theorem stabilizes the sampling distribution of the mean |
| Data become approximately normal after log transform | Parametric test on the transformed scale | Retains parametric efficiency and interpretable estimates |
| Interest in the mean specifically | Parametric or bootstrap test of the mean | Rank tests do not test equality of means in general |
| Complex designs (covariates, multiple factors) | Generalized linear or mixed models, or rank-based extensions | Simple rank tests do not accommodate covariates |

**Note on preliminary normality testing:** Choosing the test based on a formal normality test (such as Shapiro–Wilk) can distort overall error rates, and normality tests have low power in small samples and excessive sensitivity in large ones. Graphical diagnostics (Q–Q plots, histograms) combined with subject-matter knowledge are generally preferred.

### Part 1: Ranks, Ties, and Test Logic

#### Ranking Procedure

1. Pool all observations (for two-sample tests) or work with differences (for paired tests).
2. Order the values from smallest to largest.
3. Assign ranks $1, 2, \ldots, N$.
4. For ties, assign each tied value the **average** of the ranks they would otherwise occupy (mid-ranks).

**Example**

| Value | 3 | 5 | 5 | 8 | 9 | 9 | 9 |
| --- | --- | --- | --- | --- | --- | --- | --- |
| Positions | 1 | 2 | 3 | 4 | 5 | 6 | 7 |
| Assigned rank | 1 | 2.5 | 2.5 | 4 | 6 | 6 | 6 |

Many tests include a **tie correction** to the variance of the test statistic. Heavy ties (common with ordinal or discrete count data) reduce the accuracy of normal approximations and may favor exact or permutation $p$ values.

#### Why Ranks Work

Under the null hypothesis that group labels are unrelated to the outcome, every assignment of ranks to groups is equally likely. The distribution of a rank-sum statistic under this assumption depends only on the sample sizes (when there are no ties), not on the underlying distribution of the data, which is why such tests are called **distribution-free**.

### Part 2: Tests for One Sample or Paired Samples

#### Sign Test

The **sign test** is the simplest nonparametric test. It tests whether the median of a distribution equals a hypothesized value $m_0$ (one-sample) or whether the median of paired differences is zero (paired).

- Count the number of observations above $m_0$ (positive signs), $S^+$, discarding observations exactly equal to $m_0$.
- Under $H_0$, $S^+ \sim \text{Binomial}(n', 0.5)$, where $n'$ is the number of non-tied observations.

$$p_{\text{two-sided}} = 2\,P\left(X \leq \min(S^+, n' - S^+)\right), \qquad X \sim \text{Binomial}(n', 0.5)$$

| Strength | Limitation |
| --- | --- |
| Very few assumptions (only continuity and independence) | Uses only the direction of differences, discarding magnitude, so has low power |
| Works for ordinal data where only direction is meaningful | Wilcoxon signed-rank is more powerful when magnitudes are informative |

#### Wilcoxon Signed-Rank Test

The **Wilcoxon signed-rank test** uses both the sign and the magnitude (rank) of differences. It is the usual nonparametric alternative to the one-sample or paired $t$ test.

**Procedure:**

1. Compute differences $d_i = x_i - m_0$ (one-sample) or $d_i = x_i - y_i$ (paired). Discard zeros.
2. Rank the absolute differences $|d_i|$.
3. Compute $W^+$, the sum of ranks of positive differences, and $W^-$, the sum of ranks of negative differences.
4. The test statistic is commonly $W = \min(W^+, W^-)$ or $W^+$, depending on software.

Under $H_0$ with $n$ non-zero differences:

$$E[W^+] = \frac{n(n+1)}{4}, \qquad Var(W^+) = \frac{n(n+1)(2n+1)}{24}$$

so for larger $n$ the normal approximation is:

$$z = \frac{W^+ - n(n+1)/4}{\sqrt{n(n+1)(2n+1)/24}}$$

**Assumptions:** Differences are independent, come from a continuous distribution, and are **symmetric about the median** under $H_0$. The symmetry assumption is often overlooked. If differences are strongly asymmetric, the signed-rank test does not cleanly test the median.

**Example: Paired design in biology**

Enzyme activity is measured in the same 9 tissue samples before and after a treatment.

```python
import numpy as np
from scipy import stats

before = np.array([12.4, 9.8, 15.1, 11.2, 13.9, 10.5, 14.2, 12.0, 16.3])
after  = np.array([14.1, 10.9, 15.0, 13.8, 15.2, 12.7, 16.5, 12.9, 18.4])

diff = after - before
res = stats.wilcoxon(after, before, alternative="two-sided")

print("Differences:", np.round(diff, 1))
print(f"Wilcoxon signed-rank: W = {res.statistic:.1f}, p = {res.pvalue:.4f}")
print(f"Median difference = {np.median(diff):.2f}")
```

**Output** (approximate, details depend on library version and tie handling)



```
Differences: [ 1.7  1.1 -0.1  2.6  1.3  2.2  2.3  0.9  2.1]
Wilcoxon signed-rank: W = 1.0, p = 0.0078
Median difference = 1.70
```

**Conclusion:** Only one of nine differences is negative, and it is the second smallest in absolute value, so $W^- = 1$. The exact two-sided $p$ value is approximately $0.008$, giving evidence that activity increased after treatment. A complete report would also give the median of paired differences and a confidence interval (for example, the Hodges–Lehmann estimate).

#### Hodges–Lehmann Estimator

The **Hodges–Lehmann estimator** gives a point estimate of the typical shift associated with rank-based tests. For paired data, it is the median of all Walsh averages $(d_i + d_j)/2$ for $i \leq j$. For two samples, it is the median of all $n_1 n_2$ pairwise differences $x_i - y_j$. Confidence intervals can be built by inverting the corresponding rank test. Reporting this estimate keeps the focus on magnitude, not just on $p$.

### Part 3: Tests for Two Independent Samples

#### Mann–Whitney $U$ Test (Wilcoxon Rank-Sum)

The **Mann–Whitney $U$ test** and the **Wilcoxon rank-sum test** are equivalent formulations. They compare two independent groups.

**Procedure:**

1. Pool both samples ($N = n_1 + n_2$) and rank all values.
2. Let $R_1$ be the sum of ranks in sample 1.
3. Compute:

$$U_1 = R_1 - \frac{n_1(n_1+1)}{2}, \qquad U_2 = n_1 n_2 - U_1$$

$U_1$ counts the number of pairs $(x_i, y_j)$ in which the sample-1 value exceeds the sample-2 value (with ties counting one half).

Under $H_0$ (no ties):

$$E[U] = \frac{n_1 n_2}{2}, \qquad Var(U) = \frac{n_1 n_2 (N+1)}{12}$$

with the normal approximation $z = \dfrac{U - n_1 n_2/2}{\sqrt{n_1 n_2 (N+1)/12}}$. A continuity correction and a tie-corrected variance are usually applied.

**What it tests:** The null hypothesis is that the two samples are drawn from the same distribution. A common alternative is that one distribution is **stochastically larger**:

$$P(X > Y) \neq P(Y > X)$$

If the two distributions have the **same shape and spread** and differ only in location, the test is interpreted as a comparison of medians. If shapes or spreads differ, a significant result can arise from differences in variability or skewness and should not be interpreted purely as a median difference.

**Effect size:** The **probability of superiority** (also called the common-language effect size or the area under the ROC curve) is:

$$A = \frac{U_1}{n_1 n_2} = P(X > Y) + \tfrac{1}{2} P(X = Y)$$

with $A = 0.5$ indicating no difference. The **rank-biserial correlation** is $r_{rb} = 2A - 1 = \dfrac{2U_1}{n_1 n_2} - 1$, ranging from $-1$ to $+1$.

**Example**

```python
import numpy as np
from scipy import stats

# Parasite load (counts per host), strongly right-skewed
control = np.array([3, 5, 2, 8, 4, 6, 3, 25, 5, 4])
treated = np.array([1, 2, 1, 3, 2, 4, 1, 2, 3, 2])

res = stats.mannwhitneyu(control, treated, alternative="two-sided", method="auto")
n1, n2 = len(control), len(treated)
A = res.statistic / (n1 * n2)           # probability of superiority for 'control'
r_rb = 2 * A - 1

print(f"Median control = {np.median(control)}, median treated = {np.median(treated)}")
print(f"U = {res.statistic:.1f}, p = {res.pvalue:.4f}")
print(f"Probability of superiority = {A:.2f}, rank-biserial r = {r_rb:.2f}")
```

**Output** (approximate, ties cause a normal approximation to be used in some library versions)



```
Median control = 4.5, median treated = 2.0
U = 85.5, p = 0.0087
Probability of superiority = 0.86, rank-biserial r = 0.71
```

**Conclusion:** A randomly chosen control host has a higher parasite load than a randomly chosen treated host about 86% of the time. The outlier of 25 in the control group would heavily influence a $t$ test on means, but contributes only a single high rank here.

| Assumption | Comment |
| --- | --- |
| Independent observations within and between groups | Violated by repeated measures or clustered sampling |
| Ordinal or continuous outcome | Ties reduce accuracy of the approximation |
| Similar distribution shapes (for a median interpretation) | Otherwise interpret as stochastic dominance |

#### Permutation and Exact Two-Sample Tests

When sample sizes are small, the exact null distribution of the rank-sum statistic can be enumerated. With $n_1 = 6$ and $n_2 = 6$ there are $\binom{12}{6} = 924$ equally likely arrangements. Modern software computes exact $p$ values automatically for small samples without ties.

#### Kolmogorov–Smirnov and Related Distribution Tests

The **two-sample Kolmogorov–Smirnov (KS) test** compares entire empirical distribution functions. Its statistic is the largest vertical distance between them:

$$D = \sup_x \left| F_{n_1}(x) - G_{n_2}(x) \right|$$

It is sensitive to differences in location, spread, and shape, but typically has lower power than the rank-sum test for pure location shifts. The **one-sample KS test** compares a sample with a fully specified reference distribution. When parameters are estimated from the same data, the standard KS $p$ values are invalid and corrected versions (such as the Lilliefors test) are required. Other options include the Anderson–Darling and Cramér–von Mises tests, which give more weight to the tails or the whole distribution.

#### Tests for Differences in Spread

| Test | Purpose | Notes |
| --- | --- | --- |
| Levene's test (median-centered, Brown–Forsythe) | Equality of variances across groups | Robust to non-normality |
| Fligner–Killeen test | Equality of scale, rank-based | Robust, good for non-normal data |
| Ansari–Bradley and Mood tests | Two-sample scale comparisons | Assume equal location |

### Part 4: Tests for Three or More Groups

#### Kruskal–Wallis Test

The **Kruskal–Wallis test** is the rank-based analogue of one-way ANOVA. It tests whether $k$ independent samples come from the same distribution.

Rank all $N$ observations together. With $R_i$ the sum of ranks in group $i$ and $n_i$ its sample size:

$$H = \frac{12}{N(N+1)} \sum_{i=1}^{k} \frac{R_i^2}{n_i} - 3(N+1)$$

Under $H_0$, $H$ approximately follows a chi-square distribution with $k-1$ degrees of freedom when group sizes are not very small (a common guideline is at least about 5 per group). A tie correction divides $H$ by $1 - \dfrac{\sum (t_j^3 - t_j)}{N^3 - N}$, where $t_j$ is the number of observations in the $j$-th tied set.

**Effect size:** Epsilon-squared ($\varepsilon^2 = \dfrac{H}{(N^2-1)/(N+1)}$) or eta-squared based on $H$ ($\eta_H^2 = \dfrac{H - k + 1}{N - k}$) express the proportion of rank variability associated with group membership. Definitions vary among sources, so state the formula used.

A significant result indicates that at least one group differs stochastically from the others, but does not say which.

#### Post Hoc Comparisons After Kruskal–Wallis

| Procedure | Description |
| --- | --- |
| Dunn's test | Pairwise comparisons using the rank sums from the overall ranking, with a multiplicity adjustment (Bonferroni, Holm, or Benjamini–Hochberg) |
| Pairwise Mann–Whitney tests | Separate rankings per pair, adjusted for multiple comparisons |
| Conover–Iman test | More powerful pairwise approach based on the $t$ distribution of ranks, used after a significant omnibus test |
| Dwass–Steel–Critchlow–Fligner | Pairwise all-comparison method controlling the family-wise error rate |

**Example**

```python
import numpy as np
import pandas as pd
from scipy import stats

rng = np.random.default_rng(seed=3)

# Bacterial growth (log-scale unavailable), three media, right-skewed
medium_a = rng.lognormal(mean=2.0, sigma=0.5, size=10)
medium_b = rng.lognormal(mean=2.4, sigma=0.5, size=10)
medium_c = rng.lognormal(mean=3.0, sigma=0.5, size=10)

H, p = stats.kruskal(medium_a, medium_b, medium_c)
N, k = 30, 3
eps2 = H / ((N**2 - 1) / (N + 1))

print(f"Kruskal-Wallis H({k-1}) = {H:.2f}, p = {p:.4g}, epsilon^2 = {eps2:.2f}")

# Dunn's test via scikit-posthocs (if installed):
#   import scikit_posthocs as sp
#   data = [medium_a, medium_b, medium_c]
#   print(sp.posthoc_dunn(data, p_adjust="holm"))
```

**Output** (illustrative, simulated data vary with seed and library version)



```
Kruskal-Wallis H(2) = 14.52, p = 0.0007, epsilon^2 = 0.50
```

**Conclusion:** The omnibus test indicates that growth differs among media. A post hoc procedure with multiplicity adjustment, such as Dunn's test with Holm correction, is then needed to identify which pairs differ.

#### Jonckheere–Terpstra Test

When groups have a natural **order** (dose levels, developmental stages), the **Jonckheere–Terpstra test** tests for an ordered alternative, such as $\theta_1 \leq \theta_2 \leq \cdots \leq \theta_k$ with at least one strict inequality. It is more powerful than Kruskal–Wallis when a monotone trend is expected, because Kruskal–Wallis ignores the ordering. The statistic sums Mann–Whitney counts over all ordered pairs of groups.

### Part 5: Tests for Repeated Measures and Blocked Designs

#### Friedman Test

The **Friedman test** is the nonparametric analogue of one-way repeated-measures ANOVA or a randomized complete block design. It handles $b$ blocks (subjects or matched sets) each measured under $k$ conditions.

1. Rank the $k$ observations **within each block**.
2. Sum the ranks $R_j$ for each condition $j$ across blocks.

$$\chi_F^2 = \frac{12}{b\,k\,(k+1)} \sum_{j=1}^{k} R_j^2 - 3b(k+1)$$

Under $H_0$, $\chi_F^2$ is approximately chi-square with $k-1$ degrees of freedom, when $b$ and $k$ are not too small. **Kendall's $W$** (coefficient of concordance), $W = \dfrac{\chi_F^2}{b(k-1)}$, gives an effect size from 0 to 1.

**Post hoc:** Nemenyi test, Conover's test, or pairwise Wilcoxon signed-rank tests with multiplicity adjustment.

**Example**

```python
import numpy as np
from scipy import stats

# Heart rate of 8 animals under three conditions (rest, mild stress, strong stress)
rest   = np.array([62, 58, 65, 60, 63, 59, 61, 64])
mild   = np.array([68, 63, 70, 64, 69, 62, 66, 70])
strong = np.array([78, 70, 83, 72, 80, 69, 75, 82])

chi2, p = stats.friedmanchisquare(rest, mild, strong)
b, k = len(rest), 3
W = chi2 / (b * (k - 1))

print(f"Friedman chi2(2) = {chi2:.2f}, p = {p:.4f}, Kendall's W = {W:.2f}")
```

**Output** (approximate)



```
Friedman chi2(2) = 16.00, p = 0.0003, Kendall's W = 1.00
```

**Conclusion:** In every animal the rank order was rest < mild < strong, giving perfect concordance ($W = 1$). Because the same animals are measured repeatedly, using an independent-groups test would ignore the pairing and misstate precision.

#### Quade Test

The **Quade test** also analyzes blocked designs but weights blocks by the range of observed values, giving more influence to blocks showing larger differences. It can be more powerful than Friedman when the number of conditions is small.

#### Cochran's Q and McNemar's Test

For **binary outcomes** in repeated or matched designs:

- **McNemar's test** analyzes paired binary data (two conditions). With discordant counts $b$ and $c$:

$$\chi^2_{McN} = \frac{(b - c)^2}{b + c}, \qquad \nu = 1$$

An exact binomial version is preferred when $b + c$ is small, and a continuity-corrected form, $\dfrac{(|b-c|-1)^2}{b+c}$, is common.

- **Cochran's Q test** generalizes McNemar to three or more related binary measurements.

**Example:** Presence or absence of a gut microbe in 50 patients before and after antibiotics. If 3 patients changed from absent to present and 15 from present to absent, then $\chi^2 = \dfrac{(15-3)^2}{18} = 8.0$, $p \approx 0.005$, indicating a change in the proportion of carriers.

### Part 6: Tests of Association and Correlation

#### Spearman's Rank Correlation

**Spearman's $\rho_s$** is Pearson's correlation computed on ranks. It measures **monotonic** association, whether or not it is linear.

$$\rho_s = 1 - \frac{6\sum d_i^2}{n(n^2-1)} \quad \text{(no ties)}$$

where $d_i$ is the difference between the ranks of the two variables for observation $i$. With ties, compute Pearson's correlation on the mid-ranks. The test statistic $t = \rho_s\sqrt{\dfrac{n-2}{1-\rho_s^2}}$ is approximately $t$-distributed with $n-2$ degrees of freedom for moderate $n$, and exact tables or permutation $p$ values are preferred for small $n$.

#### Kendall's $\tau$

**Kendall's $\tau$** is based on concordant and discordant pairs. For $n$ observations with $C$ concordant and $D$ discordant pairs (no ties):

$$\tau = \frac{C - D}{\binom{n}{2}}$$

Tie-adjusted versions ($\tau_b$, $\tau_c$) exist. $\tau$ has a direct probabilistic interpretation, $\tau = P(\text{concordant}) - P(\text{discordant})$, and tends to have better small-sample properties and a more reliable $p$ value than Spearman's with many ties. Its numerical values are usually smaller in magnitude than Spearman's for the same data.

| Measure | Captures | Sensitive to outliers? | Notes |
| --- | --- | --- | --- |
| Pearson $r$ | Linear association | Yes | Assumes bivariate normality for exact inference |
| Spearman $\rho_s$ | Monotonic association | Less | Equivalent to Pearson on ranks |
| Kendall $\tau$ | Concordance of pairs | Less | Preferred with many ties or small $n$ |

**Example**

```python
import numpy as np
from scipy import stats

# Dose (mg) and response (arbitrary units), saturating relationship with an outlier
dose     = np.array([1, 2, 3, 4, 5, 6, 7, 8, 9, 10])
response = np.array([2.0, 3.8, 5.1, 6.0, 6.5, 6.9, 7.1, 7.2, 7.3, 30.0])

pr, pp = stats.pearsonr(dose, response)
sr, sp = stats.spearmanr(dose, response)
kt, kp = stats.kendalltau(dose, response)

print(f"Pearson  r   = {pr:.3f}, p = {pp:.4f}")
print(f"Spearman rho = {sr:.3f}, p = {sp:.2e}")
print(f"Kendall  tau = {kt:.3f}, p = {kp:.2e}")
```

**Output** (approximate)



```
Pearson  r   = 0.756, p = 0.0113
Spearman rho = 1.000, p = 0.00e+00
Kendall  tau = 1.000, p = 1.14e-06
```

**Conclusion:** The relationship is perfectly monotonic, so both rank correlations equal 1, while the outlier pulls Pearson's $r$ well below 1 and misrepresents the near-saturating pattern. Rank correlations describe monotonic order, not the strength of linear fit. Software may print a $p$ value of exactly zero for extreme cases, and it should be reported as $p < 0.001$.

#### Chi-Square and Exact Tests for Categorical Association

Although often classed separately, tests on contingency tables are distribution-free in the sense of requiring no assumption about a continuous distribution.

| Test | Use |
| --- | --- |
| Chi-square test of independence | Association of two categorical variables, expected counts at least about 5 |
| Fisher's exact test | $2 \times 2$ (or small $r \times c$) tables with small counts |
| Cochran–Armitage trend test | Binary outcome across ordered exposure categories |
| Cochran–Mantel–Haenszel test | Association across strata, controlling for a confounding variable |
| Goodness-of-fit chi-square, exact multinomial | Observed versus expected category counts |

### Part 7: Resampling-Based Nonparametric Methods

#### Permutation Tests

A **permutation test** builds the null distribution by repeatedly shuffling labels under the null hypothesis of exchangeability and recomputing the statistic. It can use any statistic (difference in means, median, rank sum, correlation).

**Algorithm:**

1. Compute the observed statistic $T_{obs}$.
2. For $B$ iterations, randomly permute the group labels and compute $T_b$.
3. Estimate the $p$ value:

$$\hat{p} = \frac{1 + \#\{b : |T_b| \geq |T_{obs}|\}}{B + 1}$$

The "+1" terms ensure $\hat{p}$ is never exactly zero, since the observed arrangement is itself one of the possible permutations.

**Requirement:** Exchangeability under $H_0$. In a randomized experiment this holds by design. In observational data or designs with covariates, restricted permutation (within blocks or strata) is necessary.

```python
import numpy as np

rng = np.random.default_rng(seed=17)

a = np.array([4.1, 5.0, 3.8, 6.2, 4.7, 5.5, 4.0])
b = np.array([6.3, 7.1, 5.9, 8.0, 6.8, 7.4, 6.1])

obs = np.median(b) - np.median(a)
pooled = np.concatenate([a, b])
n_a = len(a)

B = 20_000
count = 0
for _ in range(B):
    perm = rng.permutation(pooled)
    stat = np.median(perm[n_a:]) - np.median(perm[:n_a])
    if abs(stat) >= abs(obs):
        count += 1

p_hat = (count + 1) / (B + 1)
print(f"Observed median difference = {obs:.2f}, permutation p = {p_hat:.4f}")
```

**Output** (approximate)



```
Observed median difference = 2.20, permutation p = 0.0012
```

**Conclusion:** With $\binom{14}{7} = 3432$ possible arrangements and complete separation of the two groups, the smallest attainable two-sided exact $p$ is $2/3432 \approx 0.0006$. The Monte Carlo estimate is consistent with this bound, and the choice of the median as the statistic shows how permutation tests can target a quantity of direct biological interest.

#### Bootstrap

The **bootstrap** estimates the sampling distribution of a statistic by resampling the observed data **with replacement**. It is mainly used for confidence intervals and standard errors, and can support tests when combined with null-imposing resampling.

| Interval Type | Idea | Notes |
| --- | --- | --- |
| Percentile | Take the 2.5th and 97.5th percentiles of bootstrap statistics | Simple, can be inaccurate for skewed or biased statistics |
| Basic (pivotal) | Reflect percentiles around the observed estimate | Corrects some bias |
| BCa (bias-corrected and accelerated) | Adjusts for bias and skewness | Generally recommended among simple methods |
| Studentized (bootstrap-$t$) | Resample a standardized statistic | Often best coverage, more computation |

```python
import numpy as np
from scipy import stats

rng = np.random.default_rng(seed=8)
x = np.array([2.1, 3.4, 2.8, 15.0, 3.1, 2.5, 4.0, 3.3, 2.9, 3.8])   # one extreme value

res = stats.bootstrap((x,), np.median, confidence_level=0.95,
                      n_resamples=10_000, method="BCa", random_state=rng)
print(f"Sample median = {np.median(x):.2f}")
print(f"95% BCa CI for median = ({res.confidence_interval.low:.2f}, "
      f"{res.confidence_interval.high:.2f})")
```

**Output** (approximate)



```
Sample median = 3.20
95% BCa CI for median = (2.50, 3.80)
```

**Conclusion:** The median and its interval are barely affected by the extreme value of 15, whereas the sample mean would be pulled upward and its standard error inflated. Bootstrap intervals can perform poorly with very small samples or for statistics such as the sample maximum, so results should be checked for stability.

### Part 8: Power, Efficiency, and Sample Size

#### Relative Efficiency

The **asymptotic relative efficiency (ARE)** of the Wilcoxon rank-sum test relative to the two-sample $t$ test depends on the underlying distribution.

| Underlying Distribution | ARE of Wilcoxon relative to $t$ test |
| --- | --- |
| Normal | $3/\pi \approx 0.955$ |
| Uniform | $1.00$ |
| Logistic | $\pi^2/9 \approx 1.10$ |
| Laplace (double exponential) | $1.50$ |
| Heavy-tailed or contaminated normal | Can exceed $1$ substantially |

The Wilcoxon test never has an ARE below about $0.864$ relative to the $t$ test under location-shift alternatives (a classical result for continuous symmetric families), but can have arbitrarily large efficiency gains for heavy-tailed distributions. The practical implication is that rank tests give up little power under normality and may gain a great deal when data depart from normality.

#### Sample Size Planning

An approximate sample size for the Mann–Whitney test is often obtained by computing the sample size for a $t$ test and dividing by the ARE (inflating by roughly 5% under normality):

$$n_{\text{Wilcoxon}} \approx \frac{n_{t\text{-test}}}{ARE}$$

When data are expected to be strongly non-normal, simulation-based power analysis with a distribution matching pilot data is more reliable.

```python
import numpy as np
from scipy import stats

rng = np.random.default_rng(seed=2024)

def power_mwu(n, shift, n_sim=4000, alpha=0.05):
    hits_mw = hits_t = 0
    for _ in range(n_sim):
        x = rng.lognormal(0.0, 1.0, n)
        y = rng.lognormal(0.0, 1.0, n) * np.exp(shift)    # multiplicative shift
        hits_mw += stats.mannwhitneyu(x, y, alternative="two-sided").pvalue < alpha
        hits_t  += stats.ttest_ind(x, y, equal_var=False).pvalue < alpha
    return hits_mw / n_sim, hits_t / n_sim

pw_mw, pw_t = power_mwu(n=20, shift=0.8)
print(f"n = 20/group, skewed data: power Mann-Whitney = {pw_mw:.2f}, Welch t = {pw_t:.2f}")
```

**Output** (approximate, simulation results vary with seed)



```
n = 20/group, skewed data: power Mann-Whitney = 0.64, Welch t = 0.43
```

**Conclusion:** For a right-skewed (lognormal) outcome with a multiplicative shift, the rank-based test detected the effect noticeably more often than the Welch $t$ test on the raw scale in this simulation. Results depend on the distribution, effect size, and sample size.

### Part 9: Assumptions and Limitations

| Issue | Description | Recommendation |
| --- | --- | --- |
| Independence | Clustered or repeated data invalidate simple rank tests | Use Friedman, Wilcoxon signed-rank for pairs, or mixed models, and identify the unit of replication |
| Interpretation as a "test of medians" | Valid only if distribution shapes match | Describe as stochastic dominance or report the probability of superiority |
| Unequal variances or shapes | Mann–Whitney can reject because of scale or shape differences | Use Brunner–Munzel test for a robust comparison of $P(X > Y)$ |
| Heavy ties | Reduce accuracy of normal approximation, lower resolution | Use exact or permutation methods, ties-corrected statistics |
| Small samples | Minimum attainable $p$ value is limited by number of arrangements | Check the discrete $p$ value granularity, report exact values |
| Covariates and complex designs | Basic rank tests cannot adjust for covariates | Use rank-based regression, aligned rank transform ANOVA, GLMs, or mixed models |
| Loss of information | Ranks discard magnitudes | Prefer parametric or resampling methods when assumptions are met and effect sizes in original units are essential |
| Multiple testing | Many pairwise rank tests inflate false positives | Apply Holm, Bonferroni, or FDR corrections |
| Interaction testing | No simple rank test for interactions in factorial designs | Aligned rank transform, permutation ANOVA, or generalized linear models |

**Brunner–Munzel test:** A rank-based test of $H_0: P(X > Y) + \tfrac{1}{2}P(X=Y) = \tfrac{1}{2}$ that does not assume equal shapes or variances. It plays a role analogous to Welch's $t$ test and is often recommended in place of Mann–Whitney when spread differs between groups.

**Alternatives for factorial designs:** The **aligned rank transform (ART)** aligns data by removing effects other than the one of interest before ranking, allowing ANOVA-like analysis of main effects and interactions. Its validity has been examined in simulation work, and its performance should be checked for the design at hand.

### Part 10: Summary of Common Nonparametric Tests

| Design | Parametric Test | Nonparametric Counterpart | Statistic |
| --- | --- | --- | --- |
| One sample | One-sample $t$ | Wilcoxon signed-rank, sign test | $W$, number of signs |
| Two paired samples | Paired $t$ | Wilcoxon signed-rank, sign test | $W$ |
| Two independent samples | Welch $t$ | Mann–Whitney $U$, Brunner–Munzel | $U$ |
| Two independent samples, distribution | None direct | Kolmogorov–Smirnov | $D$ |
| $k$ independent samples | One-way ANOVA | Kruskal–Wallis | $H$ |
| $k$ ordered independent samples | Trend test | Jonckheere–Terpstra | $JT$ |
| $k$ related samples | Repeated-measures ANOVA | Friedman, Quade | $\chi_F^2$ |
| Paired binary | None | McNemar | $\chi^2$ |
| $k$ related binary | None | Cochran's $Q$ | $Q$ |
| Association of continuous or ordinal variables | Pearson $r$ | Spearman $\rho_s$, Kendall $\tau$ | $\rho_s$, $\tau$ |
| Categorical association | None | Chi-square, Fisher exact | $\chi^2$, exact $p$ |
| Equality of variances | $F$ test | Levene (median), Fligner–Killeen | $W$, $\chi^2$ |

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 300" width="640" height="300" role="img" aria-label="Rank transformation of skewed data">
<rect width="640" height="300" fill="#ffffff" />
<text x="320" y="26" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#1a1a1a">Rank Transformation Limits Outlier Influence (svg_diagram)</text>
<text x="170" y="56" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#1a1a1a">Raw values</text>
<line x1="40" y1="200" x2="300" y2="200" stroke="#37474f" stroke-width="2" />
<g fill="#1565c0" fill-opacity="0.8">
<circle cx="55" cy="200" r="6" /><circle cx="72" cy="200" r="6" /><circle cx="88" cy="200" r="6" /><circle cx="102" cy="200" r="6" /><circle cx="120" cy="200" r="6" /><circle cx="135" cy="200" r="6" />
</g>
<circle cx="285" cy="200" r="6" fill="#c62828" />
<text x="285" y="228" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#c62828">outlier</text>
<text x="170" y="250" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#546e7a">Outlier lies far from the bulk</text>
<line x1="320" y1="100" x2="360" y2="100" stroke="#37474f" stroke-width="2" />
<polygon points="360,92 376,100 360,108" fill="#37474f" />
<text x="345" y="88" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#37474f">rank</text>
<text x="480" y="56" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#1a1a1a">Ranks</text>
<line x1="390" y1="200" x2="590" y2="200" stroke="#37474f" stroke-width="2" />
<g fill="#1565c0" fill-opacity="0.8">
<circle cx="405" cy="200" r="6" /><circle cx="437" cy="200" r="6" /><circle cx="469" cy="200" r="6" /><circle cx="501" cy="200" r="6" /><circle cx="533" cy="200" r="6" /><circle cx="565" cy="200" r="6" />
</g>
<circle cx="585" cy="200" r="6" fill="#c62828" />
<text x="480" y="250" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#546e7a">Equally spaced ranks, outlier is simply the largest rank</text>
</svg>

### Part 11: Worked Example, Complete Analysis Workflow

**Scenario:** A researcher compares serum cytokine concentrations (pg/mL) among three disease-severity groups (mild, moderate, severe), with 10 independent patients per group. The data are right-skewed, and severity is ordered.

```python
import numpy as np
import pandas as pd
from scipy import stats

rng = np.random.default_rng(seed=11)
df = pd.DataFrame({
    "cytokine": np.concatenate([
        rng.lognormal(3.0, 0.6, 10),   # mild
        rng.lognormal(3.4, 0.6, 10),   # moderate
        rng.lognormal(3.9, 0.6, 10),   # severe
    ]),
    "group": ["mild"] * 10 + ["moderate"] * 10 + ["severe"] * 10,
})
groups = [df.loc[df.group == g, "cytokine"].values for g in ("mild", "moderate", "severe")]

# 1. Descriptive statistics appropriate for skewed data
summary = df.groupby("group")["cytokine"].describe()[["count", "25%", "50%", "75%"]]
print(summary.round(1))

# 2. Omnibus rank test (no ordering assumption)
H, p = stats.kruskal(*groups)
print(f"\nKruskal-Wallis H(2) = {H:.2f}, p = {p:.4f}")

# 3. Pairwise Mann-Whitney tests with Holm adjustment
from statsmodels.stats.multitest import multipletests
pairs = [("mild", "moderate"), ("mild", "severe"), ("moderate", "severe")]
raw_p = []
for a, b in pairs:
    x = df.loc[df.group == a, "cytokine"]
    y = df.loc[df.group == b, "cytokine"]
    raw_p.append(stats.mannwhitneyu(x, y, alternative="two-sided").pvalue)

_, adj_p, _, _ = multipletests(raw_p, method="holm")
for (a, b), rp, ap in zip(pairs, raw_p, adj_p):
    print(f"{a} vs {b}: raw p = {rp:.4f}, Holm-adjusted p = {ap:.4f}")

# 4. Monotonic trend with rank correlation (ordered groups coded 1, 2, 3)
code = df["group"].map({"mild": 1, "moderate": 2, "severe": 3})
rho, p_rho = stats.spearmanr(code, df["cytokine"])
print(f"\nSpearman rho (severity vs cytokine) = {rho:.2f}, p = {p_rho:.4f}")
```

**Interpretation workflow:**

1. **Describe with robust summaries:** Report medians and interquartile ranges per group rather than means and standard deviations when data are skewed.
2. **Run the omnibus test:** A significant Kruskal–Wallis result indicates that the groups are not drawn from the same distribution.
3. **Apply a multiplicity-controlled post hoc procedure:** Holm-adjusted pairwise Mann–Whitney tests (or Dunn's test) identify which pairs differ.
4. **Use an ordered-alternative test when appropriate:** The Jonckheere–Terpstra test or a rank correlation with the ordered group code tests the specific hypothesis of a monotone trend, usually with greater power than the omnibus test.
5. **Report effect sizes with uncertainty:** Give probability of superiority or rank-biserial correlation for pairs and a bootstrap or Hodges–Lehmann interval for the typical shift.
6. **Interpret biologically:** A statistically detectable difference in cytokine rank order must be judged against clinically or physiologically meaningful differences.

Because the data are simulated, numerical output varies with the seed and library version and is not reproduced here.

### Part 12: Reporting Nonparametric Tests

**Key Points**

- State the specific test used, whether it was exact or asymptotic, one- or two-sided, and how ties and multiplicity were handled.
- Report descriptive statistics suited to the data: medians with quartiles (or ranges), not means with standard deviations, for skewed or ordinal data.
- Give the test statistic, sample sizes per group, and the exact $p$ value (or $p < 0.001$).
- Report an effect size (probability of superiority, rank-biserial correlation, Kendall's $W$, $\varepsilon^2$) and, where possible, an interval estimate such as the Hodges–Lehmann shift with a confidence interval.
- Describe what the test addresses (stochastic dominance or location shift under equal shape) and avoid overstating it as a test of means.
- Declare the unit of replication and how non-independence was handled.
- Note whether tests were pre-specified or exploratory.

**Example reporting statement**

> Parasite load was lower in treated hosts (median 2.0, IQR 1.3 to 3.0, $n = 10$) than in control hosts (median 4.5, IQR 3.3 to 5.8, $n = 10$; Mann–Whitney $U = 85.5$, $p = 0.009$). The probability that a randomly chosen control host had a higher load than a randomly chosen treated host was 0.86 (rank-biserial $r = 0.71$).

### Common Misconceptions

| Misconception | Clarification |
| --- | --- |
| "Nonparametric tests make no assumptions." | They still require independence, and often symmetry, similar shapes, or exchangeability, depending on the test and the interpretation. |
| "Mann–Whitney always tests whether medians differ." | It tests stochastic dominance. A median interpretation requires distributions of the same shape. |
| "Nonparametric tests are much less powerful." | Under normality the loss is small (ARE about 0.955 for Wilcoxon), and for skewed or heavy-tailed data rank tests can be more powerful. |
| "A nonsignificant normality test means data are normal." | Normality tests have low power in small samples, so failure to reject does not confirm normality. |
| "Use a nonparametric test whenever $p$ from the $t$ test is not significant." | Switching tests after seeing results inflates the false positive rate. Choose the analysis plan in advance. |
| "Rank tests can be applied to repeated measures on the same animal as independent groups." | Repeated or clustered data require paired, blocked, or mixed-model methods. |
| "Spearman's $\rho_s$ measures linear association." | It measures monotonic association, and equals 1 for any perfectly increasing relationship. |
| "A significant Kruskal–Wallis test shows which groups differ." | It only shows that at least one differs, and requires a post hoc procedure with multiplicity control. |
| "Ties do not matter." | Ties alter the null variance, can invalidate exact tables, and should be handled with corrected or exact methods. |
| "Nonparametric means no effect size is needed." | Effect sizes such as probability of superiority, Hodges–Lehmann shift, and rank correlations remain essential. |

### Review Questions

1. Why are rank-based tests described as robust to outliers? *Answer:* Replacing values with ranks limits the influence of any single extreme observation to at most one rank step, regardless of how far the value lies from the others.
2. State the hypotheses and interpretation conditions of the Mann–Whitney $U$ test. *Answer:* $H_0$ is that both samples come from the same distribution, with the alternative that one is stochastically larger. It is interpreted as a median comparison only when the distributions have the same shape and spread.
3. How does the Wilcoxon signed-rank test differ from the sign test? *Answer:* The signed-rank test uses both the sign and the rank of the magnitude of differences, and assumes symmetry of the differences, so it is usually more powerful. The sign test uses only direction and requires almost no assumptions.
4. For $n_1 = n_2 = 5$ with no ties, what is the smallest two-sided exact $p$ value of the rank-sum test? *Answer:* There are $\binom{10}{5} = 252$ arrangements, and complete separation occurs in 2 of them (in either direction), so $p = 2/252 \approx 0.008$.
5. Which test is appropriate for the same 12 subjects measured under four conditions with a skewed continuous outcome? *Answer:* The Friedman test (or a Quade test), with post hoc pairwise comparisons such as Nemenyi, Conover, or Wilcoxon signed-rank tests adjusted for multiplicity.
6. Why can Spearman's $\rho_s$ equal $1$ when Pearson's $r$ is much lower than $1$? *Answer:* Spearman's correlation depends only on rank order, so any perfectly monotonic relationship gives $\rho_s = 1$, whereas Pearson's $r$ is reduced by nonlinearity and outliers.
7. When is Brunner–Munzel preferred to Mann–Whitney? *Answer:* When group variances or distribution shapes may differ, because it tests $P(X>Y)+\tfrac12P(X=Y)=\tfrac12$ without assuming equal shapes, similar to how Welch's test relaxes equal variances.
8. A researcher treats 8 leaves from each of 3 plants per treatment as 24 independent observations in a Mann–Whitney test. What is wrong? *Answer:* This is pseudoreplication. The plant is the unit of replication, so leaves are not independent and the nominal sample size greatly overstates the information, leading to $p$ values that are too small.
9. What does the permutation test require in order to be valid, and why does it not need a normality assumption? *Answer:* It requires exchangeability of observations under $H_0$. It builds the null distribution from the data by relabeling, so no parametric form is needed.
10. A Kruskal–Wallis test gives $H = 9.2$ with 3 groups. How many degrees of freedom does the chi-square approximation use, and what is the next step? *Answer:* $k - 1 = 2$ degrees of freedom. A significant omnibus result is followed by a post hoc procedure (such as Dunn's test with Holm adjustment) to identify which groups differ.

**Related Topics**

- Hypothesis testing and $p$ values
- Parametric tests: $t$ tests, ANOVA, and their assumptions
- Data transformations and normality assessment
- Permutation and bootstrap methods in depth
- Multiple comparisons and false discovery rate control
- Effect sizes and confidence intervals for rank-based tests
- Aligned rank transform and rank-based regression
- Generalized linear models and mixed-effects models for non-normal data
- Survival analysis and the log-rank test
- Ordinal regression and proportional odds models
- Power analysis and simulation-based sample size planning
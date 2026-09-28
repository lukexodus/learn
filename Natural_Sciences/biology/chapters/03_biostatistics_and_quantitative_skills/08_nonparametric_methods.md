## Nonparametric Methods


### Overview

Nonparametric methods are a class of statistical techniques that do not assume the data follow a specific underlying probability distribution (such as the normal distribution), and often make weaker assumptions about the measurement scale of the data compared to parametric methods (such as t-tests, ANOVA, and Pearson correlation). These methods are essential tools in biology for analyzing data that violate parametric assumptions — small sample sizes, skewed distributions, ordinal data, or data with significant outliers.

### Parametric vs. Nonparametric Methods

| Aspect | Parametric Methods | Nonparametric Methods |
| --- | --- | --- |
| Distributional assumption | Assume a specific distribution (commonly normal) | Make no or minimal assumptions about the underlying distribution |
| Data type | Typically require continuous, interval/ratio-scale data | Can accommodate ordinal data, ranks, or continuous data that violates normality |
| Statistical power | Generally higher power when parametric assumptions are met | Generally somewhat lower power than the parametric equivalent when parametric assumptions *are* actually met |
| Robustness to outliers | More sensitive to outliers and skewed distributions | Generally more robust to outliers and skewed distributions |
| What is typically compared | Means | Medians, ranks, or overall distributions |

**Key Points**

- Nonparametric methods are often described as "distribution-free," though this is a matter of degree — most still carry some minimal assumptions (e.g., independence of observations, similarly shaped distributions being compared).
- The trade-off in choosing a nonparametric test is typically reduced statistical power when data *do* actually meet parametric assumptions, in exchange for greater robustness and validity when those assumptions are violated.

### When to Use Nonparametric Methods

| Situation | Why Nonparametric Methods Are Appropriate |
| --- | --- |
| Small sample size | Difficult to reliably assess or assume normality with very few data points |
| Ordinal data | Data represent ranked categories (e.g., disease severity scale) rather than precise numerical measurements |
| Skewed distributions or outliers | Parametric tests relying on the mean are sensitive to skew and extreme values; nonparametric tests based on medians/ranks are more robust |
| Data clearly violates normality | Confirmed via visual inspection (histograms, Q-Q plots) or formal normality testing |
| Heterogeneous variances | Some nonparametric tests are less sensitive to unequal variance between groups than their parametric counterparts |

### Common Nonparametric Tests and Their Parametric Equivalents

| Nonparametric Test | Parametric Equivalent | Purpose |
| --- | --- | --- |
| Mann-Whitney U test (Wilcoxon rank-sum test) | Independent (two-sample) t-test | Comparing two independent groups |
| Wilcoxon signed-rank test | Paired t-test | Comparing two related/paired measurements |
| Kruskal-Wallis test | One-way ANOVA | Comparing three or more independent groups |
| Friedman test | Repeated-measures ANOVA | Comparing three or more related/repeated measurements |
| Spearman's rank correlation ($\rho$ or $r_s$) | Pearson correlation | Measuring association between two variables |
| Sign test | One-sample or paired t-test | Simple comparison based on the direction of differences |

### Mann-Whitney U Test

**Definition**

Tests whether two independent samples come from populations with the same distribution (commonly interpreted as testing for a difference in medians), by ranking all observations from both groups combined and comparing the sum of ranks between groups.

**Key Points**

- Rather than comparing means directly, the test converts raw data into ranks and evaluates whether one group tends to have systematically higher or lower ranks than the other.
- Widely used when comparing two independent groups with skewed data, ordinal data, or small sample sizes where normality cannot be reasonably assumed.

**Example:** Comparing pain severity scores (rated on an ordinal 1–10 scale) between two treatment groups, where the ordinal nature of the data makes calculating a meaningful arithmetic mean questionable, is well-suited to a Mann-Whitney U test rather than an independent t-test.

### Wilcoxon Signed-Rank Test

**Definition**

The nonparametric equivalent of the paired t-test, used to compare two related (matched or repeated) measurements by ranking the absolute differences between paired observations and evaluating whether positive or negative differences predominate.

**Example:** Comparing the same individuals' reported symptom severity before and after treatment, when the differences are not normally distributed, using the Wilcoxon signed-rank test rather than a paired t-test.

### Kruskal-Wallis Test

**Definition**

The nonparametric equivalent of one-way ANOVA, used to test whether three or more independent groups differ in their overall distribution (commonly interpreted as testing for a difference in medians), based on ranks rather than raw values.

**Key Points**

- Like ANOVA, a significant Kruskal-Wallis result indicates that at least one group differs from the others, but does not identify which specific group(s) differ — appropriate nonparametric post-hoc tests (e.g., Dunn's test) are needed for pairwise comparisons.

**Example:** Comparing species richness (a count variable that may be skewed) across four different habitat types, using the Kruskal-Wallis test as a robust alternative to one-way ANOVA.

### Spearman's Rank Correlation

**Definition**

A nonparametric measure of the strength and direction of a **monotonic** relationship between two variables (i.e., as one variable increases, the other consistently increases or consistently decreases, though not necessarily at a constant/linear rate), calculated based on the ranks of the data rather than the raw values.

$$\rho = 1 - \frac{6\sum d_i^2}{n(n^2-1)}$$

where $d_i$ is the difference between the ranks of each paired observation, and $n$ is the number of paired observations.

**Key Points**

- Spearman's correlation ranges from $-1$ to $+1$, interpreted similarly to the Pearson correlation coefficient, but assesses monotonic (not necessarily linear) association, and is less sensitive to outliers since it is based on ranks rather than raw values.
- Appropriate for ordinal data, or continuous data exhibiting a non-linear but still monotonic relationship.

### Diagram: Choosing Parametric vs. Nonparametric Tests (svg_diagram)

```mermaid
flowchart TD
    A["Comparing Groups or
Assessing Association (svg_diagram)"] --> B{"Data approximately normal,
continuous, adequate
sample size?"}
    B -->|Yes| C["Use Parametric Test
(t-test, ANOVA, Pearson r)"]
    B -->|No: skewed, ordinal,
small n, or outliers| D["Use Nonparametric Equivalent"]
    D --> E{How many groups
or type of comparison?}
    E -->|2 independent groups| F[Mann-Whitney U test]
    E -->|2 paired groups| G[Wilcoxon signed-rank test]
    E -->|3+ independent groups| H[Kruskal-Wallis test]
    E -->|Association between
2 variables| I["Spearman's rank correlation"]
```

### How Rank-Based Tests Work: Conceptual Basis

**Key Points**

- Most nonparametric tests share a common underlying strategy: converting raw data values into **ranks** (1st smallest, 2nd smallest, etc.), then performing statistical analysis on these ranks rather than the original measurements.
- This rank-based approach reduces the influence of extreme outliers (since an outlier can only ever occupy the most extreme rank position, regardless of how numerically extreme the raw value is) and removes the need to assume any particular distributional shape for the underlying data.

### Worked Example: Mann-Whitney U Test

**Scenario:** Comparing bacterial colony counts (highly skewed, with occasional very high outlier counts) between two growth media (Medium A: $n=8$; Medium B: $n=8$).

| Step | Action |
| --- | --- |
| 1. Combine and rank | Combine all 16 observations from both groups and assign ranks 1 (smallest) through 16 (largest) |
| 2. Sum ranks per group | Calculate the sum of ranks separately for Medium A and Medium B |
| 3. Calculate U statistic | Derived from the rank sums and sample sizes of each group |
| 4. Compare to critical value / calculate p-value | Determine whether the observed U statistic indicates a significant difference in distribution between the two media |

This rank-based approach avoids the distortion that a few extreme colony-count outliers would introduce into a mean-based t-test.

### Advantages and Disadvantages of Nonparametric Methods

| Advantages | Disadvantages |
| --- | --- |
| Fewer distributional assumptions required | Generally lower statistical power than the parametric equivalent, when parametric assumptions genuinely hold |
| More robust to outliers and skewed data | Test results (e.g., "difference in distributions/medians") can be somewhat less directly interpretable than a clear difference in means |
| Applicable to ordinal data | Fewer options for complex multivariate modeling compared to the well-developed parametric regression framework |
| Valid for small sample sizes where normality cannot be reliably assessed | Some nonparametric tests are less commonly implemented or well-known compared to standard parametric tests |

### Assessing Normality Before Choosing a Test

**Key Points**

- The decision to use a parametric or nonparametric test is typically informed by a combination of: visual inspection of the data (histograms, Q-Q plots), formal statistical tests for normality (e.g., the Shapiro-Wilk test), sample size considerations, and the measurement scale of the data (nominal, ordinal, interval, ratio).
- For sufficiently large sample sizes, parametric tests are often considered reasonably robust to moderate departures from normality (owing to the Central Limit Theorem's effect on the sampling distribution of the mean), somewhat reducing the strict necessity of nonparametric alternatives in such cases.

[Inference] The specific sample-size threshold at which parametric tests are considered "sufficiently robust" to modest non-normality, and the relative weight given to formal normality tests versus visual/graphical assessment, vary by statistical textbook, field convention, and individual practitioner judgment, rather than reflecting a single fixed, universally agreed rule.

**Next Steps**

- T Tests and Analysis of Variance
- Descriptive Statistics and Distributions
- Chi Square Tests
- Correlation and Linear Regression
- Hypothesis Testing and P Values
- Data Visualization and Graphing Techniques
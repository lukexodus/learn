## Hypothesis Testing and P Values


### Overview

Hypothesis testing and p-values constitute the core inferential statistical framework used to evaluate whether patterns observed in sample data reflect genuine biological effects or could plausibly be explained by random chance alone. This framework formalizes the process of testing a scientific hypothesis (see: Observations, Questions, and Hypotheses) using probability theory, and is among the most widely applied — and widely misunderstood — tools in biological research.

### The Logic of Statistical Hypothesis Testing

Statistical hypothesis testing evaluates two competing statements about a population:

| Hypothesis | Symbol | Statement |
| --- | --- | --- |
| Null hypothesis | $H_0$ | States there is no effect, no difference, or no relationship between variables |
| Alternative hypothesis | $H_1$ or $H_A$ | States there is an effect, difference, or relationship |

**Key Points**

- Hypothesis testing does not directly "prove" the alternative hypothesis true; rather, it assesses whether the observed data provide sufficient statistical evidence to **reject the null hypothesis**.
- The null hypothesis is assumed true for the purpose of the statistical test, and evidence is evaluated *against* this assumption.

**Example:** Testing whether a new fertilizer affects plant growth:

- $H_0$: The fertilizer has no effect on plant growth (mean growth is equal between treated and untreated groups).
- $H_1$: The fertilizer does affect plant growth (mean growth differs between groups).

### The P-Value

**Definition**

The p-value is the probability of obtaining a result at least as extreme as the one actually observed, *assuming the null hypothesis is true*.

$$p = P(\text{data at least as extreme as observed} \mid H_0 \text{ is true})$$

**Key Points**

- A small p-value indicates that the observed data would be unlikely if the null hypothesis were true, providing evidence against $H_0$.
- The p-value is **not** the probability that the null hypothesis is true, nor is it the probability that the alternative hypothesis is true — this is one of the most common and significant misinterpretations of the p-value.
- The p-value is also **not** a direct measure of the size or biological importance of an effect — it reflects the strength of statistical evidence against the null hypothesis, not the magnitude of the effect itself (see: Effect size, below).

### Significance Level (Alpha)

The significance level ($\alpha$), chosen by the researcher *before* conducting the analysis, is the threshold below which the p-value is considered sufficient to reject the null hypothesis.

**Key Points**

- A commonly used conventional threshold in biology is $\alpha = 0.05$ (5%), though this is a convention rather than a universal mathematical requirement, and some fields or contexts use stricter thresholds (e.g., $\alpha = 0.01$).
- If $p \leq \alpha$, the result is typically described as **statistically significant**, and the null hypothesis is rejected.
- If $p > \alpha$, the result is described as **not statistically significant** — this means there is insufficient evidence to reject $H_0$, which is distinct from "proving" that $H_0$ is true.

### Decision Framework

$$\begin{cases}
p \leq \alpha & \Rightarrow \text{Reject } H_0 \text{ (statistically significant result)} \\
p > \alpha & \Rightarrow \text{Fail to reject } H_0 \text{ (not statistically significant)}
\end{cases}$$

### Type I and Type II Errors

Because hypothesis testing is a probabilistic inference from sample data, two types of error are possible:

| Error Type | Description | Probability | Also Known As |
| --- | --- | --- | --- |
| Type I error | Incorrectly rejecting a true null hypothesis (false positive) | $\alpha$ (significance level) | False positive |
| Type II error | Incorrectly failing to reject a false null hypothesis (false negative) | $\beta$ | False negative |

**Key Points**

- Statistical power ($1 - \beta$) is the probability of correctly rejecting a false null hypothesis — i.e., correctly detecting a true effect when one exists (see: Sampling, Replication, and Sample Size).
- There is generally a trade-off between Type I and Type II error rates: making the significance threshold ($\alpha$) more stringent (e.g., lowering it) reduces the risk of Type I error but increases the risk of Type II error, all else being equal.

| Reality → | $H_0$ True | $H_0$ False |
| --- | --- | --- |
| **Test rejects $H_0$** | Type I Error ($\alpha$) | Correct decision (true positive) |
| **Test fails to reject $H_0$** | Correct decision (true negative) | Type II Error ($\beta$) |

### Diagram: Hypothesis Testing Decision Process (svg_diagram)

```mermaid
flowchart TD
    A["State H0 and H1 (svg_diagram)"] --> B["Set significance level α
(commonly 0.05)"]
    B --> C["Collect data & run
appropriate statistical test"]
    C --> D["Calculate p-value"]
    D --> E{"p ≤ α ?"}
    E -->|Yes| F["Reject H0
Result is 'statistically significant'"]
    E -->|No| G["Fail to reject H0
Insufficient evidence for effect"]
    F --> H["Risk: Type I Error
(false positive)"]
    G --> I["Risk: Type II Error
(false negative)"]
```

### Choosing an Appropriate Statistical Test

The correct statistical test depends on the type of data and the specific comparison being made.

| Test | Used When | Example |
| --- | --- | --- |
| t-test (one-sample) | Comparing a single sample mean to a known/hypothesized value | Comparing mean tumor size to a historical baseline value |
| t-test (two-sample/independent) | Comparing means between two independent groups | Comparing plant height between fertilized and unfertilized groups |
| Paired t-test | Comparing means between two related/matched measurements | Comparing blood pressure before and after treatment in the same individuals |
| ANOVA (Analysis of Variance) | Comparing means across three or more groups | Comparing growth rate across four different diet treatments |
| Chi-square test | Testing association between categorical variables, or observed vs. expected frequencies | Testing whether observed genetic cross ratios match Mendelian expectations |
| Correlation/regression tests | Testing the relationship between two continuous variables | Testing whether body size correlates with metabolic rate |

### One-Tailed vs. Two-Tailed Tests

| Test Type | Tests For | Example Hypothesis |
| --- | --- | --- |
| Two-tailed | A difference in *either* direction | "The treatment changes growth rate (higher or lower)" |
| One-tailed | A difference in a *specific, pre-specified* direction | "The treatment *increases* growth rate" |

**Key Points**

- The choice between a one-tailed and two-tailed test must be determined *before* data collection, based on the specific, justified biological hypothesis — choosing a one-tailed test only *after* observing the data direction (in order to obtain a lower p-value) constitutes a form of p-hacking and undermines the validity of the test (see: Reproducibility and Research Integrity).
- Two-tailed tests are more conservative and are generally the standard default in biological research unless a strong prior justification exists for a directional hypothesis.

### Statistical Significance vs. Biological (Practical) Significance

**Key Points**

- A statistically significant result (small p-value) indicates that an observed effect is unlikely to be due to chance alone — but does not indicate whether the effect is large enough to be biologically meaningful.
- With sufficiently large sample sizes, even very small, biologically trivial effects can achieve statistical significance.
- **Effect size** (e.g., the magnitude of the difference between group means, or a standardized measure such as Cohen's d) should be reported and considered alongside the p-value to properly interpret the practical/biological importance of a finding.

**Example:** A very large clinical study might find that a new drug reduces blood pressure by a statistically significant but clinically negligible amount (e.g., 0.5 mmHg, $p = 0.001$) — the result is statistically significant due to the large sample size, but the effect size is too small to be of meaningful practical benefit to patients.

### Common Misinterpretations of P-Values

| Misinterpretation | Correct Understanding |
| --- | --- |
| "The p-value is the probability the null hypothesis is true" | The p-value assumes $H_0$ is true and calculates the probability of the *observed data* (or more extreme) under that assumption — it says nothing directly about the probability that $H_0$ itself is true |
| "$p = 0.05$ means there's a 95% chance the effect is real" | This conflates the p-value with a direct probability statement about the hypothesis, which is not what a (frequentist) p-value represents |
| "A non-significant result proves there is no effect" | Failing to reject $H_0$ means insufficient evidence was found to reject it — this may reflect a true absence of effect, or simply an underpowered study (insufficient sample size) |
| "$p < 0.05$ means the effect is large or important" | Statistical significance reflects the unlikeliness of the result under $H_0$, not the magnitude or practical importance of the effect |

### Multiple Comparisons Problem

**Key Points**

- When many statistical tests are conducted simultaneously (e.g., testing many genes for differential expression), the probability of obtaining at least one false positive (Type I error) by chance increases substantially with the number of tests performed.
- Statistical corrections (e.g., the Bonferroni correction, or controlling the false discovery rate) are commonly applied to adjust significance thresholds when conducting multiple simultaneous statistical tests, reducing the inflated risk of false positives.

[Inference] The ongoing methodological debate regarding over-reliance on the conventional $p < 0.05$ threshold — including calls from some statisticians to de-emphasize strict significance thresholds in favor of reporting effect sizes and confidence intervals — reflects an active area of methodological discussion in the broader scientific and statistical community, rather than a fully settled consensus on best practice.

**Next Steps**

- Standard Error and Confidence Intervals
- Descriptive Statistics and Distributions
- The Chi-Square Test in Genetics
- Reproducibility and Research Integrity
- Correlation vs. Causation
- Data Visualization and Graphing Techniques
## Statistical Analysis of Crosses

### Overview

Statistical analysis of crosses provides the quantitative tools used to determine whether the observed results of a genetic cross are consistent with a hypothesized pattern of inheritance (e.g., a predicted Mendelian ratio) or whether the deviation from that expectation is large enough to indicate a different underlying genetic mechanism. Because genetic crosses rely on random processes (segregation and fertilization), observed ratios rarely match theoretical ratios exactly, even when the hypothesized model is correct. Statistical tests allow geneticists to distinguish meaningful deviations from random chance ("sampling error").

### Why Statistical Analysis Is Necessary

Mendelian ratios (such as 3:1 or 9:3:3:1) are theoretical expectations based on probability. In any real, finite sample of offspring, the observed counts will deviate from these expected values due to chance alone. Statistical analysis answers the question: **"Is the difference between observed and expected results small enough to be attributed to chance, or large enough to reject the hypothesized inheritance pattern?"**

### The Chi-Square ($\chi^2$) Test

The chi-square test is the standard statistical tool used in genetics to compare observed data against expected theoretical ratios.

**Formula:**

$$\chi^2 = \sum \frac{(O - E)^2}{E}$$

Where:

- $O$ = observed number of individuals in a given phenotypic/genotypic category
- $E$ = expected number of individuals in that category, based on the hypothesized ratio
- $\sum$ = sum across all categories

### Step-by-Step Chi-Square Procedure

```mermaid
flowchart TD
    A[State the null hypothesis<br/>e.g., offspring follow a 3:1 ratio] --> B[Collect observed data O<br/>from the actual cross]
    B --> C[Calculate expected values E<br/>using total N x hypothesized proportion]
    C --> D["Compute (O-E)^2/E<br/>for each category"]
    D --> E["Sum all (O-E)^2/E values<br/>to get chi-square statistic"]
    E --> F[Determine degrees of freedom<br/>df = number of categories - 1]
    F --> G[Compare calculated chi-square<br/>to critical value at chosen<br/>significance level, e.g. p=0.05]
    G --> H{Calculated value ><br/>critical value?}
    H -->|Yes| I[Reject null hypothesis<br/>Deviation is statistically significant]
    H -->|No| J[Fail to reject null hypothesis<br/>Deviation attributable to chance]
```

### Worked Example: Monohybrid Cross

A cross between two heterozygous pea plants ($Tt \times Tt$) is hypothesized to produce a 3:1 ratio of tall to short offspring. Out of 100 total offspring observed, 78 are tall and 22 are short.

**Step 1: State expected values based on the hypothesized 3:1 ratio**

$$E_{\text{tall}} = 100 \times \frac{3}{4} = 75 \qquad E_{\text{short}} = 100 \times \frac{1}{4} = 25$$

**Step 2: Calculate chi-square**

$$\chi^2 = \frac{(78 - 75)^2}{75} + \frac{(22 - 25)^2}{25} = \frac{9}{75} + \frac{9}{25} = 0.12 + 0.36 = 0.48$$

**Step 3: Determine degrees of freedom**

$$df = (\text{number of categories}) - 1 = 2 - 1 = 1$$

**Step 4: Compare to the critical value**

At a significance level of $p = 0.05$ and $df = 1$, the critical chi-square value is $3.841$.

Since the calculated $\chi^2 = 0.48$ is less than the critical value of $3.841$, the null hypothesis is **not rejected**. The observed deviation from the expected 3:1 ratio is small enough to be attributed to chance, supporting the conclusion that the cross follows standard Mendelian segregation.

### Chi-Square Distribution Table (Common Critical Values)

| Degrees of Freedom (df) | $p = 0.05$ Critical Value | $p = 0.01$ Critical Value |
| --- | --- | --- |
| 1 | 3.841 | 6.635 |
| 2 | 5.991 | 9.210 |
| 3 | 7.815 | 11.345 |
| 4 | 9.488 | 13.277 |
| 5 | 11.070 | 15.086 |

The $p = 0.05$ significance level is the conventional standard in biology, representing a 5% probability of incorrectly rejecting a true null hypothesis (Type I error).

### Interpreting the Chi-Square Result

- **Low $\chi^2$ value (below critical value):** Indicates a good fit between observed and expected data; the null hypothesis (that the hypothesized ratio is correct) is retained.
- **High $\chi^2$ value (at or above critical value):** Indicates a poor fit; the null hypothesis is rejected, suggesting the actual inheritance pattern may differ from the hypothesized model (e.g., the genes may not be assorting independently, one genotype class may have reduced viability, or the trait may not follow simple Mendelian inheritance at all).
- **p-value interpretation:** The p-value represents the probability of observing a deviation as large as (or larger than) the one obtained, purely due to chance, assuming the null hypothesis is true. A p-value below the chosen significance threshold (commonly 0.05) is considered statistically significant.

### Worked Example: Dihybrid Cross

A dihybrid cross ($TtYy \times TtYy$) is hypothesized to follow the standard 9:3:3:1 ratio for a 560-offspring sample.

| Phenotype | Expected Ratio | Expected Count ($E$) | Observed Count ($O$) | $(O-E)^2/E$ |
| --- | --- | --- | --- | --- |
| Tall, Yellow | 9/16 | 315 | 302 | 0.537 |
| Tall, Green | 3/16 | 105 | 118 | 1.610 |
| Short, Yellow | 3/16 | 105 | 95 | 0.952 |
| Short, Green | 1/16 | 35 | 45 | 2.857 |

$$\chi^2 = 0.537 + 1.610 + 0.952 + 2.857 = 5.956$$

Degrees of freedom: $df = 4 - 1 = 3$; critical value at $p = 0.05$ is $7.815$.

Since $5.956 < 7.815$, the null hypothesis is not rejected — the data are consistent with independent assortment and the expected 9:3:3:1 ratio.

### Common Reasons for Rejecting the Null Hypothesis

When a chi-square value exceeds the critical threshold, several biological explanations may account for the significant deviation:

1. **Linked genes:** Genes located close together on the same chromosome do not assort independently, producing parental-type offspring more frequently than the 9:3:3:1 ratio predicts.
2. **Reduced viability or lethality:** Certain genotypes (e.g., homozygous lethal alleles) may cause embryonic or early death, skewing observed ratios away from expected Mendelian proportions.
3. **Epistasis:** Interaction between genes at different loci can alter expected phenotypic ratios (e.g., producing 9:7, 12:3:1, or 9:3:4 ratios instead of standard 9:3:3:1).
4. **Sampling error from small sample size:** [Inference] Small sample sizes are particularly prone to producing chi-square values that exceed critical thresholds even when the underlying hypothesis is correct, since chance deviations represent a larger proportional effect in small samples; larger sample sizes generally provide more reliable conclusions.
5. **Errors in data collection or classification:** Misidentification of phenotypes (e.g., difficulty distinguishing intermediate phenotypes) can introduce systematic error.

### Degrees of Freedom Explained

Degrees of freedom represent the number of categories that are free to vary independently, given the constraint that the total must equal the sample size. For a chi-square goodness-of-fit test:

$$df = (\text{number of phenotypic/genotypic categories}) - 1$$

The "$-1$" accounts for the fact that once all but one category's count is known, the final category's count is determined by subtraction from the total sample size, so it is not independently free to vary.

### Limitations of the Chi-Square Test

- The chi-square test assumes a sufficiently large sample size; expected values below approximately 5 in any category can make the test unreliable, often requiring an alternative such as Fisher's exact test.
- The test only indicates whether the deviation is statistically significant — it does not identify the specific biological cause of a poor fit (linkage, lethality, epistasis, etc. must be investigated separately).
- A non-significant result does not "prove" the null hypothesis is true; it only indicates that the data do not provide sufficient evidence to reject it. [Inference] This is a standard convention in hypothesis testing generally, not a peculiarity of genetics applications specifically.

### Related Topics

- Probability Rules in Genetics
- Genotype and Phenotype
- Dihybrid Crosses and Independent Assortment
- Gene Linkage and Recombination
- Epistasis and Modified Mendelian Ratios
- Hypothesis Testing in Biological Research
- Sample Size and Statistical Power
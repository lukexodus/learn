## Chi Square Tests

### Overview

Chi-square tests are a family of non-parametric statistical methods used to analyze categorical data, evaluating whether observed frequencies differ significantly from expected frequencies. In biology, chi-square tests are especially prominent in genetics (testing observed inheritance ratios against theoretical Mendelian predictions) and ecology (testing associations between categorical variables), making them among the most frequently applied statistical tools in introductory biological research.

### The Chi-Square Distribution and Test Logic

**Definition**

The chi-square ($\chi^2$) test compares observed categorical frequencies to the frequencies expected under a specific null hypothesis, quantifying the discrepancy between observed and expected counts.

$$\chi^2 = \sum \frac{(O_i - E_i)^2}{E_i}$$

where $O_i$ = observed frequency in category $i$, and $E_i$ = expected frequency in category $i$ under the null hypothesis.

**Key Points**

- The chi-square statistic increases as the discrepancy between observed and expected frequencies increases — larger $\chi^2$ values indicate greater deviation from the null hypothesis expectation.
- Chi-square tests are applied to **count (frequency) data** in discrete categories, not to continuous measurement data (which would instead typically use a t-test, ANOVA, or correlation/regression).
- Chi-square tests are **non-parametric**, meaning they do not require the data to follow a normal distribution — an advantage for categorical data, which cannot meaningfully be described by a mean and standard deviation in the same way as continuous data.

### Two Main Types of Chi-Square Tests

| Test Type | Purpose | Example Application |
| --- | --- | --- |
| Chi-square goodness-of-fit test | Tests whether observed frequencies in a single categorical variable match a specific theoretical/expected distribution | Testing whether observed offspring genotype ratios match theoretical Mendelian ratios |
| Chi-square test of independence | Tests whether two categorical variables are associated (independent or not) with one another | Testing whether flower color and plant height are associated in a population |

### Chi-Square Goodness-of-Fit Test

**Definition**

Tests whether the observed frequency distribution of a single categorical variable matches a specific, theoretically expected distribution.

**Hypotheses:**

$$H_0: \text{The observed frequencies match the expected (theoretical) distribution}$$



$$H_1: \text{The observed frequencies do not match the expected distribution}$$

**Example:** In a dihybrid cross ($AaBb \times AaBb$), the theoretical Mendelian expectation under independent assortment is a 9:3:3:1 phenotypic ratio across four phenotype categories. A goodness-of-fit test evaluates whether the observed offspring counts significantly deviate from this theoretical 9:3:3:1 ratio.

**Worked Example:**

| Phenotype | Observed ($O$) | Expected Ratio | Expected ($E$), out of $n=160$ |
| --- | --- | --- | --- |
| Round, Yellow | 95 | 9/16 | 90 |
| Round, Green | 28 | 3/16 | 30 |
| Wrinkled, Yellow | 26 | 3/16 | 30 |
| Wrinkled, Green | 11 | 1/16 | 10 |

$$\chi^2 = \frac{(95-90)^2}{90} + \frac{(28-30)^2}{30} + \frac{(26-30)^2}{30} + \frac{(11-10)^2}{10}$$



$$\chi^2 = \frac{25}{90} + \frac{4}{30} + \frac{16}{30} + \frac{1}{10} \approx 0.28 + 0.13 + 0.53 + 0.10 = 1.04$$

This calculated $\chi^2$ value is then compared to a critical value from the chi-square distribution table (based on degrees of freedom and chosen significance level) to determine whether to reject $H_0$.

### Chi-Square Test of Independence

**Definition**

Tests whether two categorical variables are statistically associated with one another (i.e., whether the distribution of one variable depends on the level of the other), using data typically organized in a **contingency table**.

**Hypotheses:**

$$H_0: \text{The two categorical variables are independent (not associated)}$$



$$H_1: \text{The two categorical variables are associated (not independent)}$$

**Example:** Testing whether smoking status (smoker/non-smoker) is associated with the presence/absence of a particular respiratory condition, using data organized into a 2×2 contingency table of observed counts.

**Calculating Expected Frequencies in a Contingency Table:**

$$E_{ij} = \frac{(\text{Row}_i \text{ total}) \times (\text{Column}_j \text{ total})}{\text{Grand total}}$$

### Degrees of Freedom

| Test Type | Degrees of Freedom Formula |
| --- | --- |
| Goodness-of-fit test | $df = k - 1$ (where $k$ = number of categories) |
| Test of independence | $df = (r-1)(c-1)$ (where $r$ = number of rows, $c$ = number of columns in the contingency table) |

**Key Points**

- Degrees of freedom determine the specific shape of the chi-square distribution used to obtain the critical value/p-value for a given test — the same calculated $\chi^2$ value can correspond to different p-values depending on the degrees of freedom.

### Diagram: Chi-Square Test Decision Framework (svg_diagram)

```mermaid
flowchart TD
    A["Categorical Data (svg_diagram)"] --> B{One variable vs.
theoretical distribution,
or two variables
tested for association?}
    B -->|One variable vs.
theoretical expectation| C["Goodness-of-Fit Test
df = k − 1"]
    B -->|Two variables,
association?| D["Test of Independence
df = (r−1)(c−1)"]
    C --> E["Calculate χ² = Σ (O−E)²/E"]
    D --> E
    E --> F{"χ² ≥ critical value
(p ≤ α)?"}
    F -->|Yes| G["Reject H0
Significant deviation/association"]
    F -->|No| H["Fail to reject H0
No significant deviation/association detected"]
```

### Assumptions and Conditions for Valid Chi-Square Tests

| Assumption | Description |
| --- | --- |
| Independence of observations | Each individual/observation must be counted in only one category, and observations must be independent of one another |
| Sufficiently large expected frequencies | Expected cell frequencies should generally be at least 5 in most or all categories/cells for the chi-square approximation to be considered reliable |
| Categorical (frequency count) data | The test applies to counts within discrete categories, not to continuous measurements, means, or percentages calculated from a different underlying sample size |
| Random sampling | Data should be obtained through an appropriately random or representative sampling method |

**Key Points**

- When expected cell frequencies are too small (commonly cited as below 5), the chi-square approximation becomes unreliable, and an alternative method — such as **Fisher's exact test** (particularly for small 2×2 contingency tables) — is generally more appropriate.

### Application in Genetics: Testing Mendelian Ratios

**Key Points**

- The chi-square goodness-of-fit test is the standard statistical method for evaluating whether observed offspring ratios from a genetic cross are consistent with theoretical Mendelian expectations (e.g., 3:1, 9:3:3:1, or other ratios derived from specific inheritance patterns).
- A statistically significant chi-square result (rejecting $H_0$) in a genetics context might indicate deviations from simple Mendelian inheritance, such as linkage between genes, gene interactions (epistasis), reduced penetrance, or other more complex inheritance patterns — prompting further biological investigation rather than a purely statistical conclusion.

### Application in Ecology: Testing Habitat Association

**Example:** Testing whether a particular insect species is randomly distributed across different microhabitat types (e.g., leaf litter, tree bark, soil), or whether it shows significant habitat preference, by comparing observed counts across habitat categories to the counts expected under a null hypothesis of random (uniform) distribution.

### Limitations of the Chi-Square Test

- **Sample size sensitivity**: Very large sample sizes can produce statistically significant results even for biologically trivial deviations from the expected distribution, echoing the broader distinction between statistical and biological significance (see: Hypothesis Testing and P Values).
- **Does not indicate direction or nature of association**: A significant test of independence indicates an association exists between two categorical variables but does not, by itself, describe the direction, strength, or nature of that relationship — further analysis (e.g., examining standardized residuals within the contingency table) is needed to characterize *how* the variables are associated.
- **Not suitable for continuous data**: Continuous variables must be either analyzed using alternative parametric/non-parametric tests, or explicitly categorized (binned) into discrete groups before a chi-square test can be applied — a process that can result in a loss of statistical information.

[Inference] The commonly cited "expected frequency of at least 5" guideline for chi-square validity is a widely used rule of thumb rather than a strict, universally agreed mathematical threshold; some statistical sources propose modified guidelines (e.g., regarding the number of cells that may fall below this threshold) depending on the overall sample size and table dimensions.

**Next Steps**

- Hypothesis Testing and P Values
- Probability Fundamentals
- Mendelian Genetics and Laws of Inheritance
- T Tests and Analysis of Variance
- Descriptive Statistics and Distributions
- Population Genetics and Allele Frequencies
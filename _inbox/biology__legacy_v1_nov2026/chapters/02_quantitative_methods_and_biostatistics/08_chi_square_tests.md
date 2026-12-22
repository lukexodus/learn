## Chi Square Tests


### Learning Roadmap and Prerequisites

This topic is taught in a fixed order: **prerequisites, then a concrete case, then the chi-square distribution, then the Pearson statistic, then each test family, then effect size, power, and software, then pitfalls.** Each stage depends on the one before it.

**Prerequisite 1: Categorical data and counts.** We need this first because chi-square tests analyze *counts of individuals in categories*, not measurements on a continuous scale.

- **Categorical (nominal) variable:** each individual falls into one named category (for example, flower color: purple or white; genotype: AA, Aa, aa; habitat: forest, grassland, wetland).
- **Count (frequency):** the number of individuals in a category (for example, 705 purple-flowered plants).
- **Proportion:** a count divided by the total. Chi-square tests require the **raw counts**, because the total sample size determines how much evidence the counts carry.
- Measurements such as mass or enzyme activity are continuous. They can be binned into categories, but binning discards information, so other methods are normally preferred for continuous data.

**Prerequisite 2: Observed versus expected.** We need this because the test measures how far real counts depart from the counts a specific hypothesis predicts.

- **Observed count ($O$):** what was actually counted.
- **Expected count ($E$):** what the null hypothesis predicts, computed as (total sample size) × (hypothesized proportion). It need not be a whole number.
- Example: if 100 offspring are expected in a 3:1 ratio, then $E=75$ and $E=25$.

**Prerequisite 3: The independence multiplication rule.** We need this because expected counts in a two-variable table are built from it.

- Two events are **independent** if knowing one tells you nothing about the other. Then $P(A \text{ and } B) = P(A)\times P(B)$.
- If 45% of animals in a sample are malformed and exposure to a chemical is unrelated to malformation, the expected fraction that is both exposed and malformed is (fraction exposed) × 0.45.

**Prerequisite 4: Hypothesis testing and $p$-values.** We need this because every chi-square test ends with a decision about a null hypothesis.

- **Null hypothesis ($H_0$):** the default claim (for example, "the 3:1 ratio holds" or "the two variables are unrelated").
- **Alternative hypothesis ($H_1$):** the claim that $H_0$ is false.
- **Test statistic:** a single number summarizing how far the data are from $H_0$.
- **$p$-value:** the probability of a test statistic at least as extreme as the one observed, *assuming $H_0$ is true*. It is **not** the probability that $H_0$ is true.
- **Significance level ($\alpha$):** a pre-chosen threshold (commonly 0.05). If $p\le\alpha$, reject $H_0$.

**Prerequisite 5: Degrees of freedom (df).** We need this because the shape of the reference distribution depends on it.

- Degrees of freedom count the number of values in a calculation that are free to vary after constraints are applied.
- Example: four category counts that must sum to a fixed total have only 3 free values, because once three are known the fourth is determined.

**Prerequisite 6: Squared deviations.** We need this because positive and negative differences between $O$ and $E$ would cancel if summed directly. Squaring makes every deviation positive and gives large deviations more weight.

**Checkpoint A (answer before continuing):**

1. Which of these can be analyzed directly by a chi-square test: (a) counts of three genotypes, (b) mean body mass of two groups, (c) percentages without the sample size?
2. A table has a row total of 80, a column total of 90, and a grand total of 300. If the variables are independent, what is the expected count in that cell?
3. Why must the raw counts, not percentages, be used?

*Answers: (1) Only (a). (b) is a continuous measurement, and (c) lacks the sample size needed to compute the statistic. (2) $80\times 90/300 = 24$. (3) Evidence strength depends on the number of individuals; 60% of 10 animals carries far less information than 60% of 1,000.*

---

### Concrete Starting Point: Mendel's Seed Shape

Before formal definitions, here is one complete chi-square test.

**Example: Round versus wrinkled pea seeds (Mendel, 1860s)**

Mendel crossed pea plants heterozygous for seed shape. His hypothesis (Mendelian segregation with complete dominance of round) predicts a **3 round : 1 wrinkled** ratio among offspring seeds. He counted 5,474 round and 1,850 wrinkled seeds, for $N=7{,}324$.

| Step | Calculation |
| --- | --- |
| $H_0$ | The population ratio is 3 round : 1 wrinkled (proportions 0.75 and 0.25) |
| Expected round | $7324\times 0.75 = 5493$ |
| Expected wrinkled | $7324\times 0.25 = 1831$ |
| Deviation, round | $5474-5493=-19$ |
| Deviation, wrinkled | $1850-1831=+19$ |
| Contribution, round | $(-19)^2/5493 = 361/5493 \approx 0.0657$ |
| Contribution, wrinkled | $(19)^2/1831 = 361/1831 \approx 0.1972$ |
| Test statistic | $\chi^2 \approx 0.0657+0.1972 = 0.263$ |
| Degrees of freedom | $2-1=1$ |
| $p$-value | $\approx 0.608$ |
| Critical value ($\alpha=0.05$, df = 1) | 3.841 |

**Conclusion.** Because $0.263 < 3.841$ (equivalently $p\approx0.61>0.05$), we **fail to reject** $H_0$. The data are consistent with a 3:1 ratio. This does not prove the ratio is exactly 3:1. It says the observed deviation is the size expected from sampling variation alone.

**Key Points**

- The statistic sums $(O-E)^2/E$ over all categories.
- A small statistic means counts close to expectation, and a large statistic means counts far from expectation.
- The statistic is compared with a reference distribution (the chi-square distribution) whose shape is set by the degrees of freedom.

---

### Core Vocabulary

| Term | Working definition |
| --- | --- |
| **Chi-square ($\chi^2$) statistic** | $\sum (O-E)^2/E$, a measure of total discrepancy between observed and expected counts |
| **Chi-square distribution** | The probability distribution used as the reference for the statistic when $H_0$ is true |
| **Goodness-of-fit test** | Tests whether one categorical variable follows a specified distribution |
| **Test of independence** | Tests whether two categorical variables are associated in one sample |
| **Test of homogeneity** | Tests whether several populations have the same distribution of a categorical variable |
| **Contingency table** | A table of counts cross-classified by two (or more) categorical variables |
| **Cell** | One entry in a contingency table |
| **Marginal totals** | Row totals and column totals |
| **Degrees of freedom** | Parameter of the reference distribution; the number of independent comparisons |
| **Expected count** | Count predicted by $H_0$ |
| **Standardized (Pearson) residual** | $(O-E)/\sqrt{E}$ for one cell |
| **Continuity correction** | An adjustment (for example, Yates) that shrinks the statistic slightly in 2×2 tables |
| **Effect size** | Magnitude of departure from $H_0$, independent of sample size (for example, $\phi$, Cramér's $V$, Cohen's $w$, odds ratio) |
| **Asymptotic** | Accurate in the limit of large samples; the chi-square reference distribution is an approximation |
| **Exact test** | A test whose $p$-value is computed from the exact sampling distribution rather than an approximation |

---

### The Chi-Square Distribution

#### Definition

If $Z_1, Z_2, \dots, Z_k$ are independent standard normal random variables (mean 0, variance 1), then

$$X = Z_1^2 + Z_2^2 + \dots + Z_k^2 \;\sim\; \chi^2_k$$

has a **chi-square distribution with $k$ degrees of freedom**. Equivalent to a gamma distribution with shape $k/2$ and scale 2.

#### Properties

| Property | Value |
| --- | --- |
| Support | $x \ge 0$ (never negative, because it is a sum of squares) |
| Mean | $k$ |
| Variance | $2k$ |
| Mode | $k-2$ for $k\ge 2$; 0 for $k=1$ |
| Shape | Right-skewed; becomes more symmetric and approximately normal as $k$ grows |
| Additivity | If $X_1\sim\chi^2_{k_1}$ and $X_2\sim\chi^2_{k_2}$ are independent, $X_1+X_2\sim\chi^2_{k_1+k_2}$ |
| Relation to normal | For $k=1$, $\chi^2_1$ is the square of a standard normal, so $P(\chi^2_1 > c) = 2\,P(Z>\sqrt{c})$ |
| Special case | For $k=2$, the upper-tail probability is $P(\chi^2_2>x)=e^{-x/2}$ |

A **useful consequence of the last two rows:** a 1-df chi-square test is equivalent to a two-sided $z$-test, with $z=\sqrt{\chi^2}$.

#### Critical Values (upper tail)

| df | $\alpha=0.05$ | $\alpha=0.01$ | $\alpha=0.001$ |
| --- | --- | --- | --- |
| 1 | 3.841 | 6.635 | 10.828 |
| 2 | 5.991 | 9.210 | 13.816 |
| 3 | 7.815 | 11.345 | 16.266 |
| 4 | 9.488 | 13.277 | 18.467 |
| 5 | 11.070 | 15.086 | 20.515 |
| 6 | 12.592 | 16.812 | 22.458 |
| 7 | 14.067 | 18.475 | 24.322 |
| 8 | 15.507 | 20.090 | 26.124 |
| 9 | 16.919 | 21.666 | 27.877 |
| 10 | 18.307 | 23.209 | 29.588 |

Reject $H_0$ when the observed statistic exceeds the critical value for the chosen df and $\alpha$.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 720 380" width="720" height="380" role="img">
<title>Chi-Square Distribution, 4 Degrees of Freedom (svg_diagram)</title>
<rect x="0" y="0" width="720" height="380" fill="#ffffff" />
<text x="360" y="30" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#111111">Chi-Square Distribution, 4 Degrees of Freedom (svg_diagram)</text>
<line x1="60" y1="300" x2="660" y2="300" stroke="#333333" stroke-width="2" />
<line x1="60" y1="60" x2="60" y2="300" stroke="#333333" stroke-width="2" />
<line x1="60" y1="300" x2="60" y2="306" stroke="#333333" stroke-width="1.5" />
<line x1="135" y1="300" x2="135" y2="306" stroke="#333333" stroke-width="1.5" />
<line x1="210" y1="300" x2="210" y2="306" stroke="#333333" stroke-width="1.5" />
<line x1="285" y1="300" x2="285" y2="306" stroke="#333333" stroke-width="1.5" />
<line x1="360" y1="300" x2="360" y2="306" stroke="#333333" stroke-width="1.5" />
<line x1="435" y1="300" x2="435" y2="306" stroke="#333333" stroke-width="1.5" />
<line x1="510" y1="300" x2="510" y2="306" stroke="#333333" stroke-width="1.5" />
<line x1="585" y1="300" x2="585" y2="306" stroke="#333333" stroke-width="1.5" />
<line x1="660" y1="300" x2="660" y2="306" stroke="#333333" stroke-width="1.5" />
<text x="60" y="322" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">0</text>
<text x="135" y="322" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">2</text>
<text x="210" y="322" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">4</text>
<text x="285" y="322" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">6</text>
<text x="360" y="322" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">8</text>
<text x="435" y="322" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">10</text>
<text x="510" y="322" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">12</text>
<text x="585" y="322" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">14</text>
<text x="660" y="322" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">16</text>
<polygon points="415.8,300 415.8,279.4 435,283.2 472.5,288.8 510,292.6 547.5,295.1 585,296.8 622.5,297.9 660,298.7 660,300" fill="#fca5a5" stroke="none" />
<polyline points="60,300 78.75,202.6 97.5,148.4 116.25,122.9 135,116.1 153.75,120.9 172.5,132.7 191.25,148 210,164.7 228.75,181.4 247.5,197.4 285,225.3 322.5,247.1 360,263.4 397.5,275 415.8,279.4 435,283.2 472.5,288.8 510,292.6 547.5,295.1 585,296.8 622.5,297.9 660,298.7" fill="none" stroke="#1d4ed8" stroke-width="2.5" />
<line x1="415.8" y1="300" x2="415.8" y2="200" stroke="#b91c1c" stroke-width="1.5" stroke-dasharray="5,4" />
<text x="422" y="195" font-family="Arial, sans-serif" font-size="12" fill="#b91c1c">Critical value 9.488</text>
<text x="422" y="211" font-family="Arial, sans-serif" font-size="12" fill="#b91c1c">Shaded tail area = 0.05</text>
<line x1="210" y1="300" x2="210" y2="230" stroke="#15803d" stroke-width="1.5" stroke-dasharray="3,3" />
<text x="216" y="226" font-family="Arial, sans-serif" font-size="12" fill="#15803d">Mean = df = 4</text>

<text x="145" y="108" font-family="Arial, sans-serif" font-size="12" fill="`#111111`">Mode = df - 2 = 2</text>

<text x="360" y="350" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="`#111111`">Chi-square statistic</text>

<text x="22" y="180" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="`#111111`" transform="rotate(-90 22 180)">Probability density</text>

</svg>

---

### The Pearson Chi-Square Statistic

#### Formula

For $k$ categories (or cells):

$$\chi^2 = \sum_{i=1}^{k} \frac{(O_i - E_i)^2}{E_i}$$

#### Why Divide by $E$?

A deviation of 10 individuals matters much more when $E=20$ than when $E=2{,}000$. Counts behave approximately like Poisson variables, whose variance equals their mean. So $E$ is the approximate variance of $O$ under $H_0$, and

$$Z_i=\frac{O_i-E_i}{\sqrt{E_i}}$$

is approximately a standard normal variable when $E_i$ is not too small. The statistic is the sum of squares of these standardized residuals, which explains the link to the chi-square distribution.

#### Why Degrees of Freedom Are Less Than the Number of Cells

The cell counts are not independent: they must sum to $N$. This constraint removes one degree of freedom. Each parameter estimated from the same data to compute the expected counts removes one more. This is why:

$$\text{df}=k-1-m$$

where $m$ is the number of parameters estimated from the data. Karl Pearson introduced the statistic in 1900. R. A. Fisher (1922) showed that the degrees of freedom must be reduced for estimated parameters, which corrected an error in Pearson's original treatment of contingency tables.

#### Large-Sample Result

For a multinomial sample of size $N$ with hypothesized cell probabilities $\pi_i$ (fully specified in advance), the statistic converges in distribution to $\chi^2_{k-1}$ as $N\to\infty$. The $p$-value from the chi-square table is therefore an **approximation**, and its accuracy depends on the expected counts being large enough.

#### Both Tails

- **Upper tail (large $\chi^2$):** counts deviate more than chance predicts. This is the usual rejection region.
- **Lower tail (very small $\chi^2$):** counts fit *too* well. This is rarely used for rejection, but it matters in data-quality checks. R. A. Fisher (1936) analyzed Mendel's pooled experiments and found a fit closer to expectation than chance would normally produce. Explanations for this have been debated for decades, and the debate does not by itself establish misconduct by Mendel.

---

### Overview of the Chi-Square Test Family

| Test | Question | Data layout | df | Typical biology use |
| --- | --- | --- | --- | --- |
| **Goodness-of-fit** | Does one variable follow a specified distribution? | One row of $k$ counts | $k-1-m$ | Mendelian ratios, Hardy–Weinberg proportions, sex ratio, Poisson fit |
| **Independence** | Are two variables associated? | $r\times c$ table, one sample | $(r-1)(c-1)$ | Genotype × phenotype, habitat × species presence |
| **Homogeneity** | Do several populations share the same distribution? | $r\times c$ table, fixed group sizes | $(r-1)(c-1)$ | Infection rate across treatment arms |
| **McNemar** | Did a paired binary outcome change? | Paired 2×2 | 1 | Before/after treatment in the same patients |
| **Cochran–Mantel–Haenszel** | Is there an association after stratifying by a third variable? | Set of 2×2 tables | 1 | Association across several study sites or families |
| **Cochran–Armitage trend** | Do proportions change monotonically across ordered groups? | $2\times c$ ordered | 1 | Dose–response; additive genotype effect |
| **Dispersion test** | Are counts Poisson-random or clumped? | $n$ counts | $n-1$ | Spatial pattern of organisms in quadrats |
| **Variance test** | Does a normal population have variance $\sigma_0^2$? | One sample | $n-1$ | Precision of a measurement |

#### Choosing a Test

```mermaid
flowchart TD
    A["Data are counts of individuals in categories"] --> B{"How many categorical variables?"}
    B -->|"One variable, compared with a theoretical distribution"| C["Goodness-of-fit test"]
    B -->|"Two variables"| D{"Are observations paired or matched?"}
    D -->|"Yes, binary outcome measured twice"| M["McNemar test"]
    D -->|"No"| E{"Is there a stratifying third variable?"}
    E -->|"Yes, a set of 2x2 tables"| H["Cochran-Mantel-Haenszel test"]
    E -->|"No"| F{"Are expected counts adequate?"}
    F -->|"Yes: no expected count below 1 and at most 20 percent below 5"| G{"Is one variable ordered?"}
    F -->|"No"| X["Fisher exact test or Monte Carlo p-value, or combine categories on a prior biological basis"]
    G -->|"Yes, 2 x c table"| T["Cochran-Armitage trend test"]
    G -->|"No"| I["Chi-square test of independence or homogeneity"]
    C --> Z{"Are expected counts adequate?"}
    Z -->|"No"| X
    Z -->|"Yes"| ZZ["Report statistic, df, p-value, effect size"]
    I --> ZZ
    T --> ZZ
    H --> ZZ
    M --> ZZ
```

---

### Chi-Square Goodness-of-Fit Test

#### Purpose and Hypotheses

Tests whether the distribution of **one categorical variable** matches a specified distribution.

- $H_0$: the population proportions are $\pi_1,\pi_2,\dots,\pi_k$ (specified by theory).
- $H_1$: at least one proportion differs.

#### Procedure

| Step | Action |
| --- | --- |
| 1 | State $H_0$ with the hypothesized proportions, **before** looking at the data |
| 2 | Count the observed number in each category and the total $N$ |
| 3 | Compute expected counts $E_i=N\pi_i$ |
| 4 | Check that expected counts are adequate |
| 5 | Compute $\chi^2=\sum (O_i-E_i)^2/E_i$ |
| 6 | Determine df $=k-1-m$ ($m$ = parameters estimated from the data) |
| 7 | Find the $p$-value or compare with the critical value |
| 8 | Report the decision, effect size, and the biological interpretation |

#### Example 1: Dihybrid Cross (Mendel)

**Example**

Mendel's dihybrid cross of round-yellow × wrinkled-green pea plants gave, in the F$_2$ generation, 556 seeds. Independent assortment predicts a **9 : 3 : 3 : 1** ratio.

| Phenotype | Observed $O$ | Proportion | Expected $E$ | $(O-E)^2/E$ |
| --- | --- | --- | --- | --- |
| Round, yellow | 315 | 9/16 | 312.75 | 0.0162 |
| Round, green | 101 | 3/16 | 104.25 | 0.1013 |
| Wrinkled, yellow | 108 | 3/16 | 104.25 | 0.1349 |
| Wrinkled, green | 32 | 1/16 | 34.75 | 0.2176 |
| **Total** | **556** |  | **556** | **0.4700** |

**Output**

- $\chi^2\approx 0.470$, df $=4-1=3$ (no parameters estimated), $p\approx 0.925$.
- The critical value at $\alpha=0.05$ is 7.815, so $H_0$ is not rejected.

**Conclusion.** The counts are consistent with independent assortment of the two genes. A high $p$-value shows consistency with $H_0$, not proof of $H_0$.

#### Example 2: Hardy–Weinberg Equilibrium (Estimated Parameter)

**Example (hypothetical data for teaching)**

In a sample of $N=1000$ individuals typed at a blood group locus with two alleles $M$ and $N$, the genotype counts are $MM=298$, $MN=489$, $NN=213$.

The Hardy–Weinberg principle states that, for an idealized population (random mating, no selection, migration, mutation, or drift), genotype proportions are $p^2$, $2pq$, and $q^2$, where $p$ and $q=1-p$ are the allele frequencies. The allele frequency is not known in advance and must be **estimated from the same data**:

$$\hat p = \frac{2(298)+489}{2(1000)}=\frac{1085}{2000}=0.5425,\qquad \hat q=0.4575$$

| Genotype | Observed | Expected (using $\hat p$) | $(O-E)^2/E$ |
| --- | --- | --- | --- |
| $MM$ | 298 | $1000\times0.5425^2=294.31$ | 0.0464 |
| $MN$ | 489 | $1000\times2(0.5425)(0.4575)=496.39$ | 0.1100 |
| $NN$ | 213 | $1000\times0.4575^2=209.31$ | 0.0652 |

**Output**

- $\chi^2\approx 0.221$.
- **df $=3-1-1=1$** (three categories, one constraint on the total, one estimated parameter $\hat p$).
- $p\approx 0.638$, so there is no evidence of departure from Hardy–Weinberg proportions.

**Key Points**

- Using df $=2$ here would be a common error and would give an overly conservative result.
- With a biallelic locus, there is always exactly 1 df for a Hardy–Weinberg test.
- A non-significant test does not rule out evolutionary forces, because the test has limited power to detect modest departures.

#### Example 3: Dispersion of Organisms in Space (Poisson Fit)

**Example (hypothetical data for teaching)**

Counts of a plant species in 10 equal quadrats are $2,4,3,0,6,5,1,7,2,0$. If individuals are distributed randomly and independently, counts follow a Poisson distribution, for which the variance equals the mean. The **index of dispersion** test is:

$$\chi^2=\frac{\sum_{i=1}^n (x_i-\bar x)^2}{\bar x}=\frac{(n-1)s^2}{\bar x},\qquad \text{df}=n-1$$

- $\bar x=30/10=3.0$, $\sum(x_i-\bar x)^2=54$, $s^2=6.0$.
- $\chi^2 = 54/3 = 18$, df $=9$, upper-tail $p\approx 0.035$.
- The variance-to-mean ratio is $6.0/3.0=2.0$. A ratio above 1 with a significant upper-tail result suggests **clumping** (aggregation). A ratio below 1 suggests regularity (uniform spacing), tested with the lower tail.

**Conclusion.** At $\alpha=0.05$ these data suggest a clumped (aggregated) spatial pattern rather than a random one. The cause of clumping (resource patchiness, seed dispersal, social grouping) requires separate biological investigation.

#### Choosing Categories for Fitting Continuous or Count Distributions

When fitting a theoretical distribution (for example, Poisson) to grouped data, classes with small expected counts are merged **using a rule fixed in advance** (for example, pooling all classes with $E<5$ into the neighboring class), and df $=k-1-m$ is calculated using the *final* number of classes after pooling and $m$ estimated parameters (for a Poisson fit, $m=1$ for the mean).

---

### Chi-Square Test of Independence and Homogeneity

#### Purpose and Hypotheses

For an $r\times c$ contingency table:

- $H_0$ (independence): the row variable and the column variable are unrelated.
- $H_1$: they are associated.

The **test of homogeneity** uses the same computation, but the sampling design differs: the row totals are fixed by the investigator (for example, 100 exposed and 100 unexposed animals) and the question is whether the column distributions are the same in every row. The statistic, df, and $p$-value are identical; the wording of the hypotheses differs.

#### Expected Counts and Degrees of Freedom

Under independence, the expected count in cell $(i,j)$ is built from the multiplication rule using the marginal proportions:

$$E_{ij}=\frac{R_i\,C_j}{N}$$

where $R_i$ is the row total, $C_j$ the column total, and $N$ the grand total. The marginal proportions are estimated from the data, which gives:

$$\text{df}=(rc-1)-(r-1)-(c-1)=(r-1)(c-1)$$



$$\chi^2=\sum_{i=1}^{r}\sum_{j=1}^{c}\frac{(O_{ij}-E_{ij})^2}{E_{ij}}$$

#### Procedure

| Step | Action |
| --- | --- |
| 1 | State $H_0$ (no association) and $H_1$ |
| 2 | Build the table of observed counts with marginal totals |
| 3 | Compute $E_{ij}=R_iC_j/N$ for every cell |
| 4 | Check expected-count adequacy |
| 5 | Compute $\chi^2$ and df $=(r-1)(c-1)$ |
| 6 | Obtain $p$ |
| 7 | Compute an effect size (odds ratio, $\phi$, or Cramér's $V$) |
| 8 | Inspect residuals to see which cells drive the result |

#### Example 4: A 2×2 Table (Exposure and Malformation)

**Example (hypothetical data for teaching)**

Amphibian larvae were reared with or without a chemical exposure, and malformations were counted.

|  | Malformed | Normal | Row total |
| --- | --- | --- | --- |
| Exposed | 30 | 70 | 100 |
| Unexposed | 15 | 85 | 100 |
| **Column total** | **45** | **155** | **200** |

**Expected counts** (all cells satisfy the adequacy rules):

|  | Malformed | Normal |
| --- | --- | --- |
| Exposed | $100\times45/200=22.5$ | $100\times155/200=77.5$ |
| Unexposed | 22.5 | 77.5 |

**Statistic:**

$$\chi^2=\frac{(30-22.5)^2}{22.5}+\frac{(70-77.5)^2}{77.5}+\frac{(15-22.5)^2}{22.5}+\frac{(85-77.5)^2}{77.5}=2.500+0.726+2.500+0.726=6.452$$

**Shortcut for any 2×2 table** with cells $\begin{pmatrix}a&b\\c&d\end{pmatrix}$:

$$\chi^2=\frac{N(ad-bc)^2}{(a+b)(c+d)(a+c)(b+d)}=\frac{200(30\cdot85-70\cdot15)^2}{100\cdot100\cdot45\cdot155}=\frac{200\times1500^2}{69{,}750{,}000}=6.452$$

**Output**

- df $=(2-1)(2-1)=1$, $\chi^2\approx6.45$, $p\approx0.011$. Reject $H_0$ at $\alpha=0.05$.
- **Odds ratio:** $\dfrac{30\times85}{70\times15}=\dfrac{2550}{1050}\approx2.43$. The 95% confidence interval uses $\ln(\text{OR})\pm1.96\sqrt{\tfrac1a+\tfrac1b+\tfrac1c+\tfrac1d}$, which gives $\text{SE}\approx0.355$ and an interval of about **1.21 to 4.87**.
- **Phi coefficient:** $\phi=\sqrt{\chi^2/N}=\sqrt{6.452/200}\approx0.18$ (a small-to-moderate association).
- **Standardized residuals** $(O-E)/\sqrt{E}$: exposed-malformed $+1.58$, exposed-normal $-0.85$, and the signs reverse for the unexposed row.

**Conclusion.** Malformation is more frequent in the exposed group, and the association is statistically significant. The odds of malformation are estimated to be about 2.4 times higher with exposure, with an interval that excludes 1. Whether exposure *causes* malformation depends on the design (random assignment supports a causal reading; an observational comparison does not).

#### Yates Continuity Correction (2×2 Tables)

The chi-square distribution is continuous, but counts are discrete. For 2×2 tables, Yates (1934) proposed reducing each $|O-E|$ by 0.5:

$$\chi^2_{\text{Yates}}=\sum\frac{(|O-E|-0.5)^2}{E}=\frac{N\left(|ad-bc|-N/2\right)^2}{(a+b)(c+d)(a+c)(b+d)}$$

For Example 4: $\chi^2_{\text{Yates}}=\dfrac{200(1500-100)^2}{69{,}750{,}000}\approx5.62$, $p\approx0.018$.

- The correction makes the test more **conservative** (larger $p$-values).
- Many statisticians regard it as unnecessary or overly conservative when expected counts are adequate, and prefer Fisher's exact test for small samples. Practice differs among fields and software defaults, so state clearly which version was used.

#### Example 5: A 3×2 Table (Not Significant)

**Example (hypothetical data for teaching)**

Snails from three ponds were examined for a trematode infection.

|  | Infected | Uninfected | Row total |
| --- | --- | --- | --- |
| Pond A | 18 | 62 | 80 |
| Pond B | 30 | 70 | 100 |
| Pond C | 42 | 78 | 120 |
| **Column total** | **90** | **210** | **300** |

| Expected | Infected | Uninfected |
| --- | --- | --- |
| Pond A | 24 | 56 |
| Pond B | 30 | 70 |
| Pond C | 36 | 84 |

$$\chi^2=\frac{36}{24}+\frac{36}{56}+0+0+\frac{36}{36}+\frac{36}{84}=1.500+0.643+1.000+0.429=3.571$$

**Output**

- df $=(3-1)(2-1)=2$. For df = 2, $p=e^{-\chi^2/2}=e^{-1.786}\approx0.168$ (compare with the critical value 5.991).
- Cramér's $V=\sqrt{\chi^2/[N\cdot\min(r-1,c-1)]}=\sqrt{3.571/300}\approx0.11$.
- Infection prevalence rises from 22.5% (Pond A) to 30% (Pond B) to 35% (Pond C).

**Conclusion.** The test does not reject independence, so there is no statistically convincing evidence that infection prevalence differs among ponds in this sample. The sample may be too small to detect a real, modest difference (the observed trend is in the direction of an increase). A trend test across an *ordered* factor, if the ordering were biologically meaningful and decided in advance, would have more power against that specific pattern.

#### Residual Analysis: Which Cells Drive the Result?

A significant overall test says *that* an association exists, not *where*. Inspect residuals:

| Residual | Formula | Reference |
| --- | --- | --- |
| **Pearson residual** | $(O_{ij}-E_{ij})/\sqrt{E_{ij}}$ | Variance somewhat below 1, so it is conservative |
| **Adjusted standardized residual** | $\dfrac{O_{ij}-E_{ij}}{\sqrt{E_{ij}\,(1-R_i/N)(1-C_j/N)}}$ | Approximately standard normal under $H_0$ |

Rule of thumb: cells with adjusted residuals beyond about $\pm2$ contribute notably, but because many cells are examined at once, a stricter cutoff should be used (for example, a Bonferroni-adjusted $z$ threshold) when making cell-by-cell claims. For any 2×2 table, the adjusted residual of every cell equals $\pm\sqrt{\chi^2}$ (here $\pm2.54$).

#### Partitioning Larger Tables

Because chi-square statistics from independent tests add, a table's statistic can be decomposed into independent 1-df components (for example, comparing group 1 with group 2, then groups 1+2 with group 3). Decompositions must be planned in advance, with orthogonal comparisons, to keep their statistical properties.

---

### Assumptions, Small Samples, and Alternatives

#### Assumptions

| Assumption | Meaning | Common violation in biology |
| --- | --- | --- |
| **Counts of independent observations** | Each individual contributes to exactly one cell, and individuals are independent | Repeated measures on the same animal; multiple cells or seeds treated as independent when they come from the same mouse or pod (**pseudoreplication**); related individuals in a family-based sample |
| **Raw counts** | Not percentages, proportions, or means | Entering percentages into the table |
| **Mutually exclusive and exhaustive categories** | Every individual falls in one and only one category | Overlapping categories ("pollinated by bees" and "pollinated by insects") |
| **Hypotheses fixed in advance** | Categories and expected proportions chosen before looking at the data | Choosing the 3:1 ratio after seeing the data |
| **Adequate expected counts** | Needed for the chi-square approximation to be accurate | Rare categories, small samples |

#### Expected-Count Rules of Thumb

These are conventions, not exact thresholds:

- **Cochran (1954):** no expected count below 1, and no more than about 20% of cells with expected counts below 5.
- Many textbooks use the stricter rule that **every** expected count in a 2×2 table be at least 5.
- Note the rule concerns **expected**, not observed, counts. A cell with an observed count of 0 is acceptable if its expected count is adequate.
- Campbell (2007) recommended, from simulation, using the "$N-1$" chi-square (the Pearson statistic multiplied by $(N-1)/N$) for 2×2 tables when all expected counts are at least 1, and an exact test otherwise.
- Results depend on table size and shape, so these rules are guides rather than guarantees.

#### What to Do When Expected Counts Are Too Small

| Option | Description | Caution |
| --- | --- | --- |
| **Fisher's exact test** | Computes the exact probability from the hypergeometric distribution given fixed margins | Conditional on the margins; can be conservative |
| **Monte Carlo (simulated) $p$-value** | Simulates many tables under $H_0$ and finds the fraction with statistic at least as large | Result varies slightly between runs; use many replicates and report the number |
| **Exact multinomial test** | Enumerates all outcomes for a goodness-of-fit problem | Computationally heavy for large $N$ or $k$ |
| **Combine categories** | Merge sparse categories | Only on a **biological** basis decided before seeing results; otherwise the merging can create or hide an effect |
| **Collect more data** | Increase $N$ | Preferable when possible |

#### Fisher's Exact Test

For a 2×2 table with fixed margins, the probability of exactly the observed table is hypergeometric:

$$P=\frac{(a+b)!\,(c+d)!\,(a+c)!\,(b+d)!}{N!\;a!\,b!\,c!\,d!}$$

The two-sided $p$-value (the usual definition) sums the probabilities of all tables with the same margins that are no more probable than the observed one.

**Example: why chi-square fails for tiny samples**

Eight plants (four treated, four control) were scored for flowering. Treated: 3 flowered, 1 did not. Control: 1 flowered, 3 did not.

|  | Flowered | Did not | Total |
| --- | --- | --- | --- |
| Treated | 3 | 1 | 4 |
| Control | 1 | 3 | 4 |
| **Total** | **4** | **4** | **8** |

- Every expected count is $4\times4/8=2<5$, so the chi-square approximation is unreliable.
- Pearson chi-square: $\chi^2=2.00$, df = 1, $p\approx0.157$.
- Fisher's exact test: the probabilities of 0, 1, 2, 3, 4 flowered among treated are $\tfrac{1}{70},\tfrac{16}{70},\tfrac{36}{70},\tfrac{16}{70},\tfrac{1}{70}$. The tables at least as extreme as observed (probability $\tfrac{16}{70}$ or smaller) are those with 0, 1, 3, or 4 flowered treated plants, so the two-sided $p=\tfrac{1+16+16+1}{70}=\tfrac{34}{70}\approx0.486$.
- The two $p$-values differ by a factor of about 3, which illustrates the approximation failing at this sample size.

#### G-Test (Likelihood-Ratio Chi-Square)

An alternative statistic based on the likelihood ratio:

$$G=2\sum_i O_i\ln\!\left(\frac{O_i}{E_i}\right)$$

- It has the same asymptotic reference distribution ($\chi^2$ with the same df) as Pearson's statistic.
- Both statistics agree closely when $E$ is large. For the Mendelian seed-shape data, $G\approx0.262$ versus Pearson $\chi^2\approx0.263$.
- $G$ is additive across nested models, which makes it convenient for partitioning and for log-linear models.
- Neither statistic is uniformly more accurate in small samples; some simulation studies favor Pearson's statistic in modest samples, and results depend on the situation.
- Cells with $O=0$ contribute $0$ to $G$, by the convention $0\ln0=0$.

#### The Pearson Statistic as a Score Test

Pearson's $\chi^2$ is, formally, a **score test** for the multinomial model. The G-statistic is a **likelihood-ratio test**. More generally, **Wilks' theorem** (1938) says that for nested models, $-2\ln\Lambda$ (twice the log of the likelihood ratio) is asymptotically $\chi^2$ with df equal to the number of extra free parameters in the larger model. This is why chi-square reference distributions appear throughout biological modeling (for example, logistic regression deviance comparisons and model comparison in phylogenetics), even when the data are not arranged as contingency tables.

---

### Related and Extended Tests

#### McNemar's Test (Paired Binary Data)

When the same individuals are measured twice (or matched pairs are used), observations are **not independent**, so the ordinary test of independence is invalid. Layout:

|  | After: positive | After: negative |
| --- | --- | --- |
| **Before: positive** | $a$ | $b$ |
| **Before: negative** | $c$ | $d$ |

Only the **discordant pairs** ($b$ and $c$) carry information about change. Under $H_0$ (no change in the marginal proportion), $b$ and $c$ are expected to be equal:

$$\chi^2=\frac{(b-c)^2}{b+c},\qquad \text{df}=1$$

With a continuity correction: $\chi^2=\dfrac{(|b-c|-1)^2}{b+c}$.

**Example (hypothetical data for teaching)**

In 100 patients, 25 had a symptom before treatment but not after ($b=25$), and 10 lacked the symptom before but had it after ($c=10$).

- Uncorrected: $\chi^2=(25-10)^2/35=6.43$, $p\approx0.011$.
- Corrected: $\chi^2=(15-1)^2/35=5.60$, $p\approx0.018$.
- An exact version uses a binomial test of $b$ out of $b+c$ with probability 0.5, preferable when $b+c$ is small (a common guideline is below about 25).

#### Cochran–Mantel–Haenszel (CMH) Test

Tests association between two binary variables while controlling for a stratifying variable (site, family, batch, age group), using $K$ strata, each a 2×2 table. For stratum $k$ with counts $a_k$, row totals $n_{1k},n_{2k}$, column totals $m_{1k},m_{2k}$, and total $N_k$:

$$\chi^2_{\text{CMH}}=\frac{\left[\sum_k\left(a_k-E(a_k)\right)\right]^2}{\sum_k \text{Var}(a_k)},\qquad E(a_k)=\frac{n_{1k}m_{1k}}{N_k},\quad \text{Var}(a_k)=\frac{n_{1k}n_{2k}m_{1k}m_{2k}}{N_k^2(N_k-1)}$$

with df $=1$. The associated **Mantel–Haenszel common odds ratio** summarizes the association across strata.

- It guards against **Simpson's paradox**, in which an association visible in pooled data reverses or vanishes within strata because of a confounding variable.
- It assumes the odds ratio is roughly the same in every stratum; if the odds ratios differ strongly, a single pooled summary is misleading and heterogeneity should be tested and reported.

#### Cochran–Armitage Test for Trend

For a $2\times c$ table with **ordered** columns (for example, dose levels, or genotype coded 0, 1, 2 copies of a risk allele), the 1-df trend test is more powerful than the $(c-1)$-df independence test when there is a monotonic pattern. With scores $t_i$ for group $i$, $r_i$ events among $n_i$ individuals, $R=\sum r_i$, and $N=\sum n_i$:

$$\chi^2_{\text{trend}}=\frac{N\left[N\sum_i t_ir_i-R\sum_i t_in_i\right]^2}{R\,(N-R)\left[N\sum_i t_i^2n_i-\left(\sum_i t_in_i\right)^2\right]},\qquad \text{df}=1$$

The scores must be chosen on biological grounds before analysis, and results can depend on the scoring.

#### Case-Control Genetic Association Tests

| Test | Layout | df | Notes |
| --- | --- | --- | --- |
| **Allelic test** | 2×2 table of allele counts ($2N$ alleles) | 1 | Treats the two alleles of a person as independent, which relies on Hardy–Weinberg proportions in cases and controls; deviations can inflate false positives |
| **Genotypic test** | 2×3 table of genotypes | 2 | Makes no assumption about the mode of inheritance, but has less power for additive effects |
| **Trend test (additive model)** | Cochran–Armitage with scores 0, 1, 2 | 1 | Robust to Hardy–Weinberg departure and powerful for additive effects |

When many variants are tested (as in genome-wide scans), the multiple-testing burden requires an adjusted significance threshold, and population stratification can produce spurious associations that require control.

#### Chi-Square Test for a Variance

For a sample of size $n$ from a **normal** population, to test $H_0:\sigma^2=\sigma_0^2$:

$$\chi^2=\frac{(n-1)s^2}{\sigma_0^2},\qquad \text{df}=n-1$$

A $(1-\alpha)$ confidence interval for $\sigma^2$ is $\left(\dfrac{(n-1)s^2}{\chi^2_{\alpha/2}},\ \dfrac{(n-1)s^2}{\chi^2_{1-\alpha/2}}\right)$ using upper-tail critical values.

**Example (hypothetical data for teaching).** With $n=20$, $s^2=4.0$, and $\sigma_0^2=2.5$, $\chi^2=19\times4.0/2.5=30.4$. For the one-sided alternative $\sigma^2>2.5$, the critical value (df = 19, $\alpha=0.05$) is 30.144, so the result is just significant ($p\approx0.047$). This test is **very sensitive to departures from normality**, so it should be used with caution on real biological data.

---

### Effect Size, Power, and Sample Size

#### Effect-Size Measures

A significant $p$-value with a large $N$ can reflect a trivially small effect, and a non-significant result with a small $N$ can hide a large one. Report an effect size.

| Measure | Formula | Use |
| --- | --- | --- |
| **Cohen's $w$** | $w=\sqrt{\sum_i\dfrac{(p_{1i}-p_{0i})^2}{p_{0i}}}=\sqrt{\chi^2/N}$ | Goodness-of-fit and general tables |
| **Phi ($\phi$)** | $\sqrt{\chi^2/N}$ (signed by $ad-bc$) | 2×2 tables |
| **Cramér's $V$** | $\sqrt{\dfrac{\chi^2}{N\cdot\min(r-1,\,c-1)}}$ | $r\times c$ tables; ranges from 0 to 1 |
| **Odds ratio** | $\dfrac{ad}{bc}$ | 2×2 tables; interpretable and has a confidence interval |
| **Relative risk** | $\dfrac{a/(a+b)}{c/(c+d)}$ | 2×2 tables in cohort or experimental designs where risks are estimable |

Cohen's conventional benchmarks for $w$ (and for $\phi$ and $V$ when $\min(r-1,c-1)=1$) are about 0.1 (small), 0.3 (medium), and 0.5 (large). For $V$ with more categories the corresponding benchmarks are smaller (roughly 0.07, 0.21, 0.35 when $\min(r-1,c-1)=2$). These are generic conventions, not biological standards, and the biological importance of an effect should be judged in context.

#### Power and Sample Size

Under a specific alternative, the chi-square statistic follows a **noncentral chi-square distribution** with the same df and noncentrality parameter

$$\lambda=N\,w^2$$

Power is the probability that a noncentral $\chi^2_{\text{df}}(\lambda)$ variable exceeds the central critical value. The required sample size is

$$N=\frac{\lambda}{w^2}$$

where $\lambda$ is the noncentrality needed for the desired power. Values of $\lambda$ for $\alpha=0.05$ and 80% power (from Cohen's tables):

| df | 1 | 2 | 3 | 4 | 5 |
| --- | --- | --- | --- | --- | --- |
| $\lambda$ (power 0.80) | 7.85 | 9.64 | 10.90 | 11.94 | 12.83 |

**Example: sample size for a Mendelian ratio**

How many offspring are needed to detect (with 80% power, $\alpha=0.05$) that the true proportion of the dominant phenotype is 0.70 rather than 0.75?

$$w^2=\frac{(0.70-0.75)^2}{0.75}+\frac{(0.30-0.25)^2}{0.25}=0.003333+0.010000=0.013333,\quad w\approx0.115$$



$$N=\frac{7.85}{0.013333}\approx589$$

**Conclusion.** About 589 offspring are required, which shows that classic Mendelian sample sizes in the thousands could detect small deviations, whereas a cross with 50 offspring could not. Failing to reject a 3:1 ratio with $N=50$ says little about whether the ratio is truly 3:1.

---

### Post Hoc Testing and Multiple Comparisons

- **Several tables or many cells:** if $m$ independent tests are run at level $\alpha$ with all null hypotheses true, the probability of at least one false positive is $1-(1-\alpha)^m$ (for $m=20$ and $\alpha=0.05$, about 0.64). Controlling the family-wise error rate (Bonferroni: use $\alpha/m$) or the false discovery rate (Benjamini–Hochberg) is needed when many tests are run, as in genetic association scans.
- **Follow-up of a significant $r\times c$ table:** pairwise 2×2 comparisons or residual analysis should be adjusted for the number of comparisons made.
- **Pre-specification:** choose categories, comparisons, and scoring before examining the data. Choosing the grouping that yields the smallest $p$-value inflates false positives.

---

### Implementation

Software defaults differ across packages and versions, so check the documentation of the version in use.

#### R

```r
# Goodness-of-fit: Mendel 3:1 (no estimated parameters)
obs <- c(round = 5474, wrinkled = 1850)
chisq.test(obs, p = c(3, 1) / 4)
# X-squared = 0.26288, df = 1, p-value = 0.6081

# Goodness-of-fit with an estimated parameter (Hardy-Weinberg): compute df by hand
g   <- c(MM = 298, MN = 489, NN = 213)
n   <- sum(g)
p   <- (2 * g["MM"] + g["MN"]) / (2 * n)
exp <- n * c(p^2, 2 * p * (1 - p), (1 - p)^2)
stat <- sum((g - exp)^2 / exp)
pchisq(stat, df = 1, lower.tail = FALSE)   # df = 3 - 1 - 1; about 0.638

# Independence test, 2x2 (rows exposed / unexposed)
tab <- matrix(c(30, 70, 15, 85), nrow = 2, byrow = TRUE,
              dimnames = list(c("Exposed", "Unexposed"), c("Malformed", "Normal")))
chisq.test(tab, correct = FALSE)   # X-squared = 6.4516, df = 1, p = 0.01109
chisq.test(tab)                    # Yates by default for 2x2: 5.6201, p = 0.01776
chisq.test(tab)$expected           # check expected counts
chisq.test(tab)$stdres             # adjusted standardized residuals

# Exact and simulated alternatives
fisher.test(matrix(c(3, 1, 1, 3), nrow = 2, byrow = TRUE))   # two-sided p = 0.4857
chisq.test(tab, simulate.p.value = TRUE, B = 10000)

# Related tests
mcnemar.test(matrix(c(65, 25, 10, 0), nrow = 2, byrow = TRUE), correct = FALSE)  # b = 25, c = 10
# mantelhaen.test(array_of_2x2_tables)
# prop.trend.test(x = events, n = totals, score = c(0, 1, 2))
```

#### Python

```python
import numpy as np
from scipy import stats

# Goodness-of-fit: Mendel 3:1
obs = np.array([5474, 1850])
exp = obs.sum() * np.array([0.75, 0.25])
stat, p = stats.chisquare(obs, f_exp=exp)          # 0.2629, p = 0.6081

# Goodness-of-fit with an estimated parameter: ddof adjusts the df
g = np.array([298, 489, 213])
n = g.sum()
p_hat = (2 * g[0] + g[1]) / (2 * n)
exp_hw = n * np.array([p_hat**2, 2 * p_hat * (1 - p_hat), (1 - p_hat) ** 2])
stat, p = stats.chisquare(g, f_exp=exp_hw, ddof=1)  # df = k - 1 - ddof = 1; p about 0.638

# Likelihood-ratio (G) statistic
G, pG = stats.power_divergence(obs, f_exp=exp, lambda_="log-likelihood")  # about 0.262

# Independence test, 2x2
tab = np.array([[30, 70], [15, 85]])
chi2, p, dof, expected = stats.chi2_contingency(tab, correction=False)  # 6.4516, 0.01109, 1
chi2y, py, _, _ = stats.chi2_contingency(tab, correction=True)          # 5.6201, 0.01776
V = stats.contingency.association(tab, method="cramer", correction=False)  # about 0.18

# Exact test
odds_ratio, p_fisher = stats.fisher_exact([[3, 1], [1, 3]])   # p = 0.4857 (the odds ratio returned is the sample OR)

# Monte Carlo goodness-of-fit p-value
rng = np.random.default_rng(1)
sims = rng.multinomial(obs.sum(), [0.75, 0.25], size=100_000)
sim_stat = ((sims - exp) ** 2 / exp).sum(axis=1)
obs_stat = ((obs - exp) ** 2 / exp).sum()
p_mc = (np.sum(sim_stat >= obs_stat - 1e-12) + 1) / (len(sim_stat) + 1)

# McNemar test (statsmodels)
# from statsmodels.stats.contingency_tables import mcnemar
# mcnemar(np.array([[65, 25], [10, 0]]), exact=False, correction=False)
```

Note on usage: in `scipy.stats.chi2_contingency`, the continuity correction is applied by default only when df = 1; in R's `chisq.test`, it is applied by default for 2×2 tables. `scipy.stats.chisquare` assumes df $=k-1$ unless `ddof` is given.

---

### Reporting Results

A complete report includes the test used, the statistic with df and sample size, the $p$-value, an effect size with interval where possible, and the counts or proportions themselves.

| Element | Example |
| --- | --- |
| Goodness-of-fit | "Seed shape did not depart from a 3:1 ratio, $\chi^2(1,N=7324)=0.26$, $p=0.61$." |
| Independence | "Malformation was associated with exposure, $\chi^2(1,N=200)=6.45$, $p=0.011$, $\phi=0.18$; OR $=2.43$ (95% CI 1.21 to 4.87)." |
| Method details | State the correction (or none), whether an exact or simulated test was used, and how expected counts were checked |
| Non-significant results | Report the effect size and its uncertainty, not just "no difference" |
| Table | Provide the raw counts so readers can recompute |

---

### Common Pitfalls and Misconceptions

| Misconception or error | Correction |
| --- | --- |
| Using percentages or proportions in place of counts | Always use raw counts; the total $N$ determines the evidence |
| Treating a non-significant result as proof of $H_0$ | Failing to reject only means the data are consistent with $H_0$; check power and effect size |
| Using df $=k-1$ when parameters were estimated | Subtract one df per estimated parameter (for Hardy–Weinberg with an estimated allele frequency, df = 1) |
| Pseudoreplication | Treating 10 cells from each of 3 mice as 30 independent observations; the independent unit is the mouse |
| Applying the independence test to paired data | Use McNemar's test (or a stratified or matched analysis) |
| Ignoring small expected counts | Use Fisher's exact test, Monte Carlo, or a prior biologically justified merger of categories |
| Merging categories after seeing the data | This can create or conceal significance; define categories in advance |
| Interpreting a significant association as causation | Association does not establish cause; design and confounding matter |
| Pooling across strata | Can produce Simpson's paradox; use CMH or a stratified analysis |
| Reading the statistic's size as effect size | $\chi^2$ grows with $N$; report $\phi$, $V$, $w$, or odds ratios |
| Using chi-square for continuous data | Use methods designed for measurements; binning loses information |
| Choosing one-sided or grouping rules after looking at the data | Fix the analysis plan in advance |
| Expecting exact numbers from a Monte Carlo test each run | Simulated $p$-values vary; use many replicates and set a seed |
| Applying the variance test to non-normal data | It is very sensitive to non-normality |
| Confusing lower-tail results | Very small $\chi^2$ values indicate unusually close fit, which may warrant data-quality checks |
| Testing many cells or SNPs without adjustment | Control the family-wise error rate or false discovery rate |

---

### Quality Checklist

**Before running the test:**

- [ ] Data are counts of independent individuals in mutually exclusive categories
- [ ] The correct test is chosen (goodness-of-fit, independence, homogeneity, paired, stratified, trend)
- [ ] Hypotheses, categories, and expected proportions are fixed before examining data
- [ ] Parameters estimated from the data are counted when computing df
- [ ] Expected counts have been checked and a remedy chosen if needed
- [ ] The experimental unit is identified, and pseudoreplication is avoided
- [ ] Sample size or power was considered in advance

**When reporting:**

- [ ] Statistic, df, $N$, and exact $p$-value are given
- [ ] Effect size (and interval where possible) is reported
- [ ] The continuity correction, exact, or simulated method is stated
- [ ] Residuals or odds ratios identify which cells drive the result
- [ ] Multiple testing is addressed
- [ ] Conclusions distinguish statistical significance, biological importance, and causation

---

### Checkpoint B: Verify Understanding

1. A hatchery records 58 male and 42 female chicks from 100 hatchlings. Test whether the sex ratio differs from 1:1. (Use $\alpha=0.05$.)
2. A researcher fits Hardy–Weinberg proportions to a locus with three genotype classes, estimating the allele frequency from the data. What is the df, and why?
3. In a $4\times3$ table, what is the df? What does the expected count in a cell equal?
4. A study measures the same 60 patients' infection status before and after treatment, and the researcher enters the data in an ordinary 2×2 table of before versus after. What is wrong?
5. All four expected counts in a 2×2 table are 2.5. What should be used instead of the standard chi-square test?
6. With $N=20{,}000$, an association has $\chi^2=10.9$ (df = 1). Is it statistically significant? Is it likely to be biologically important?
7. An investigator counts 10 seeds from each of 3 pods per treatment (two treatments) and enters all 60 seeds into a chi-square test as independent observations. What is the problem?
8. A $\chi^2$ test with df = 2 gives a statistic of 4.2. Using $p=e^{-\chi^2/2}$, what is the $p$-value?

**Answers**

1. $E=50$ and $50$. $\chi^2=\dfrac{(58-50)^2}{50}+\dfrac{(42-50)^2}{50}=1.28+1.28=2.56$, df = 1, $p\approx0.110$. This is below the critical value of 3.841, so there is no evidence the sex ratio differs from 1:1 (but with $N=100$ the test has limited power).
2. df $=3-1-1=1$: three classes, one constraint (counts sum to $N$), and one estimated parameter (the allele frequency).
3. df $=(4-1)(3-1)=6$. The expected count is (row total × column total)/grand total.
4. The observations are paired (the same patients twice), so the independence assumption fails. McNemar's test using the discordant pairs should be used.
5. Fisher's exact test (or a Monte Carlo $p$-value), because the expected counts are below the usual adequacy thresholds.
6. $\chi^2=10.9>10.828$, so $p<0.001$: statistically significant. The effect size is $\phi=\sqrt{10.9/20000}\approx0.023$, which is very small. Whether it is biologically important depends on context, but the statistical significance reflects mainly the large sample size.
7. Seeds within a pod are not independent (pods are the experimental unit, so $n=3$ per treatment). The analysis should account for the pod structure (for example, a model with pod as a random effect, or analyzing pod-level proportions).
8. $p=e^{-4.2/2}=e^{-2.1}\approx0.122$; not significant at $\alpha=0.05$ (critical value 5.991).

---

**Key Points**

- Chi-square tests compare **observed counts** with the counts expected under a null hypothesis, using $\chi^2=\sum(O-E)^2/E$, and compare the result with a chi-square distribution whose df depends on the design.
- **Goodness-of-fit** tests one variable against a theoretical distribution (df $=k-1-m$). **Independence/homogeneity** tests use $E_{ij}=R_iC_j/N$ and df $=(r-1)(c-1)$.
- The $p$-value from the chi-square distribution is an **asymptotic approximation**. With small expected counts use Fisher's exact test, a Monte Carlo $p$-value, or well-justified category merging.
- Observations must be independent counts. Paired data call for McNemar's test, stratified data for CMH, and ordered categories for a trend test.
- Report an **effect size** (odds ratio, $\phi$, Cramér's $V$, Cohen's $w$) and use residuals to see which cells drive a significant result.
- A non-significant result is not proof of $H_0$, and statistical significance is not biological importance or causation.
- Power for chi-square tests is governed by the noncentrality parameter $\lambda=Nw^2$, which makes sample-size planning straightforward.

**Conclusion**

The chi-square family converts a comparison between observed and expected counts into a single standardized number that can be judged against a known distribution. This makes it a standard tool for testing Mendelian ratios and Hardy–Weinberg proportions, for detecting associations between categorical traits and exposures, and for diagnosing spatial pattern. Sound use depends on independent observations, adequate expected counts, correct degrees of freedom, hypotheses fixed in advance, and an effect size that places the $p$-value in a biological context.

**Related Topics**

- Fisher's exact test and exact conditional inference
- Odds ratios, relative risk, and logistic regression for categorical outcomes
- Log-linear models for multi-way contingency tables
- Likelihood-ratio, score, and Wald tests
- Multiple testing correction: Bonferroni, Holm, and Benjamini–Hochberg
- Power analysis and sample-size planning for categorical data
- Hardy–Weinberg testing, linkage analysis, and genetic association studies
- Spatial pattern analysis and species-distribution tests in ecology
- Mixed-effects models for clustered or repeated categorical data
- Nonparametric alternatives for ordinal and continuous data
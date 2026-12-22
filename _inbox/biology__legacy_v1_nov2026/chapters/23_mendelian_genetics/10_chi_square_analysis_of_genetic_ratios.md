## Chi Square Analysis of Genetic Ratios

### Prerequisites

Check that you can explain each term below before continuing. Each is used throughout this topic.

| Term | Working definition |
| --- | --- |
| **Allele** | One specific version of a gene (for example, yellow-seed vs. green-seed). |
| **Genotype / Phenotype** | The combination of alleles an individual carries / the observable trait that results. |
| **Dominant / Recessive** | A dominant allele determines the phenotype in a heterozygote; a recessive allele is masked in a heterozygote. |
| **Monohybrid / Dihybrid cross** | A cross that tracks one gene / two genes at the same time. |
| **Expected ratio** | The phenotypic ratio predicted by a genetic model (for example, 3:1 for $Pp \times Pp$ under complete dominance, or 9:3:3:1 for an independently assorting dihybrid cross). |
| **Test cross** | A cross of an individual of unknown genotype with a homozygous recessive individual (expected 1:1 or 1:1:1:1 if the unknown parent is heterozygous). |
| **Probability** | The chance of an event, from 0 to 1; probabilities of independent events multiply. |
| **Hypothesis** | A testable explanation, here a genetic model that predicts a specific ratio. |
| **Sampling variation** | The random scatter of observed counts around expected counts, even when the model is correct. |
| **Count vs. percentage** | A count is the actual number of individuals in a class; chi-square must be computed from counts. |

We need these first because chi-square analysis asks one question: given a genetic model that predicts a ratio, are the observed counts close enough to the predicted counts that the difference could reasonably be due to chance?

---

### Concrete Starting Point: Flipping a Coin 100 Times

A fair coin is predicted to give 50 heads and 50 tails in 100 flips. Real flips almost never give exactly 50:50.

| Result of 100 flips | Does it make you doubt the coin is fair? |
| --- | --- |
| 52 heads, 48 tails | No, this is a typical chance deviation. |
| 58 heads, 42 tails | Slightly suspicious, but still plausible. |
| 75 heads, 25 tails | Yes, chance alone is a poor explanation. |

You judged each result by asking how large the gap between observed and expected was, relative to what chance typically produces. Chi-square turns that intuition into a number and a decision rule.

In this analogy:

- The **fair-coin claim** corresponds to the **genetic hypothesis** (for example, a 3:1 ratio).
- The **flip results** correspond to the **observed offspring counts**.
- The **doubt** you felt corresponds to the **chi-square value** and its associated probability.

The analogy has a limit. A coin has only two outcomes and one obvious prediction, whereas genetic experiments can have many phenotype classes, so we need a method that scales with the number of classes (this is what degrees of freedom handle).

---

### The Purpose of the Test

Genetic ratios are **statistical predictions**. Mendel's 3:1 means that each offspring has a $\frac{3}{4}$ chance of showing the dominant phenotype, not that every sample of 4 contains exactly 3. The chi-square ($\chi^2$) **goodness-of-fit test** decides whether the difference between observed and expected counts is small enough to attribute to chance.

| Question the test answers | Question it does not answer |
| --- | --- |
| Are the data **consistent** with the hypothesized ratio? | Is the hypothesis **true**? |
| Could the deviation plausibly be **chance**? | Why did a deviation occur (linkage, lethality, epistasis, bias)? |
| Should I **reject** the hypothesis? | Which alternative hypothesis is correct? |

> **Historical note.** The chi-square test was developed by Karl Pearson in 1900. Mendel's 1866 paper predates it, so he did not use it. Later statistical re-analyses of Mendel's data (notably by R. A. Fisher in 1936) concluded that his results are, overall, closer to expectation than chance alone would usually produce. The explanation of this finding has been debated for decades, and any single explanation should be treated as [Unverified].

---

### The Chi-Square Formula

$$\chi^2 = \sum \frac{(O - E)^2}{E}$$

| Symbol | Meaning |
| --- | --- |
| $O$ | **Observed** count in a phenotypic class |
| $E$ | **Expected** count in that class under the hypothesis |
| $\sum$ | Sum over all classes |

#### Why the Formula Has This Shape

| Part | Reason |
| --- | --- |
| $O - E$ | Measures the size of the deviation in each class. |
| $(O - E)^2$ | Squaring prevents positive and negative deviations from cancelling and penalizes large deviations more heavily. |
| Dividing by $E$ | A deviation of 10 matters more when $E = 20$ than when $E = 2000$; dividing scales the deviation to the class size. |
| $\sum$ | Combines all classes into one overall measure of fit. |

A larger $\chi^2$ means a poorer fit. If observed equals expected in every class, $\chi^2 = 0$.

---

### Visual Overview

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 440" role="img" aria-label="Chi-square distribution with the critical value and rejection region">
<rect x="0" y="0" width="760" height="440" fill="#ffffff" />
<text x="380" y="26" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#222222">Chi-Square Decision Rule, df = 3 (svg_diagram)</text>
<line x1="80" y1="320" x2="700" y2="320" stroke="#444444" stroke-width="2" />
<line x1="80" y1="320" x2="80" y2="60" stroke="#444444" stroke-width="2" />
<path d="M 80 320 C 120 150, 160 95, 210 92 C 270 90, 330 190, 400 255 C 460 300, 560 315, 700 319 L 700 320 Z" fill="#e3f2fd" stroke="none" />
<path d="M 520 308 C 580 316, 640 319, 700 319 L 700 320 L 520 320 Z" fill="#ef9a9a" stroke="none" />
<path d="M 80 320 C 120 150, 160 95, 210 92 C 270 90, 330 190, 400 255 C 460 300, 560 315, 700 319" fill="none" stroke="#0d3c73" stroke-width="2.5" />
<line x1="520" y1="320" x2="520" y2="150" stroke="#b71c1c" stroke-width="2" stroke-dasharray="6,4" />
<text x="520" y="140" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#b71c1c">critical value 7.815</text>
<text x="520" y="156" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#b71c1c">(p = 0.05)</text>
<line x1="190" y1="320" x2="190" y2="200" stroke="#2e7d32" stroke-width="2" />
<text x="190" y="190" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#2e7d32">example: 0.47</text>

<text x="300" y="345" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="`#222222`">Fail to reject the hypothesis (data consistent with chance)</text>

<text x="610" y="345" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="`#222222`">Reject</text>

<text x="390" y="372" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="`#222222`">Chi-square value (larger = worse fit)</text>

<text x="380" y="405" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="`#444444`">Schematic only: curve shape is illustrative. Red area = the 5% of chance outcomes that give chi-square above the critical value.</text>

<text x="380" y="424" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="`#444444`">If the calculated chi-square is below the critical value, the null hypothesis is not rejected.</text>

</svg>

**Key Points**

- The chi-square distribution describes how $\chi^2$ values scatter when the hypothesis is true and only chance operates.
- The **critical value** marks the boundary of the 5% most extreme chance outcomes.
- A calculated $\chi^2$ below the critical value means the data are consistent with the hypothesis; above it, the hypothesis is rejected.

---

### Hypotheses and the Logic of Testing

#### The Null Hypothesis

The **null hypothesis** ($H_0$) states that **there is no real difference** between observed and expected counts: any deviation is due to chance, and the genetic model fits.

| Experiment | Null hypothesis ($H_0$) |
| --- | --- |
| $Pp \times Pp$, complete dominance | The offspring follow a 3:1 phenotypic ratio. |
| $RrYy \times RrYy$ | The offspring follow a 9:3:3:1 ratio (independent assortment, complete dominance). |
| $Pp \times pp$ or any 1:1 test cross | The offspring follow a 1:1 ratio. |
| $AaBb \times aabb$ | The offspring follow a 1:1:1:1 ratio (independent assortment). |

#### The Alternative Hypothesis

The **alternative hypothesis** ($H_1$) states that the data do **not** fit the model (the deviation is real). It does not specify which alternative is correct.

#### Decision Outcomes

| Result | Decision | Meaning |
| --- | --- | --- |
| $\chi^2 <$ critical value ($p > 0.05$) | **Fail to reject** $H_0$ | Deviation is plausibly due to chance; data are consistent with the model. |
| $\chi^2 \geq$ critical value ($p \leq 0.05$) | **Reject** $H_0$ | Deviation is unlikely to be chance alone; the model is questionable. |

"Fail to reject" is not the same as "accept" or "prove." A consistent result shows only that the data do not contradict the model.

#### The Meaning of the Significance Level

The **significance level** $\alpha = 0.05$ is a convention. It means that if the null hypothesis is true, about 5% of experiments will give $\chi^2$ values large enough to reject it by chance alone (a **Type I error**).

| Error type | Description |
| --- | --- |
| **Type I error** | Rejecting a true hypothesis (probability $= \alpha$) |
| **Type II error** | Failing to reject a false hypothesis (more likely with small samples) |

Other thresholds ($\alpha = 0.01$ or $0.001$) are used when a false rejection is more costly.

---

### Degrees of Freedom

$$df = (\text{number of phenotypic classes}) - 1$$

The reason for subtracting 1 is that the total number of offspring is fixed. Once all but one class counts are known, the last is determined, so only $k - 1$ of the $k$ classes are free to vary.

| Experiment | Classes ($k$) | $df$ |
| --- | --- | --- |
| Monohybrid, 3:1 (2 phenotypes) | 2 | 1 |
| Incomplete dominance, 1:2:1 (3 phenotypes) | 3 | 2 |
| Dihybrid, 9:3:3:1 | 4 | 3 |
| Trihybrid, 27:9:9:9:3:3:3:1 | 8 | 7 |
| Test cross, 1:1:1:1 | 4 | 3 |

**Common error.** The degrees of freedom count **phenotypic classes**, not the number of individuals, not the number of genes, and not the number of boxes in a Punnett square.

---

### Critical Values

Critical values depend on $df$ and on the chosen significance level.

| $df$ | $p = 0.10$ | $p = 0.05$ | $p = 0.01$ | $p = 0.001$ |
| --- | --- | --- | --- | --- |
| 1 | 2.706 | 3.841 | 6.635 | 10.828 |
| 2 | 4.605 | 5.991 | 9.210 | 13.816 |
| 3 | 6.251 | 7.815 | 11.345 | 16.266 |
| 4 | 7.779 | 9.488 | 13.277 | 18.467 |
| 5 | 9.236 | 11.070 | 15.086 | 20.515 |
| 6 | 10.645 | 12.592 | 16.812 | 22.458 |
| 7 | 12.017 | 14.067 | 18.475 | 24.322 |

The critical value grows with $df$ because more classes allow more total scatter by chance.

---

### Step-by-Step Procedure

1. **State the null hypothesis** and the expected ratio.
2. **Record observed counts** ($O$) for each phenotypic class.
3. **Compute expected counts** ($E$):

$$E_i = N \times (\text{expected fraction of class } i)$$

where $N$ is the total number of offspring counted.

4. **Calculate** $\frac{(O - E)^2}{E}$ for each class.
5. **Sum** the values to obtain $\chi^2$.
6. **Find** $df = k - 1$.
7. **Compare** $\chi^2$ with the critical value at $p = 0.05$ (or find the $p$-value).
8. **Decide** whether to reject $H_0$, and **interpret** the result biologically.

```mermaid
flowchart TD
    A["1. State H0 and the expected ratio"] --> B["2. Record observed counts O"]
    B --> C["3. Compute expected counts E = N x expected fraction"]
    C --> D["4. Calculate (O - E)^2 / E for each class"]
    D --> E["5. Sum to get chi-square"]
    E --> F["6. df = classes - 1"]
    F --> G["7. Compare with critical value at p = 0.05"]
    G --> H{"chi-square below<br/>critical value?"}
    H -->|"Yes"| I["Fail to reject H0:<br/>data consistent with the ratio"]
    H -->|"No"| J["Reject H0:<br/>look for an alternative explanation"]
```

---

### Worked Example 1: Monohybrid Cross (3:1)

A $Pp \times Pp$ cross yields 705 purple and 224 white offspring (total $N = 929$).

**Step 1: Hypothesis.** $H_0$: the offspring follow a 3:1 ratio.

**Step 2: Expected counts.**

$$E_{\text{purple}} = 929 \times \frac{3}{4} = 696.75 \qquad E_{\text{white}} = 929 \times \frac{1}{4} = 232.25$$

**Step 3: Calculation.**

| Class | $O$ | $E$ | $O - E$ | $(O-E)^2$ | $(O-E)^2/E$ |
| --- | --- | --- | --- | --- | --- |
| Purple | 705 | 696.75 | 8.25 | 68.06 | 0.0977 |
| White | 224 | 232.25 | -8.25 | 68.06 | 0.2931 |
| **Sum** | 929 | 929 |  |  | **0.391** |

**Step 4: Decision.** $df = 2 - 1 = 1$; critical value at $p = 0.05$ is $3.841$. Since $0.391 < 3.841$, we fail to reject $H_0$. The data are consistent with a 3:1 ratio.

**Check.** Observed and expected totals must be equal (929 and 929). If they differ, an arithmetic error has occurred.

---

### Worked Example 2: Dihybrid Cross (9:3:3:1)

A cross of $RrYy \times RrYy$ yields 556 offspring.

| Class | $O$ | Expected fraction | $E$ | $(O-E)^2/E$ |
| --- | --- | --- | --- | --- |
| Round yellow | 315 | $\frac{9}{16}$ | 312.75 | 0.0162 |
| Round green | 108 | $\frac{3}{16}$ | 104.25 | 0.1349 |
| Wrinkled yellow | 101 | $\frac{3}{16}$ | 104.25 | 0.1013 |
| Wrinkled green | 32 | $\frac{1}{16}$ | 34.75 | 0.2176 |
| **Sum** | 556 |  | 556 | **0.470** |

$df = 4 - 1 = 3$; critical value $= 7.815$. Since $0.470 < 7.815$, we fail to reject $H_0$. The data are consistent with independent assortment and complete dominance.

---

### Worked Example 3: Test Cross Rejecting a Hypothesis

A testcross $AaBb \times aabb$ gives 1000 offspring. Under independent assortment the expected ratio is 1:1:1:1.

| Class | $O$ | $E$ | $(O-E)^2/E$ |
| --- | --- | --- | --- |
| $AB$ | 420 | 250 | 115.6 |
| $ab$ | 410 | 250 | 102.4 |
| $Ab$ | 90 | 250 | 102.4 |
| $aB$ | 80 | 250 | 115.6 |
| **Sum** | 1000 | 1000 | **436.0** |

$df = 3$; critical value $= 7.815$. Since $436.0 \gg 7.815$, we **reject** $H_0$. The genes do not assort independently.

**Biological follow-up.** The two large classes are parental types and the two small classes are recombinants, which suggests linkage. The recombination frequency is:

$$RF = \frac{90 + 80}{1000} \times 100\% = 17\%$$

Chi-square detected that something other than chance was operating; the pattern of the deviation, interpreted with genetics, indicated linkage. The test itself does not name the cause.

---

### Worked Example 4: Incomplete Dominance (1:2:1)

Two pink snapdragons ($C^RC^W \times C^RC^W$) produce 200 offspring: 42 red, 108 pink, 50 white.

| Class | $O$ | Expected fraction | $E$ | $(O-E)^2/E$ |
| --- | --- | --- | --- | --- |
| Red | 42 | $\frac{1}{4}$ | 50 | $\frac{64}{50} = 1.28$ |
| Pink | 108 | $\frac{2}{4}$ | 100 | $\frac{64}{100} = 0.64$ |
| White | 50 | $\frac{1}{4}$ | 50 | $\frac{0}{50} = 0$ |
| **Sum** | 200 |  | 200 | **1.92** |

$df = 3 - 1 = 2$; critical value $= 5.991$. Since $1.92 < 5.991$, we fail to reject a 1:2:1 ratio.

---

### Worked Example 5: Comparing Two Competing Hypotheses

Chi-square can be run against **each** candidate model, and the model with an acceptable fit is retained. A $RrYy \times RrYy$ cross gives 160 offspring: 86 round yellow, 33 round green, 31 wrinkled yellow, 10 wrinkled green.

**Test A: independent assortment (9:3:3:1).**

| Class | $O$ | $E$ | $(O-E)^2/E$ |
| --- | --- | --- | --- |
| Round yellow | 86 | 90 | 0.178 |
| Round green | 33 | 30 | 0.300 |
| Wrinkled yellow | 31 | 30 | 0.033 |
| Wrinkled green | 10 | 10 | 0.000 |
| **Sum** | 160 | 160 | **0.511** |

With $df = 3$ and critical value $7.815$: fail to reject.

**Test B: an alternative ratio (for example, dependent assortment would predict only two phenotypes, 3 round yellow : 1 wrinkled green).** Observing 33 round green and 31 wrinkled yellow offspring contradicts this model, since those classes should be absent, so the model is rejected immediately without calculation.

The data are therefore consistent with 9:3:3:1 and inconsistent with the alternative. A consistent fit to one model does not prove it, but rejecting the competing model strengthens the conclusion.

---

### Worked Example 6: Detecting a Lethal Allele

Two yellow mice ($A^YA \times A^YA$) produce 87 live offspring: 60 yellow, 27 agouti. A researcher tests two hypotheses.

**Hypothesis 1: simple 3:1 ratio (no lethality).**

| Class | $O$ | $E$ | $(O-E)^2/E$ |
| --- | --- | --- | --- |
| Yellow | 60 | 65.25 | $\frac{27.56}{65.25} = 0.422$ |
| Agouti | 27 | 21.75 | $\frac{27.56}{21.75} = 1.267$ |
| **Sum** | 87 | 87 | **1.689** |

With $df = 1$ and critical value $3.841$: fail to reject 3:1. This sample cannot rule out 3:1.

**Hypothesis 2: 2:1 ratio (homozygous yellow lethal).**

| Class | $O$ | $E$ | $(O-E)^2/E$ |
| --- | --- | --- | --- |
| Yellow | 60 | 58 | $\frac{4}{58} = 0.069$ |
| Agouti | 27 | 29 | $\frac{4}{29} = 0.138$ |
| **Sum** | 87 | 87 | **0.207** |

This fits better ($0.207$ vs. $1.689$), but both models are statistically acceptable at this sample size. **Lesson:** a failure to reject a hypothesis does not exclude other hypotheses. A larger sample, or additional evidence such as the observation of dead embryos, is needed to distinguish them. This is an illustration of the principle of statistical power.

---

### Assumptions and Limitations

| Assumption or limit | Explanation |
| --- | --- |
| **Use raw counts** | Percentages or proportions give wrong $\chi^2$ values; the formula depends on sample size. |
| **Independent observations** | Each individual is counted once and each outcome does not influence another (siblings from one cross are acceptable as independent fertilization events). |
| **Mutually exclusive classes** | Each individual belongs to exactly one class. |
| **Expected counts large enough** | A common guideline is $E \geq 5$ in every class; with smaller $E$, the chi-square approximation is unreliable and exact methods or combined classes are used. |
| **Expected ratio set in advance** | The hypothesis must come from the genetic model, not be chosen after looking at the data. |
| **Random sample** | Counts should not be biased by selective survival, selective recording, or discarding unusual individuals. |
| **Fail to reject is not proof** | A good fit supports, but does not prove, the model. |
| **Sensitivity to sample size** | Very large samples can reject a model because of tiny, biologically trivial deviations; very small samples can fail to detect large deviations. |

#### Small Expected Counts

If an expected count is below about 5:

| Remedy | Description |
| --- | --- |
| **Combine classes** | Merge adjacent classes (and reduce $df$ accordingly) when biologically sensible. |
| **Increase sample size** | Collect more offspring. |
| **Exact test** | Use an exact binomial or multinomial test, which does not rely on the chi-square approximation. |
| **Yates' continuity correction (df = 1 only)** | Subtract 0.5 from each $|O - E|$ before squaring; it is used by some textbooks for 2-class cases, and its necessity is debated. |

$$\chi^2_{\text{Yates}} = \sum \frac{(|O - E| - 0.5)^2}{E}$$



---

### Interpreting the P-Value

The **$p$-value** is the probability of obtaining a $\chi^2$ value at least as large as the one observed, **assuming the null hypothesis is true**.

| $p$-value | Common interpretation |
| --- | --- |
| $p > 0.05$ | Deviation is consistent with chance; fail to reject $H_0$. |
| $0.01 < p \leq 0.05$ | Deviation is statistically significant at the 5% level; reject $H_0$. |
| $p \leq 0.01$ | Strong evidence against $H_0$. |
| $p \leq 0.001$ | Very strong evidence against $H_0$. |

#### What the P-Value Is Not

| Misreading | Correction |
| --- | --- |
| "$p = 0.30$ means there is a 30% chance the hypothesis is true." | It is the probability of data this extreme if the hypothesis is true, not the probability that the hypothesis is true. |
| "$p = 0.04$ means the deviation is large and biologically important." | Statistical significance is not biological importance; a large sample can make a tiny deviation significant. |
| "$p = 0.90$ proves the model." | A high $p$ means a good fit, not proof. |

#### Reading a Table Range

Because printed tables list only a few probabilities, a calculated value is often reported as a range. For the dihybrid example with $df = 3$ and $\chi^2 = 0.470$, the value lies below the $p = 0.10$ critical value (6.251), so $p > 0.10$. In fact, the exact $p$ is greater than 0.9. Software such as R, Python (SciPy), or a spreadsheet provides exact values.

---

### Chi-Square in Software

The calculation is easily automated. A minimal example in Python using the SciPy library:

```python
from scipy.stats import chisquare

observed = [315, 108, 101, 32]
total = sum(observed)
expected = [total * 9/16, total * 3/16, total * 3/16, total * 1/16]

stat, p = chisquare(f_obs=observed, f_exp=expected)
print(f"chi-square = {stat:.3f}, p = {p:.3f}")
```

**Output** (rounded; exact digits depend on the library version)



```
chi-square = 0.470, p = 0.925
```

The function computes $df = k - 1$ automatically and requires that observed and expected totals match.

---

### Extensions

#### Chi-Square Test for Independence (Contingency Table)

A related test, the **chi-square test of independence**, asks whether two categorical variables are associated, without a predetermined ratio. Expected counts come from the row and column totals:

$$E_{ij} = \frac{(\text{row } i \text{ total}) \times (\text{column } j \text{ total})}{N}, \qquad df = (r - 1)(c - 1)$$

Genetic use: testing whether two genes assort independently by comparing the observed $2 \times 2$ table of phenotypes with the table expected under independence, without assuming that each gene shows a specific segregation ratio.

**Worked Example.** An $F_2$ of 400 plants is classified for two traits.

|  | Trait B present | Trait B absent | Row total |
| --- | --- | --- | --- |
| **Trait A present** | 180 | 60 | 240 |
| **Trait A absent** | 100 | 60 | 160 |
| **Column total** | 280 | 120 | 400 |

Expected for the top-left cell: $\frac{240 \times 280}{400} = 168$. The expected table is:

|  | B present | B absent |
| --- | --- | --- |
| **A present** | 168 | 72 |
| **A absent** | 112 | 48 |

$$\chi^2 = \frac{(180-168)^2}{168} + \frac{(60-72)^2}{72} + \frac{(100-112)^2}{112} + \frac{(60-48)^2}{48} = 0.857 + 2.000 + 1.286 + 3.000 = 7.143$$

$df = (2-1)(2-1) = 1$; critical value $3.841$. Since $7.143 > 3.841$, the traits are not independent in this sample.

#### Heterogeneity Chi-Square

When data from several families or experiments are pooled, a **heterogeneity test** checks that the individual samples agree with each other before pooling. The procedure is:

| Step | Description |
| --- | --- |
| 1 | Compute $\chi^2$ for each sample separately against the hypothesis ($\chi^2_{\text{individual}}$). |
| 2 | Compute $\chi^2$ for the pooled data ($\chi^2_{\text{pooled}}$). |
| 3 | $\chi^2_{\text{heterogeneity}} = \sum \chi^2_{\text{individual}} - \chi^2_{\text{pooled}}$ |
| 4 | $df_{\text{heterogeneity}} = df_{\text{total}} - df_{\text{pooled}}$ |

A significant heterogeneity value indicates the samples disagree and should not be pooled.

#### Alternative Tests

| Test | When it is preferred |
| --- | --- |
| **Exact binomial test** | Two classes with small expected counts |
| **Fisher's exact test** | $2 \times 2$ tables with small counts |
| **G-test (likelihood ratio)** | An alternative to chi-square that is also used for goodness of fit |
| **Likelihood methods and LOD scores** | Linkage analysis in human pedigrees and mapping |

---

### Practical Interpretation Guide

When $\chi^2$ rejects a ratio, consider biological and procedural explanations before assuming the model is wrong.

| Possible cause | Typical signature |
| --- | --- |
| **Linkage** | Test cross shows excess parental classes, RF below 50% |
| **Gene interaction (epistasis)** | Classes merge into ratios such as 9:3:4, 12:3:1, 9:7, or 15:1 |
| **Incomplete dominance or codominance** | Heterozygous class distinct; ratio is 1:2:1 instead of 3:1 |
| **Lethal alleles** | One class is missing or reduced (for example, 2:1 instead of 3:1) |
| **Reduced viability or fertility of one genotype** | Deficit of one class, often recessives |
| **Incomplete penetrance** | Fewer dominant phenotypes than expected |
| **Sex linkage** | Different ratios in males and females |
| **Misclassification of phenotypes** | Observer bias or ambiguous phenotypes |
| **Non-random sampling** | Counts affected by selective recording or survival |
| **Wrong model** | Hypothesis does not fit the genetics of the trait |

#### Quick Rule for Reading Which Class Deviates

Inspect the individual $\frac{(O-E)^2}{E}$ terms. The class with the largest term contributes most to the total and often points to the source of the problem. A positive $O - E$ indicates an excess and a negative one a deficit.

---

### Worked Practice Problems

**Problem 1: Expected counts.** A $Tt \times Tt$ cross yields 240 offspring. What are the expected counts of tall and dwarf plants under complete dominance?

*Solution:* $E_{\text{tall}} = 240 \times \frac{3}{4} = 180$; $E_{\text{dwarf}} = 240 \times \frac{1}{4} = 60$.

**Problem 2: Monohybrid chi-square.** In the cross above the observed counts are 168 tall and 72 dwarf. Is the 3:1 hypothesis rejected at $p = 0.05$?

*Solution:*

$$\chi^2 = \frac{(168-180)^2}{180} + \frac{(72-60)^2}{60} = 0.800 + 2.400 = 3.200$$

With $df = 1$ and critical value $3.841$, $3.200 < 3.841$, so fail to reject. (The value is close to the threshold, so a larger sample would be informative.)

**Problem 3: Test cross.** A test cross gives 45 dominant and 25 recessive offspring. Test the 1:1 hypothesis.

*Solution:* $N = 70$, so $E = 35$ for each class.

$$\chi^2 = \frac{(45-35)^2}{35} + \frac{(25-35)^2}{35} = 2.857 + 2.857 = 5.714$$

With $df = 1$ and critical value $3.841$, $5.714 > 3.841$, so reject 1:1 (at $p = 0.05$, though not at $p = 0.01$, where the critical value is $6.635$).

**Problem 4: Dihybrid.** An $AaBb \times AaBb$ cross gives 320 offspring: 175 $A\_B\_$, 55 $A\_bb$, 60 $aaB\_$, 30 $aabb$. Test 9:3:3:1.

*Solution:* Expected: $180, 60, 60, 20$.

$$\chi^2 = \frac{(175-180)^2}{180} + \frac{(55-60)^2}{60} + \frac{(60-60)^2}{60} + \frac{(30-20)^2}{20} = 0.139 + 0.417 + 0 + 5.000 = 5.556$$

With $df = 3$ and critical value $7.815$, $5.556 < 7.815$: fail to reject. The $aabb$ class contributes most of the total, so it is the class to watch if the sample is enlarged.

**Problem 5: Degrees of freedom.** How many degrees of freedom apply to a trihybrid cross tested against 27:9:9:9:3:3:3:1?

*Solution:* 8 phenotypic classes, so $df = 7$.

**Problem 6: Using percentages (error identification).** A student reports 75% purple and 25% white from a sample of 40 and calculates $\chi^2$ using 75 and 25 as the observed values against expected 75 and 25. What is wrong?

*Solution:* The student used percentages and compared the data with itself. Chi-square requires raw counts: observed 30 and 10, expected $40 \times \frac{3}{4} = 30$ and $10$, giving $\chi^2 = 0$ in this case (a perfect fit). With percentages, the sample size is lost and the test statistic is meaningless.

**Problem 7: Small expected counts.** A cross yields 12 offspring tested against 9:3:3:1. Why is the standard chi-square test unreliable?

*Solution:* Expected counts are $6.75$, $2.25$, $2.25$, $0.75$, and three of the four are below 5. Remedies include collecting more offspring, combining classes, or using an exact test.

**Problem 8: Lethal allele.** A cross expected to give 3:1 yields 90 live offspring: 56 dominant, 34 recessive. A researcher proposes that the dominant class is partly lethal. Test 3:1 first.

*Solution:* $E_{\text{dominant}} = 67.5$, $E_{\text{recessive}} = 22.5$.

$$\chi^2 = \frac{(56-67.5)^2}{67.5} + \frac{(34-22.5)^2}{22.5} = 1.959 + 5.878 = 7.837$$

With $df = 1$ and critical value $3.841$ (and $6.635$ at $p = 0.01$), $7.837$ rejects 3:1 at both levels. The excess of recessives suggests reduced survival of the dominant class or another departure from the model; chi-square flags the discrepancy but does not identify the cause.

**Problem 9: Choosing the hypothesis.** A plant of unknown genotype is test-crossed and gives 31 dominant : 29 recessive. What is the appropriate hypothesis and result?

*Solution:* Hypothesis: 1:1, which is expected for a heterozygous unknown parent. $E = 30$ for each class.

$$\chi^2 = \frac{(31-30)^2}{30} + \frac{(29-30)^2}{30} = 0.033 + 0.033 = 0.067$$

With $df = 1$ and critical value $3.841$, fail to reject 1:1. The unknown parent is consistent with being heterozygous.

**Problem 10: Contingency table.** In a sample of 200 individuals, 120 have trait X, and among those 90 also have trait Z; of the 80 without X, 30 have Z. Are X and Z independent?

*Solution:* Observed table: X and Z: 90; X, no Z: 30; no X, Z: 30; no X, no Z: 50. Column totals: Z present 120, absent 80. Expected: X and Z: $\frac{120 \times 120}{200} = 72$; X, no Z: $\frac{120 \times 80}{200} = 48$; no X, Z: $\frac{80 \times 120}{200} = 48$; no X, no Z: $\frac{80 \times 80}{200} = 32$.

$$\chi^2 = \frac{(90-72)^2}{72} + \frac{(30-48)^2}{48} + \frac{(30-48)^2}{48} + \frac{(50-32)^2}{32} = 4.5 + 6.75 + 6.75 + 10.125 = 28.125$$

With $df = 1$ and critical value $3.841$, the traits are not independent.

---

### Common Misconceptions

| Misconception | Correction |
| --- | --- |
| "A low chi-square means the hypothesis is proven." | It shows only that the data are consistent with it; other hypotheses may also fit. |
| "A chi-square above the critical value means the experiment failed." | It means the data deviate from the model more than chance alone usually allows; this is a finding that may point to linkage, lethality, or interaction. |
| "Use percentages if the sample is large." | Always use raw counts; the statistic depends on sample size. |
| "Degrees of freedom equal the number of offspring." | They equal the number of phenotypic classes minus 1. |
| "Expected counts must be whole numbers." | They need not be; expected counts are calculated from the ratio and may be fractional. |
| "The null hypothesis is what the researcher hopes to reject." | In genetic ratio tests the null is the genetic model itself, and a good fit means failing to reject it. |
| "$p = 0.05$ means a 5% chance the model is correct." | It is a threshold on the probability of data this extreme under the model, not the probability of the model. |
| "A significant result tells you which gene interaction is responsible." | It signals a deviation only; further genetic analysis is needed to identify the cause. |
| "Any sample size works if the ratio is right." | Small expected counts make the chi-square approximation unreliable. |
| "Observed and expected totals can differ slightly." | They must be equal; a mismatch signals an arithmetic error. |
| "Chi-square can be done after choosing the ratio that fits best." | The expected ratio must come from the genetic model beforehand; choosing it after looking at the data invalidates the test. |

---

### Comprehension Checkpoints

Try each question before reading the answers.

1. What does the null hypothesis state in a chi-square test of a genetic ratio?
2. Why is the difference $(O - E)$ squared and divided by $E$?
3. How are the degrees of freedom determined for a 9:3:3:1 test?
4. A calculated $\chi^2$ of 4.2 is obtained with $df = 3$. What is the decision at $p = 0.05$?
5. Why can chi-square never prove a genetic hypothesis?

**Answers:**

1. That the observed counts differ from the expected counts only by chance, so the genetic model (and its predicted ratio) fits the data.
2. Squaring removes the sign and emphasizes large deviations; dividing by $E$ scales each deviation to the size of its class.
3. $df = 4 - 1 = 3$, because there are 4 phenotypic classes.
4. The critical value for $df = 3$ at $p = 0.05$ is $7.815$. Since $4.2 < 7.815$, fail to reject the hypothesis.
5. The test only measures how well the data fit a model, and several different models may fit the same data; failing to reject a model does not exclude the others.

---

### Conclusion

Chi-square analysis evaluates whether observed phenotypic counts are consistent with a ratio predicted by a genetic model. The statistic $\chi^2 = \sum \frac{(O-E)^2}{E}$ summarizes the deviation across classes, the degrees of freedom ($k - 1$) set the critical value, and comparison with the critical value at $p = 0.05$ decides whether to reject the null hypothesis. Calculations must use raw counts, expected counts of roughly 5 or more per class, and a hypothesis fixed in advance from the genetic model. A result that fails to reject supports the model without proving it; a result that rejects indicates a real departure whose cause (linkage, epistasis, lethality, selection, or error) must be investigated through further genetics. Extensions such as the contingency-table test and the heterogeneity test address independence and pooling, and exact or likelihood-based methods replace chi-square when counts are small.

---

**Next Steps**

- Probability, binomial, and multinomial distributions in genetics
- Monohybrid and dihybrid crosses and their expected ratios
- Test crosses and detection of linkage
- Linkage, recombination frequency, and genetic mapping
- Epistasis and modified dihybrid ratios
- Lethal alleles and viability effects
- Heterogeneity testing and pooling of data
- Exact tests and likelihood methods (Fisher's exact test, G-test, LOD scores)
- Statistical power and sample-size planning in genetic experiments
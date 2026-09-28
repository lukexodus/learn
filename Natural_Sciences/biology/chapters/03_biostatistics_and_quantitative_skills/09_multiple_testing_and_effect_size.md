## Multiple Testing and Effect Size

### Overview

Multiple testing and effect size are two related but distinct concerns in biostatistics. Multiple testing addresses the inflation of false-positive error rates when many statistical hypotheses are evaluated simultaneously (e.g., differential expression across thousands of genes, GWAS across millions of SNPs). Effect size addresses the practical or biological magnitude of a difference or relationship, independent of sample size or statistical significance. Together, they form the basis for distinguishing statistically detectable results from biologically meaningful ones.

### The Multiple Testing Problem

**Key Points**

- A single hypothesis test conducted at significance level $\alpha = 0.05$ has a 5% chance of a false positive (Type I error) under the null hypothesis.
- When $m$ independent tests are performed, the probability of at least one false positive rises rapidly.
- The **Family-Wise Error Rate (FWER)** is the probability of making one or more Type I errors across the family of tests:

$$\text{FWER} = 1 - (1 - \alpha)^m$$

For example, with $\alpha = 0.05$ and $m = 20$ independent tests, $\text{FWER} = 1 - (0.95)^{20} \approx 0.64$ — a 64% chance of at least one false positive purely by chance.

- In genomics, $m$ can reach $10^4$ to $10^6$ (e.g., transcriptome-wide or genome-wide studies), making uncorrected p-values essentially uninformative.

**Example**



```
Scenario: RNA-seq differential expression, 20,000 genes tested
Null hypothesis true for all genes (no real differences)
alpha = 0.05

Expected false positives = 20,000 x 0.05 = 1,000 genes
```

A thousand "significant" genes would appear even if no gene truly differs between conditions. This is the central motivation for multiple testing correction.

### FWER-Controlling Methods

#### Bonferroni Correction

The simplest and most conservative approach. The adjusted significance threshold is:

$$\alpha_{\text{adjusted}} = \frac{\alpha}{m}$$

A test is declared significant only if its raw p-value satisfies $p \leq \alpha/m$.

- **Advantages**: Simple, valid even when tests are dependent, guarantees strict FWER control.
- **Disadvantages**: Highly conservative, especially for large $m$; substantially reduces statistical power, increasing the Type II error rate.

**Example**



```
m = 20,000 genes, alpha = 0.05
alpha_adjusted = 0.05 / 20,000 = 0.0000025 (2.5 x 10^-6)

Only genes with raw p <= 2.5 x 10^-6 are called significant.
```

#### Holm-Bonferroni Method

A sequentially rejective, less conservative alternative that still controls FWER strictly.

**Procedure**

1. Order p-values ascending: $p_{(1)} \leq p_{(2)} \leq \dots \leq p_{(m)}$
2. Compare $p_{(i)}$ to $\alpha / (m - i + 1)$
3. Find the smallest $i$ where $p_{(i)} > \alpha/(m-i+1)$; reject all hypotheses $1, \dots, i-1$

This method is uniformly more powerful than plain Bonferroni while retaining strict FWER control, and is generally preferred when FWER control is required.

### FDR-Controlling Methods

For high-dimensional biological data, controlling the **False Discovery Rate (FDR)** — the expected proportion of false positives among all rejected hypotheses — is usually preferred over FWER, because it offers much greater power at an acceptable, explicitly quantified cost of false positives.

$$\text{FDR} = E\left[\frac{V}{R} \mid R > 0\right]$$

where $V$ is the number of false positives and $R$ is the total number of rejections (significant results).

#### Benjamini-Hochberg (BH) Procedure

The standard method for controlling FDR at level $q$.

**Procedure**

1. Order p-values ascending: $p_{(1)} \leq p_{(2)} \leq \dots \leq p_{(m)}$
2. Find the largest $k$ such that:

$$p_{(k)} \leq \frac{k}{m} q$$

3. Reject all hypotheses $1, \dots, k$ (i.e., all with $p \leq p_{(k)}$)

The resulting adjusted values (q-values or "BH-adjusted p-values") are computed as:

$$q_{(i)} = \min_{j \geq i} \left( \frac{m}{j} p_{(j)} \right)$$

**Example**



```
Rank  p-value    (k/m)*q, m=10, q=0.05
1     0.001      0.005   -> pass
2     0.008      0.010   -> pass
3     0.020      0.015   -> fail
4     0.031      0.020   -> fail
...

Largest k where p(k) <= (k/m)*q is k=2.
Reject hypotheses ranked 1 and 2.
```

BH assumes independence or positive regression dependency among tests (satisfied by most gene expression and typical omics correlation structures). [Inference] For strongly negatively correlated test statistics, the Benjamini-Yekutieli (BY) procedure, which is more conservative, may be more appropriate, though this scenario is uncommon in standard expression datasets.

#### Benjamini-Yekutieli (BY) Procedure

Controls FDR under arbitrary dependence structures by replacing $q$ with $q / \sum_{i=1}^{m} \frac{1}{i}$ (the harmonic sum correction), making it considerably more conservative than BH.

#### q-value (Storey's Method)

An extension of BH that estimates $\pi_0$, the proportion of truly null hypotheses, from the empirical p-value distribution rather than assuming $\pi_0 = 1$. This typically yields greater power than BH when a substantial fraction of tests are truly non-null (common in differential expression studies).

### Comparison of Correction Methods

| Method | Controls | Conservativeness | Typical Use |
| --- | --- | --- | --- |
| Bonferroni | FWER | Very high | Small $m$, or when any single false positive is costly (e.g., confirmatory clinical endpoints) |
| Holm | FWER | High | Same as Bonferroni, but with better power |
| Benjamini-Hochberg | FDR | Moderate | Genomics, exploratory high-throughput screens |
| Benjamini-Yekutieli | FDR | High | Unknown or negative dependence between tests |
| Storey's q-value | FDR | Low-moderate | RNA-seq, proteomics, when $\pi_0 < 1$ is expected |

### Visualizing the Trade-off (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 420">
<text x="350" y="25" text-anchor="middle" font-size="16" font-weight="bold">Multiple Testing Correction Trade-off (svg_diagram)</text>
<line x1="80" y1="360" x2="640" y2="360" stroke="black" stroke-width="2" />
<line x1="80" y1="360" x2="80" y2="60" stroke="black" stroke-width="2" />
<text x="360" y="400" text-anchor="middle" font-size="13">Stringency of Correction</text>
<text x="30" y="220" text-anchor="middle" font-size="13" transform="rotate(-90 30 220)">Statistical Power</text>
<path d="M 100 100 Q 300 150 600 340" stroke="#2563eb" stroke-width="3" fill="none" />
<text x="480" y="300" font-size="12" fill="#2563eb">Power vs. Stringency</text>
<circle cx="580" cy="330" r="5" fill="#dc2626" />
<text x="590" y="325" font-size="11" fill="#dc2626">Bonferroni</text>
<circle cx="420" cy="230" r="5" fill="#16a34a" />
<text x="430" y="225" font-size="11" fill="#16a34a">Holm</text>
<circle cx="260" cy="160" r="5" fill="#ea580c" />
<text x="270" y="155" font-size="11" fill="#ea580c">Benjamini-Hochberg</text>
<circle cx="200" cy="130" r="5" fill="#9333ea" />
<text x="210" y="130" font-size="11" fill="#9333ea">Storey q-value</text>

<text x="80" y="380" font-size="11">Low</text>

<text x="620" y="380" font-size="11">High</text>

</svg>

### Effect Size: Rationale and Definitions

**Key Points**

- Statistical significance (p-value) depends jointly on effect magnitude *and* sample size; with sufficiently large $n$, even trivially small, biologically meaningless differences become statistically significant.
- **Effect size** quantifies the magnitude of a difference or association in standardized, sample-size-independent units, enabling interpretation of practical or biological importance and comparison across studies.
- Reporting effect sizes alongside p-values (and confidence intervals) is now standard practice and required by many journals in the life sciences.

### Common Effect Size Measures

#### Cohen's d (Standardized Mean Difference)

Used for comparing two group means.

$$d = \frac{\bar{x}_1 - \bar{x}_2}{s_{\text{pooled}}}$$

where the pooled standard deviation is:

$$s_{\text{pooled}} = \sqrt{\frac{(n_1 - 1)s_1^2 + (n_2 - 1)s_2^2}{n_1 + n_2 - 2}}$$

**Conventional interpretation** (Cohen's guidelines, domain-dependent):

| $d$ | Interpretation |
| --- | --- |
| 0.2 | Small effect |
| 0.5 | Medium effect |
| 0.8 | Large effect |

[Inference] These thresholds are heuristic benchmarks from behavioral science and do not universally transfer to molecular or clinical biology, where field-specific norms (e.g., fold-change conventions in expression studies) are often more informative.

**Example**



```
Group A (treated): mean = 45.2, sd = 8.1, n = 30
Group B (control):  mean = 38.6, sd = 7.4, n = 30

s_pooled = sqrt(((29)(8.1^2) + (29)(7.4^2)) / 58) = 7.76
d = (45.2 - 38.6) / 7.76 = 0.85  -> large effect
```

#### Hedges' g

A bias-corrected version of Cohen's d, recommended for small sample sizes ($n < 20$ per group), since $d$ has a slight upward bias in small samples.

$$g = d \times \left(1 - \frac{3}{4(n_1+n_2)-9}\right)$$

#### Pearson's r and $r^2$ (Correlation-based Effect Sizes)

For continuous association strength; $r^2$ (coefficient of determination) represents the proportion of variance in one variable explained by the other.

| $r$ | Interpretation |
| --- | --- |
| 0.1 | Small |
| 0.3 | Medium |
| 0.5 | Large |

#### Odds Ratio (OR) and Relative Risk (RR)

Standard for categorical outcomes in epidemiology and clinical biology.

$$\text{OR} = \frac{a/b}{c/d} = \frac{ad}{bc}$$

using a 2x2 contingency table with cells $a, b, c, d$. $\text{OR} = 1$ indicates no association; values further from 1 (in either direction) indicate stronger association.

$$\text{RR} = \frac{a/(a+b)}{c/(c+d)}$$

RR is generally preferred over OR in prospective/cohort designs since it directly represents risk ratio; OR is required for case-control designs where RR cannot be estimated directly.

#### Eta-squared ($\eta^2$) and Partial Eta-squared

Used for ANOVA designs; represents the proportion of total variance attributable to a factor.

$$\eta^2 = \frac{SS_{\text{effect}}}{SS_{\text{total}}}$$

#### Fold Change (Genomics-specific)

Common in expression analysis; expressed on a log2 scale to symmetrize up- and down-regulation:

$$\log_2 FC = \log_2\left(\frac{\text{mean expression}_{\text{condition A}}}{\text{mean expression}_{\text{condition B}}}\right)$$

Typical thresholds combine statistical significance (FDR-adjusted p < 0.05) with an effect size cutoff (e.g., $|\log_2 FC| > 1$), reflecting the "significance is necessary but not sufficient" principle.

### The Volcano Plot: Integrating Significance and Effect Size

The volcano plot is the standard visualization combining multiple-testing-corrected significance with effect size, ubiquitous in genomics and proteomics.

```mermaid
flowchart TD
    A[Raw p-values from m tests] --> B[Multiple testing correction: BH / Bonferroni / q-value]
    C[Effect size per test: log2FC, Cohen's d, OR] --> D[Volcano plot: x = effect size, y = -log10 adjusted p]
    B --> D
    D --> E{Significant AND large effect?}
    E -->|Yes| F[Candidate biological hit]
    E -->|No, significant only| G[Statistically detectable, possibly trivial magnitude]
    E -->|No, large effect only| H[Underpowered / noisy estimate]
```

**Axes convention**

- x-axis: effect size (e.g., $\log_2 FC$), signed to show direction
- y-axis: $-\log_{10}(\text{adjusted p-value})$, so smaller p-values plot higher

Points in the upper-left and upper-right corners (large magnitude, high significance) represent the strongest candidate findings; points high on the y-axis but near $x = 0$ are statistically significant but of negligible biological magnitude — frequently an artifact of large $n$.

### Statistical Power, Sample Size, and Effect Size Interrelation

Power ($1-\beta$), sample size ($n$), effect size ($d$), and significance threshold ($\alpha$) are mutually determining; fixing any three determines the fourth. For a two-sample t-test, approximate required sample size per group:

$$n \approx \frac{2(z_{1-\alpha/2} + z_{1-\beta})^2}{d^2}$$

**Example**



```
Desired power = 0.80, alpha = 0.05 (two-sided)
z(1-alpha/2) = 1.96, z(1-beta) = 0.84

For d = 0.8 (large effect):
n = 2*(1.96+0.84)^2 / 0.8^2 = 2*7.84/0.64 ≈ 24.5 -> 25 per group

For d = 0.2 (small effect):
n = 2*(2.80)^2 / 0.2^2 = 2*7.84/0.04 ≈ 392 -> 392 per group
```

This illustrates why detecting small effects reliably requires much larger samples — a core planning consideration before running any multi-test biological experiment (e.g., an underpowered RNA-seq study with $n=3$ per group will only reliably detect very large fold changes).

### Practical Workflow for Multi-Test Biological Studies

1. Define the hypothesis family and $m$ (total number of tests) *before* analysis to avoid selective reporting.
2. Choose an error-rate framework: FWER for confirmatory/clinical claims; FDR for exploratory high-throughput screens.
3. Compute raw p-values via the appropriate test (t-test, Wald test, likelihood ratio test, etc.).
4. Apply the correction method (BH is the de facto standard for genomics).
5. Compute effect sizes for each test independently of the p-value.
6. Apply a joint filter: adjusted $p <$ threshold **and** $|\text{effect size}| >$ minimum biologically relevant magnitude.
7. Report both the corrected significance measure and effect size with confidence/credible intervals for all "hits."

**Conclusion**

Multiple testing correction and effect size estimation address two orthogonal sources of misinterpretation in biological data analysis: correction controls the *rate of false discoveries* arising from testing many hypotheses simultaneously, while effect size quantifies the *magnitude* of an observed relationship independent of sample size. Neither concept alone is sufficient for robust inference — a corrected p-value indicates that an effect is unlikely to be pure noise, while an effect size indicates whether that effect is large enough to matter biologically. Standard modern practice (e.g., in RNA-seq, GWAS, and proteomics pipelines) requires both criteria jointly, typically visualized via volcano plots and reported alongside confidence intervals.

**Related Topics**

- False Discovery Rate estimation via permutation testing and empirical null distributions
- Statistical power analysis and a priori sample size calculation
- Confidence intervals vs. p-values as inferential tools
- Bayesian alternatives to multiple testing (local false discovery rate, empirical Bayes shrinkage, e.g., limma/DESeq2 moderated statistics)
- Meta-analysis effect size pooling (fixed-effect vs. random-effects models)
- Multiple comparisons in ANOVA post-hoc testing (Tukey HSD, Dunnett's test)
- Batch effects and confounding as sources of spurious significance in high-throughput data
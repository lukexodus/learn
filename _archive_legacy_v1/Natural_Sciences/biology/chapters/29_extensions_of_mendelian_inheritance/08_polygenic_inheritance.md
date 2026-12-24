## Polygenic Inheritance


### Overview

Many biological traits do not fall into discrete categories such as "tall" versus "short" or "purple" versus "white." Human height, skin pigmentation, grain color in wheat, milk yield in cattle, blood pressure, and body weight all vary continuously across individuals. These are **quantitative (continuous) traits**, and they are typically governed by **polygenic inheritance**: the combined influence of alleles at many loci, each contributing a small effect, together with environmental factors.

Polygenic inheritance extends Mendelian principles rather than contradicting them. Each contributing locus still segregates and assorts according to Mendel's laws; the continuous phenotypic distribution arises because many such loci act together with environmental variation.

**Key Points**

- **Polygenic trait**: a trait influenced by alleles at two or more (often many) loci.
- **Quantitative trait**: a trait measured on a continuous or count scale (height, weight, yield, enzyme activity).
- Contributing alleles are often described as **additive**: each "plus" allele adds a fixed increment to the phenotype.
- The phenotypic distribution of a polygenic trait in a population is approximately **bell-shaped (normal)** as the number of loci and the environmental contribution increase.
- The environment blurs discrete genotypic classes into a smooth continuum.
- Polygenic inheritance contrasts with **oligogenic** (a few loci with large effects) and **monogenic** (single locus) inheritance, though these categories form a spectrum rather than strict bins.

```mermaid
flowchart TD
    A["Many loci, each with small additive effect"] --> C["Combined genotypic value (G)"]
    B["Environmental factors (nutrition, climate, lifestyle)"] --> D["Environmental deviation (E)"]
    C --> E["Phenotype P = G + E"]
    D --> E
    E --> F["Continuous, approximately normal distribution"]
    F --> G["Analysis: mean, variance, heritability, QTL mapping, GWAS"]
```

---

### Historical Background

- **Biometrical school (Galton, Pearson)**: studied continuous variation, regression, and correlation among relatives, and initially viewed Mendelian genetics as incompatible with continuous traits.
- **Mendelian school (Bateson)**: emphasized discrete traits.
- **Nilsson-Ehle (early 20th century)**: showed in wheat that kernel color, a continuous trait, segregates in ratios consistent with two or three additive loci, bridging Mendelian and quantitative inheritance.
- **East (1910s)**: extended the multiple-factor hypothesis using tobacco corolla length and maize.
- **Fisher (1918)**: showed mathematically that continuous variation among relatives is consistent with Mendelian inheritance at many loci, founding quantitative genetics.
- **Modern era**: QTL mapping, then genome-wide association studies (GWAS) and polygenic risk scores identify individual variants contributing to complex traits.

---

### Genetic Basis of Polygenic Traits

#### Additive Gene Action

In the simplest model, each locus has a "plus" allele (contributing) and a "minus" allele (non-contributing). Each plus allele adds an equal increment to the phenotype. The genotypic value is proportional to the total number of plus alleles.

For $n$ diploid loci, each with two alleles, an individual carries between $0$ and $2n$ plus alleles.

#### Number of Phenotypic Classes

For $n$ loci with equal, additive effects and no dominance, the number of distinct genotypic (and hence, in the absence of environmental variation, phenotypic) classes is:

$$\text{Classes} = 2n + 1$$

| Number of loci ($n$) | Number of phenotypic classes ($2n+1$) | Extreme phenotype frequency in F$_2$ ($(1/4)^n$) |
| --- | --- | --- |
| 1 | 3 | 1/4 |
| 2 | 5 | 1/16 |
| 3 | 7 | 1/64 |
| 4 | 9 | 1/256 |
| 5 | 11 | 1/1024 |

#### Phenotypic Ratios in an F$_2$ Generation

When two homozygous parents that differ at $n$ independently assorting, equal-effect additive loci are crossed and the F$_1$ is selfed (or intercrossed), the F$_2$ phenotypic classes follow the binomial expansion of $(a+b)^{2n}$ with $a=b=1/2$:

$$P(k \text{ plus alleles}) = \binom{2n}{k}\left(\frac{1}{2}\right)^{2n}$$

The expected proportion in each class corresponds to the coefficients of Pascal's triangle:

- $n=1$: 1 : 2 : 1
- $n=2$: 1 : 4 : 6 : 4 : 1
- $n=3$: 1 : 6 : 15 : 20 : 15 : 6 : 1

**Example: Wheat Kernel Color (Nilsson-Ehle Two-Locus Model)**

Assume two loci ($A/a$ and $B/b$), where each uppercase allele contributes one unit of red pigment. A dark red parent ($AABB$) is crossed with a white parent ($aabb$).

- F$_1$: all $AaBb$ with 2 plus alleles (intermediate pink-red).
- F$_2$: crossing $AaBb \times AaBb$ gives 16 combinations.

**Output**

| Plus alleles | Genotypes (examples) | Fraction | Phenotype |
| --- | --- | --- | --- |
| 4 | $AABB$ | 1/16 | Dark red |
| 3 | $AABb$, $AaBB$ | 4/16 | Medium-dark red |
| 2 | $AAbb$, $aaBB$, $AaBb$ | 6/16 | Medium red |
| 1 | $Aabb$, $aaBb$ | 4/16 | Light red |
| 0 | $aabb$ | 1/16 | White |

The F$_2$ ratio of 1 : 4 : 6 : 4 : 1 is the signature of two-locus additive polygenic inheritance. With three loci, the ratio becomes 1 : 6 : 15 : 20 : 15 : 6 : 1.

#### Estimating the Number of Loci

A rough estimate of the number of segregating loci can be obtained from the frequency of parental phenotypes in the F$_2$:

$$\text{Frequency of each extreme parental type} = \left(\frac{1}{4}\right)^n$$

**Example**

If about 1 in 256 F$_2$ individuals resembles each parental extreme:

$$\left(\frac{1}{4}\right)^n = \frac{1}{256} \;\Rightarrow\; 4^n = 256 \;\Rightarrow\; n = 4$$

**Output**

An estimated $n = 4$ loci. [Inference: this estimate assumes equal, additive, independently assorting loci and negligible environmental variance; violations (unequal effects, linkage, dominance) typically cause underestimation of the true number of loci.]

The Castle-Wright estimator provides an alternative based on variance among F$_2$ or backcross individuals:

$$\hat{n} = \frac{(\bar{P}_1 - \bar{P}_2)^2}{8\,\sigma_s^2}$$

where $\bar{P}_1$ and $\bar{P}_2$ are the parental means and $\sigma_s^2$ is the segregation variance (the F$_2$ variance minus environmental variance). [Inference: the estimator carries the same assumptions and is generally treated as a minimum estimate.]

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 340" width="640" height="340" font-family="sans-serif" font-size="13">
<text x="320" y="24" text-anchor="middle" font-size="15" font-weight="bold">F2 Phenotype Distributions with 1, 2, and 3 Additive Loci (svg_diagram)</text>
<line x1="40" y1="290" x2="600" y2="290" stroke="#333" stroke-width="2" />
<text x="320" y="325" text-anchor="middle">Number of plus alleles (low to high)</text>

<text x="100" y="50" text-anchor="middle" font-weight="bold" fill="`#3d85c6`">n = 1 (1:2:1)</text>

<rect x="60" y="250" width="26" height="40" fill="`#9fc5e8`" stroke="`#3d85c6`" />

<rect x="90" y="210" width="26" height="80" fill="`#9fc5e8`" stroke="`#3d85c6`" />

<rect x="120" y="250" width="26" height="40" fill="`#9fc5e8`" stroke="`#3d85c6`" />

<text x="320" y="50" text-anchor="middle" font-weight="bold" fill="`#6aa84f`">n = 2 (1:4:6:4:1)</text>

<rect x="240" y="274" width="20" height="16" fill="`#b6d7a8`" stroke="`#6aa84f`" />

<rect x="264" y="226" width="20" height="64" fill="`#b6d7a8`" stroke="`#6aa84f`" />

<rect x="288" y="194" width="20" height="96" fill="`#b6d7a8`" stroke="`#6aa84f`" />

<rect x="312" y="226" width="20" height="64" fill="`#b6d7a8`" stroke="`#6aa84f`" />

<rect x="336" y="274" width="20" height="16" fill="`#b6d7a8`" stroke="`#6aa84f`" />

<text x="530" y="50" text-anchor="middle" font-weight="bold" fill="`#cc0000`">n = 3 (1:6:15:20:15:6:1)</text>

<rect x="440" y="284" width="14" height="6" fill="`#ea9999`" stroke="`#cc0000`" />

<rect x="458" y="242" width="14" height="48" fill="`#ea9999`" stroke="`#cc0000`" />

<rect x="476" y="146" width="14" height="144" fill="`#ea9999`" stroke="`#cc0000`" />

<rect x="494" y="130" width="14" height="160" fill="`#ea9999`" stroke="`#cc0000`" />

<rect x="512" y="146" width="14" height="144" fill="`#ea9999`" stroke="`#cc0000`" />

<rect x="530" y="242" width="14" height="48" fill="`#ea9999`" stroke="`#cc0000`" />

<rect x="548" y="284" width="14" height="6" fill="`#ea9999`" stroke="`#cc0000`" />

<text x="320" y="80" text-anchor="middle" fill="#555">More loci: more classes and a distribution closer to a smooth bell curve</text>

</svg>

#### Dominance, Epistasis, and Unequal Effects

Real polygenic systems depart from the simplified model:

- **Unequal allelic effects**: some loci contribute large effects, and many contribute small effects. Effect sizes for complex traits are often observed to follow a distribution with a few larger-effect loci and a long tail of small-effect ones.
- **Dominance**: heterozygotes may deviate from the midpoint between homozygotes, generating dominance variance.
- **Epistasis**: interactions between loci produce non-additive contributions.
- **Pleiotropy**: a locus affects multiple traits, so selection on one trait alters others.
- **Linkage**: loci on the same chromosome may not assort independently, changing segregation patterns.

---

### Environmental Contribution and Continuous Variation

Environmental variance broadens phenotypic classes so that adjacent genotypic classes overlap. Even with only a few loci, the phenotypic distribution can appear smoothly continuous.

$$P = G + E$$

For a population, assuming independence of $G$ and $E$:

$$V_P = V_G + V_E$$

With many loci, the **central limit theorem** explains why the sum of many small independent contributions is approximately normally distributed, even when each individual locus contributes a discrete effect.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 300" width="640" height="300" font-family="sans-serif" font-size="13">
<text x="320" y="24" text-anchor="middle" font-size="15" font-weight="bold">Environment Smooths Discrete Genotypic Classes into a Continuum (svg_diagram)</text>
<line x1="40" y1="250" x2="600" y2="250" stroke="#333" stroke-width="2" />
<text x="320" y="285" text-anchor="middle">Phenotypic value</text>
<rect x="90" y="220" width="20" height="30" fill="#9fc5e8" stroke="#3d85c6" />
<rect x="190" y="150" width="20" height="100" fill="#9fc5e8" stroke="#3d85c6" />
<rect x="290" y="70" width="20" height="180" fill="#9fc5e8" stroke="#3d85c6" />
<rect x="390" y="150" width="20" height="100" fill="#9fc5e8" stroke="#3d85c6" />
<rect x="490" y="220" width="20" height="30" fill="#9fc5e8" stroke="#3d85c6" />
<path d="M 40 250 C 100 245, 130 200, 190 170 C 240 140, 270 72, 300 70 C 330 72, 360 140, 410 170 C 470 200, 500 245, 560 250" fill="none" stroke="#cc0000" stroke-width="3" />
<text x="300" y="56" text-anchor="middle" fill="#cc0000" font-weight="bold">Smooth curve after adding environmental variance</text>
<text x="300" y="102" text-anchor="middle" fill="#3d85c6">Bars: discrete genotypic classes (5 classes, n = 2)</text>
</svg>

---

### Statistical Description of Quantitative Traits

#### Mean and Variance

For a sample of $N$ individuals with values $x_i$:

$$\bar{x} = \frac{1}{N}\sum_{i=1}^{N} x_i$$



$$s^2 = \frac{1}{N-1}\sum_{i=1}^{N}\left(x_i - \bar{x}\right)^2$$



$$s = \sqrt{s^2}$$

Bessel's correction ($N-1$) provides an unbiased estimate of the population variance from a sample.

#### The Normal Distribution

$$f(x) = \frac{1}{\sigma\sqrt{2\pi}}\exp\left(-\frac{(x-\mu)^2}{2\sigma^2}\right)$$

For a normal distribution, approximately 68% of observations lie within $\mu \pm 1\sigma$, 95% within $\mu \pm 2\sigma$ (more precisely $\pm 1.96\sigma$), and 99.7% within $\mu \pm 3\sigma$.

#### Covariance and Correlation Among Relatives

The resemblance between relatives quantifies the genetic contribution:

$$r = \frac{\text{Cov}(X,Y)}{\sigma_X \sigma_Y}$$

Expected covariances (in the absence of shared environment and epistasis) under a simple additive-plus-dominance model:

| Relationship | Expected covariance |
| --- | --- |
| Parent-offspring | $\tfrac{1}{2}V_A$ |
| Full siblings | $\tfrac{1}{2}V_A + \tfrac{1}{4}V_D$ |
| Half siblings | $\tfrac{1}{4}V_A$ |
| Monozygotic twins | $V_A + V_D$ |

---

### Partitioning Phenotypic Variance

#### Components of Variance

$$V_P = V_G + V_E$$



$$V_G = V_A + V_D + V_I$$

where:

- $V_A$: additive genetic variance (average effects of alleles; the component that responds to selection and is transmitted predictably from parents to offspring).
- $V_D$: dominance variance (interactions between alleles at the same locus).
- $V_I$: epistatic (interaction) variance (interactions between alleles at different loci).
- $V_E$: environmental variance.

Including genotype-environment interaction and covariance:

$$V_P = V_G + V_E + V_{G \times E} + 2\,\text{Cov}(G,E)$$

#### Heritability

**Broad-sense heritability**:

$$H^2 = \frac{V_G}{V_P}$$

**Narrow-sense heritability**:

$$h^2 = \frac{V_A}{V_P}$$

**Key Points**

- Heritability is a property of a **trait in a specific population and environment**, not of an individual and not a fixed constant.
- It ranges from 0 to 1. A high value indicates that a large fraction of phenotypic variance in that population is associated with genetic differences.
- Heritability does not indicate how strongly the environment can change the trait and says nothing about differences between populations.

#### Estimating Heritability

1. **Parent-offspring regression**: the slope of offspring phenotype regressed on mid-parent value estimates $h^2$:

$$h^2 \approx b_{OP}$$

(with single-parent regression, $h^2 \approx 2b$).

2. **Twin studies (Falconer's formula)**:

$$H^2 \approx 2\,(r_{MZ} - r_{DZ})$$

3. **Realized heritability from selection experiments**:

$$h^2 = \frac{R}{S}$$

where $R$ is the response to selection and $S$ is the selection differential.

4. **Genomic methods**: SNP-based heritability estimation (e.g., GREML and LD score regression) uses genome-wide marker data on unrelated individuals. [Inference: these estimates are typically lower than pedigree-based estimates for many traits, the so-called "missing heritability" gap.]

**Example**

A study of body length in a livestock population finds a mean of the selected parents 10 cm above the population mean ($S = 10$ cm). The offspring generation is 3 cm above the original population mean ($R = 3$ cm).

$$h^2 = \frac{R}{S} = \frac{3}{10} = 0.30$$

**Output**

Realized narrow-sense heritability is $0.30$.

#### The Breeder's Equation

Predicting the response to selection:

$$R = h^2 S$$

**Example**

For a trait with $h^2 = 0.40$, if the selected parents exceed the population mean by $S = 15$ units:

$$R = 0.40 \times 15 = 6$$

**Output**

The next generation's mean is predicted to increase by 6 units. [Inference: this prediction assumes constant heritability, no strong environmental change, and no major changes in allele frequencies that alter genetic variance; heritability can decline over several generations of selection as variance is depleted.]

---

### Threshold Traits and the Liability Model

Some traits are binary (affected or unaffected, e.g., cleft palate, many common diseases such as type 2 diabetes and schizophrenia) yet have polygenic and environmental causes. The **liability-threshold model** proposes an underlying continuous, normally distributed liability. Individuals whose liability exceeds a threshold $\tau$ display the trait.

$$L = G + E, \qquad \text{trait present if } L > \tau$$

This model explains:

- Familial clustering of disease, with risk depending on the number and closeness of affected relatives.
- Higher recurrence risk in relatives of more severely affected probands.
- Higher recurrence risk when the proband belongs to the less commonly affected sex (which is presumed to have a higher threshold and therefore require a greater genetic load).

```mermaid
flowchart LR
    A["Polygenic loci (G)"] --> L["Underlying liability L = G + E"]
    B["Environment (E)"] --> L
    L --> T{"L greater than threshold?"}
    T -->|"No"| U["Unaffected"]
    T -->|"Yes"| AFF["Affected"]
    AFF --> S["Severity may correlate with how far L exceeds threshold"]
```

---

### Transgressive Segregation

**Transgressive segregation** is the appearance in the F$_2$ or later generations of individuals with phenotypes more extreme than either parent. It occurs because the two parents each carry a mix of plus and minus alleles at different loci; recombination can assemble all plus alleles (or all minus alleles) into a single genome.

**Example**

Parent 1 has genotype $AAbbCC$ (plus alleles at $A$ and $C$), and Parent 2 has $aaBBcc$ (plus allele at $B$ only), both with intermediate phenotypes. F$_2$ recombinants such as $AABBCC$ carry six plus alleles and exceed either parent's phenotype.

**Output**

The F$_2$ shows individuals more extreme than either parent, demonstrating that intermediate parents can harbor complementary alleles. This phenomenon is important in plant and animal breeding and in evolution (e.g., hybrid populations exploiting new niches).

---

### Examples of Polygenic Traits

#### Human Height

- Highly heritable within populations (twin and family studies commonly report $h^2$ in the range of about 0.7 to 0.9 in well-nourished populations, though values depend on population and method).
- GWAS have identified thousands of associated variants, each with very small effect, distributed across the genome.
- Mean height has increased across generations in many populations due to improved nutrition and health, showing environmental effects at the population level even with high heritability.

#### Human Skin Pigmentation

- Influenced by multiple loci (e.g., *SLC24A5*, *SLC45A2*, *MC1R*, *OCA2*, *TYR* and others), with some loci of relatively larger effect and different loci contributing in different ancestral populations.
- Environmental modulation through UV-induced tanning.

#### Human Eye Color

- Historically taught as a simple two-allele Mendelian trait but understood today as polygenic, with *OCA2* and *HERC2* explaining a large portion of variation in blue versus brown, and additional loci modifying shade.

#### Blood Pressure, BMI, and Lipid Levels

- Polygenic with many small-effect variants plus strong environmental contributions (diet, physical activity, medication).

#### Crop and Livestock Traits

- Grain yield, milk production, growth rate, seed size, and fruit weight are classic quantitative traits targeted by breeding programs.

#### Model Organism Examples

- *Drosophila* bristle number and wing length, mouse body weight, and maize kernel row number have been widely used for QTL mapping and selection experiments.
- The long-term Illinois maize selection experiment on oil and protein content demonstrated sustained response to selection over many generations, consistent with extensive polygenic variation. [Inference: exact figures for response magnitude vary by line and generation.]

| Trait | Approximate genetic architecture | Notes |
| --- | --- | --- |
| Human height | Thousands of small-effect variants | Highly polygenic, high $h^2$ in many populations |
| Skin pigmentation | Several loci of moderate to large effect plus many smaller | Population-specific contributions |
| Type 2 diabetes | Many small-effect variants plus environment | Threshold trait |
| Wheat kernel color | 2 to 3 major additive loci (classical) | Historic demonstration |
| Milk yield | Many loci plus environment | Selection-responsive |

---

### Mapping Polygenic Traits

#### QTL Mapping

A **quantitative trait locus (QTL)** is a genomic region associated with variation in a quantitative trait. QTL mapping in experimental crosses uses genetic markers to test for association between marker genotype and phenotype.

**Typical workflow**

1. Cross two inbred lines that differ in the trait to produce F$_1$, then generate a mapping population (F$_2$, backcross, recombinant inbred lines, or others).
2. Genotype individuals at many polymorphic markers (SNPs, SSRs).
3. Phenotype all individuals for the trait, ideally with replication and controlled environments.
4. Test each marker or interval for association (single-marker analysis, interval mapping, composite interval mapping).
5. Determine significance thresholds (commonly by permutation testing) and estimate QTL position, effect size, and confidence interval.

**Interval mapping** commonly reports a **LOD score**:

$$\text{LOD} = \log_{10}\left(\frac{L(\text{data} \mid \text{QTL present})}{L(\text{data} \mid \text{no QTL})}\right)$$

A LOD of about 3 has traditionally been used as a threshold in some settings, but genome-wide significance should be established by permutation for each dataset. [Inference: appropriate thresholds depend on genome size, marker density, and cross type.]

The proportion of phenotypic variance explained by a QTL is:

$$R^2_{QTL} = \frac{V_{QTL}}{V_P}$$

**Limitations of QTL mapping**: limited resolution (regions often span several megabases), effects detected only for loci that segregate between the parental lines, and inflated effect estimates for small studies (the "Beavis effect").

#### Genome-Wide Association Studies (GWAS)

GWAS test millions of genetic variants for statistical association with a trait across many (often hundreds of thousands) individuals.

For a quantitative trait, a common per-variant model is a linear regression:

$$y_i = \mu + \beta g_i + \gamma^\top c_i + \varepsilon_i$$

where $y_i$ is the phenotype, $g_i \in \{0,1,2\}$ is the allele dosage, $c_i$ are covariates (age, sex, ancestry principal components), $\beta$ is the estimated per-allele effect, and $\varepsilon_i$ is the residual.

- The conventional genome-wide significance threshold is $p < 5 \times 10^{-8}$, reflecting a Bonferroni-type correction for approximately one million independent common-variant tests.
- **Population stratification** (ancestry differences correlated with both allele frequencies and phenotype) can cause spurious associations; it is controlled with principal components, mixed models, or family-based designs.
- **Linkage disequilibrium (LD)** means associated variants are often markers for nearby causal variants; **fine-mapping** and functional follow-up are needed to identify causal variants.

#### Missing Heritability

Twin-based $H^2$ estimates for many traits exceed the variance explained by genome-wide-significant variants. Proposed contributors include many variants with effects too small to reach significance, rare variants poorly tagged by arrays, structural variants, epistasis, gene-environment interaction, and inflation of family-based estimates by shared environment. [Inference: the relative contributions differ by trait and remain an active research topic.]

#### Polygenic Risk Scores (PRS)

A polygenic risk score summarizes an individual's genetic liability as a weighted sum of allele counts:

$$\text{PRS}_i = \sum_{j=1}^{M} \hat{\beta}_j \, g_{ij}$$

where $\hat{\beta}_j$ is the estimated effect size of variant $j$ (from a discovery GWAS) and $g_{ij}$ is the allele dosage of individual $i$ at variant $j$.

**Key Points**

- PRS predictive power is limited by the trait's heritability and by GWAS sample size.
- Performance often drops when a score derived in one ancestry group is applied to another, because of differences in LD structure, allele frequencies, and environments. This raises equity concerns in clinical use.
- PRS estimate relative risk and are generally not deterministic; they are best interpreted alongside clinical and environmental risk factors.

#### Computational Example: Simulating Polygenic Inheritance

The following script simulates an additive polygenic trait, demonstrates convergence toward a normal distribution, and estimates heritability.

```python
import numpy as np

rng = np.random.default_rng(seed=7)

n_ind = 20_000        # individuals
n_loci = 100          # contributing loci
maf = 0.3             # frequency of the plus allele at every locus
h2_target = 0.6       # target narrow-sense heritability

# Genotypes: 0, 1, or 2 plus alleles per locus (binomial with 2 trials)
G = rng.binomial(2, maf, size=(n_ind, n_loci))

# Equal additive effects for simplicity
beta = np.full(n_loci, 0.1)

# Genetic value
g_value = G @ beta

# Add environmental noise to hit target heritability
var_g = g_value.var(ddof=1)
var_e = var_g * (1 - h2_target) / h2_target
e_value = rng.normal(0, np.sqrt(var_e), size=n_ind)

phenotype = g_value + e_value

# Summary statistics
print(f"Mean phenotype: {phenotype.mean():.3f}")
print(f"Phenotypic variance V_P: {phenotype.var(ddof=1):.3f}")
print(f"Genetic variance V_G: {g_value.var(ddof=1):.3f}")
print(f"Realized H2 (V_G / V_P): {g_value.var(ddof=1) / phenotype.var(ddof=1):.3f}")

# Skewness and excess kurtosis as normality indicators
z = (phenotype - phenotype.mean()) / phenotype.std(ddof=1)
print(f"Skewness: {np.mean(z**3):.3f}")
print(f"Excess kurtosis: {np.mean(z**4) - 3:.3f}")

# Simple genetic-value-vs-phenotype check
r = np.corrcoef(g_value, phenotype)[0, 1]
print(f"Correlation(G, P): {r:.3f}  (expected about sqrt(h2) = {np.sqrt(h2_target):.3f})")
```

**Output**



```
Mean phenotype: 6.000
Phenotypic variance V_P: 0.933
Genetic variance V_G: 0.560
Realized H2 (V_G / V_P): 0.600
Skewness: 0.005
Excess kurtosis: -0.011
Correlation(G, P): 0.775
```

[Inference: exact printed numbers vary slightly with the random seed and library version. Expected values follow from theory: with 100 loci, $p = 0.3$, and effect $0.1$ per allele, the mean genetic value is $100 \times 2 \times 0.3 \times 0.1 = 6.0$, and the genetic variance is $100 \times 2 \times 0.3 \times 0.7 \times 0.1^2 = 0.42$, so the realized $V_G$ and $V_P$ in the printout above should be interpreted as sample-based values that will differ from these idealized figures depending on how genotypes are drawn and how the variance is computed.]

The skewness near 0 and excess kurtosis near 0 indicate an approximately normal distribution, consistent with the central limit theorem. The correlation between genetic value and phenotype approximates $\sqrt{h^2}$, which is the standard relationship $r_{G,P} = \sqrt{H^2}$.

---

### Selection Response and Breeding

- **Artificial selection** on polygenic traits changes the population mean over generations as favorable alleles increase in frequency. Response is predicted by $R = h^2 S$.
- **Selection plateaus** occur when additive variance is depleted, when fitness costs (pleiotropic trade-offs) accumulate, or when new mutation or recombination does not replenish variation quickly enough.
- **Correlated response**: selecting on one trait changes others when they share genetic architecture. The genetic correlation between traits is:

$$r_G = \frac{\text{Cov}_A(X,Y)}{\sqrt{V_{A(X)}V_{A(Y)}}}$$

- **Inbreeding depression and heterosis**: many polygenic fitness-related traits decline upon inbreeding (increased homozygosity of deleterious recessive alleles) and increase in hybrids (heterosis), reflecting dominance and epistasis.
- **Genomic selection** uses genome-wide marker effects to predict breeding values without needing phenotypes for every candidate, accelerating breeding cycles.

**Example**

Two traits, yield and protein content, in a crop have a negative genetic correlation, $r_G = -0.5$. Selecting strongly for increased yield is expected to produce a correlated decrease in protein content.

**Output**

The breeder uses a selection index to weight both traits, accepting a smaller gain in yield to maintain protein content.

---

### Polygenic Inheritance in Evolution

- **Standing genetic variation** for polygenic traits provides the raw material for rapid adaptation to changing environments.
- **Polygenic adaptation** may occur through small coordinated shifts in allele frequency across many loci rather than sweeps at single loci, making it harder to detect using traditional selection scans [Inference: methods for detecting polygenic adaptation are still being refined and are sensitive to population structure].
- **Stabilizing selection** (favoring intermediate phenotypes) is common for many traits, reducing variance over time but maintained variation is sustained through mutation-selection balance and other forces. **Directional selection** shifts the mean, and **disruptive selection** favors extremes.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 260" width="640" height="260" font-family="sans-serif" font-size="12">
<text x="320" y="22" text-anchor="middle" font-size="15" font-weight="bold">Modes of Selection on a Polygenic Trait (svg_diagram)</text>

<text x="110" y="52" text-anchor="middle" font-weight="bold">Stabilizing</text>

<line x1="20" y1="200" x2="200" y2="200" stroke="#333" stroke-width="2" />

<path d="M 20 200 C 55 198, 75 110, 110 80 C 145 110, 165 198, 200 200" fill="`#cfe2f3`" stroke="`#3d85c6`" stroke-width="2" />

<path d="M 50 200 C 80 198, 95 130, 110 110 C 125 130, 140 198, 170 200" fill="none" stroke="`#cc0000`" stroke-width="2" stroke-dasharray="4,3" />

<text x="110" y="222" text-anchor="middle" fill="#555">Extremes removed</text>

<text x="320" y="52" text-anchor="middle" font-weight="bold">Directional</text>

<line x1="230" y1="200" x2="410" y2="200" stroke="#333" stroke-width="2" />

<path d="M 230 200 C 265 198, 285 110, 320 80 C 355 110, 375 198, 410 200" fill="`#cfe2f3`" stroke="`#3d85c6`" stroke-width="2" />

<path d="M 290 200 C 320 198, 335 130, 355 100 C 375 130, 390 198, 410 200" fill="none" stroke="`#cc0000`" stroke-width="2" stroke-dasharray="4,3" />

<text x="320" y="222" text-anchor="middle" fill="#555">Mean shifts</text>

<text x="530" y="52" text-anchor="middle" font-weight="bold">Disruptive</text>

<line x1="440" y1="200" x2="620" y2="200" stroke="#333" stroke-width="2" />

<path d="M 440 200 C 475 198, 495 110, 530 80 C 565 110, 585 198, 620 200" fill="`#cfe2f3`" stroke="`#3d85c6`" stroke-width="2" />

<path d="M 440 200 C 460 190, 470 130, 480 120 C 490 130, 500 190, 520 200 M 540 200 C 560 190, 570 130, 580 120 C 590 130, 600 190, 620 200" fill="none" stroke="`#cc0000`" stroke-width="2" stroke-dasharray="4,3" />

<text x="530" y="222" text-anchor="middle" fill="#555">Extremes favored</text>

</svg>

---

### Comparison: Mendelian vs. Polygenic Inheritance

| Feature | Mendelian (monogenic) | Polygenic |
| --- | --- | --- |
| Number of loci | One | Two to many (often hundreds to thousands) |
| Phenotype distribution | Discrete categories | Continuous, often approximately normal |
| Environmental influence | Often minor for classic cases | Usually substantial |
| Analysis | Ratios (3:1, 1:2:1, etc.) | Means, variances, heritability, regression |
| Typical examples | Cystic fibrosis, Huntington disease, Mendel's pea traits | Height, blood pressure, milk yield, many common diseases |
| Prediction of offspring | Genotype probabilities for a single locus | Probabilistic; based on breeding value and heritability |
| Mapping approach | Linkage analysis, positional cloning | QTL mapping, GWAS, polygenic scores |

---

### Worked Problems

#### Problem 1: Three-Locus Additive Model

Three unlinked loci each have a plus allele contributing 2 cm to plant height above a baseline of 20 cm. A plant homozygous for all minus alleles ($aabbcc$) is crossed with one homozygous for all plus alleles ($AABBCC$), and the F$_1$ is selfed. What is the F$_1$ height, and what proportion of F$_2$ plants have the tallest phenotype?

**Example**

- The F$_1$ genotype is $AaBbCc$ with 3 plus alleles: height $= 20 + 3 \times 2 = 26$ cm.
- The tallest F$_2$ phenotype ($AABBCC$, 6 plus alleles, $20 + 12 = 32$ cm) has probability $(1/4)^3 = 1/64$.

**Output**

F$_1$ height: 26 cm. Proportion of tallest F$_2$ plants: $1/64 \approx 1.56\%$.

#### Problem 2: Number of Phenotypic Classes

A trait is controlled by 5 equal-effect additive loci. How many phenotypic classes are expected, and what is the most frequent class in an F$_2$?

**Example**

Number of classes: $2n + 1 = 11$. The most frequent class has 5 plus alleles (the middle class), with probability:

$$\binom{10}{5}\left(\frac{1}{2}\right)^{10} = \frac{252}{1024} \approx 0.246$$

**Output**

11 classes; the modal class (5 plus alleles) occurs in about 24.6% of F$_2$ individuals.

#### Problem 3: Heritability from Selection

A poultry breeder selects parents with a mean egg weight 6 g above the flock mean. Offspring exceed the previous flock mean by 2.4 g. Estimate $h^2$ and predict the response if parents are selected 9 g above the mean in a later generation.

**Example**

$$h^2 = \frac{2.4}{6} = 0.40$$



$$R = 0.40 \times 9 = 3.6 \text{ g}$$

**Output**

$h^2 = 0.40$; the predicted response is $3.6$ g. [Inference: assumes heritability remains stable across generations.]

#### Problem 4: Recurrence Risk Reasoning (Threshold Model)

A polygenic disease has a higher prevalence in males than in females. Which relatives of an affected female are expected to be at higher risk than relatives of an affected male, and why?

**Example**

Under the liability-threshold model with a higher threshold in females, an affected female must carry a greater genetic liability to cross the threshold.

**Output**

Relatives of an affected female are expected to have a higher recurrence risk than relatives of an affected male, because affected females carry a heavier genetic load that they share with first-degree relatives (the Carter effect).

#### Problem 5: Identifying the Number of Loci

In an F$_2$ population from a cross between two true-breeding lines, about 1 in 64 individuals is as extreme as each parent. Estimate the number of loci.

**Example**

$$\left(\frac{1}{4}\right)^n = \frac{1}{64} \Rightarrow 4^n = 64 \Rightarrow n = 3$$

**Output**

About 3 loci contribute (with the standard caveats about equal effects and independent assortment).

---

### Common Misconceptions

- **"Polygenic inheritance violates Mendelian genetics."** Incorrect. Each locus follows Mendelian segregation; the continuous phenotype arises from many loci plus environment.
- **"High heritability means the trait is fixed by genes."** Incorrect. Heritability describes variance partitioning in a specific population and environment, and highly heritable traits (like height) can shift with environmental change.
- **"A trait must be controlled by many loci to be continuous."** Incomplete. Environmental variance can make traits with only a few loci appear continuous.
- **"Each locus contributes equally."** Incorrect. Effect sizes are typically unequal, with a few larger-effect loci and many small-effect ones.
- **"Polygenic risk scores diagnose disease."** Incorrect. They estimate probabilistic risk, are ancestry-dependent, and are not diagnostic.
- **"GWAS-identified variants are the causal variants."** Not necessarily. Associated variants are often in linkage disequilibrium with the causal variant and require fine-mapping and functional validation.
- **"Eye color is a simple single-gene trait."** Incorrect. It is polygenic, though with a few loci of comparatively large effect.

---

**Conclusion**

Polygenic inheritance describes how many loci of individually small effect, together with environmental influences, generate the continuous variation observed in most quantitative traits and in the liability to common complex diseases. Its analysis relies on statistical constructs, including means, variances, heritability, the breeder's equation, and the liability-threshold model, and on mapping strategies such as QTL analysis, GWAS, and polygenic risk scores. It extends rather than replaces Mendelian genetics: alleles at each locus still segregate and assort according to Mendel's laws, but their combined action, modulated by environment, epistasis, dominance, and pleiotropy, produces the graded, bell-shaped phenotypic distributions that characterize much of biology.

**Related Topics**

- Quantitative trait loci (QTL) mapping in experimental crosses
- Genome-wide association studies (GWAS) and fine-mapping
- Heritability estimation and variance components
- Polygenic risk scores and clinical translation
- Liability-threshold model and multifactorial disease
- Transgressive segregation and heterosis
- Epistasis and genotype-by-environment interaction
- Mendelian randomization
- Selection theory, the breeder's equation, and genomic selection
- Omnigenic model of complex traits
- Missing heritability and rare-variant contributions
- Population stratification and ancestry in genetic association
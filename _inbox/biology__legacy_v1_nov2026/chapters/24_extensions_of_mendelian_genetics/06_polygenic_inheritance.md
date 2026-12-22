## Polygenic Inheritance


**Polygenic inheritance** is a pattern in which a single phenotypic trait is influenced by the combined effects of alleles at two or more genes (loci), often many, each contributing a small increment to the phenotype. Traits controlled this way typically show **continuous variation**, a smooth range of phenotypes in a population (for example height, skin pigmentation, grain color, or blood pressure), instead of the discrete categories seen in classical Mendelian traits. Such traits are also called **quantitative traits**, and the loci that influence them are called **quantitative trait loci (QTL)**.

Polygenic inheritance extends Mendel's rules. Mendel studied traits with distinct, alternative forms controlled by single genes. Polygenic inheritance does not violate the **law of segregation** (the two alleles of a gene separate into different gametes) or the **law of independent assortment** (alleles of genes on different chromosomes are distributed to gametes independently). Every contributing locus segregates and assorts normally. What changes is the genotype-to-phenotype map: many loci with small, roughly additive effects, combined with environmental influence, generate a bell-shaped distribution of phenotypes rather than a few discrete classes.

### Definition and Core Concepts

- **Quantitative (continuous) trait:** a trait measured on a numeric scale that varies across a range, such as height or seed weight.
- **Discrete (qualitative) trait:** a trait with distinct categories, such as round versus wrinkled pea seeds.
- **Polygene:** one of the many genes contributing to a polygenic trait.
- **Quantitative trait locus (QTL):** a genomic region statistically associated with variation in a quantitative trait.
- **Additive allele (contributing allele):** an allele that increases the trait value by a fixed increment. The alternative is a non-contributing allele.
- **Additive effect:** a contribution that sums across alleles and loci without interaction.
- **Dominance effect:** a deviation of the heterozygote from the midpoint between the two homozygotes at one locus.
- **Epistatic effect:** an interaction between alleles at different loci that departs from additivity.
- **Environmental variance:** phenotypic variation caused by nongenetic factors such as nutrition, temperature, or random developmental noise.
- **Heritability:** the proportion of phenotypic variation in a population attributable to genetic variation (defined quantitatively below).
- **Oligogenic trait:** a trait controlled by a small number of genes, intermediate between Mendelian and highly polygenic.
- **Complex trait:** a trait influenced by multiple genes and the environment, a term that includes polygenic traits and multifactorial disease.
- **Multifactorial inheritance:** inheritance in which both many genes and environmental factors contribute, a frequently used synonym in medical genetics.

**Key Points**

- Many loci each make a small contribution to one trait, and the effects usually add together.
- Each locus still obeys Mendel's laws of segregation and independent assortment.
- The phenotypic distribution is continuous and approximately normal (bell-shaped) when many loci and environmental variation contribute.
- Environment contributes to variation, so genotype alone does not determine the phenotype.
- Heritability is a population statistic, not a measure of how "genetic" a trait is for an individual.

### Comparison of Mendelian and Polygenic Traits

| Feature | Mendelian (single-gene) trait | Polygenic trait |
| --- | --- | --- |
| Number of loci | One (or very few) | Two to many (often hundreds or thousands) |
| Effect size per locus | Large | Small |
| Phenotype distribution | Discrete categories | Continuous, often bell-shaped |
| Environmental influence | Usually minor | Often substantial |
| F2 ratios | 3:1, 1:2:1, 9:3:3:1, and so on | Binomial distribution with many classes |
| Analysis | Pedigrees, crosses, ratios | Means, variances, correlations, QTL and association mapping |
| Examples | Pea seed shape, cystic fibrosis | Height, skin color, blood pressure, yield |
| Genotype from phenotype | Often inferable | Not inferable for an individual |

### Historical Background

| Year(s) | Event |
| --- | --- |
| 1866 | Mendel publishes experiments on discrete traits in peas |
| 1880s–1900s | Galton and Pearson develop biometry, describing continuous variation and correlations between relatives |
| 1900–1910 | Biometricians and Mendelians dispute whether continuous variation can be explained by Mendelian factors |
| 1909 | Nilsson-Ehle's wheat kernel color experiments show multiple-factor inheritance |
| 1910 | East's work on tobacco corolla length and maize supports multiple factors |
| 1918 | Fisher shows that Mendelian inheritance at many loci explains correlations between relatives, reconciling the two schools |
| 1920s–1930s | Wright, Haldane, and Fisher establish the foundations of quantitative and population genetics |
| 1980s | Molecular markers permit systematic QTL mapping |
| 2005 onward | Genome-wide association studies (GWAS) identify thousands of loci for human complex traits |
| 2010s | Polygenic risk scores and methods such as GCTA and LD score regression develop |

### The Multiple-Factor Hypothesis

The **multiple-factor (polygene) hypothesis** proposes that a continuous trait is controlled by many loci, each with a small effect, whose alleles combine additively, and that environmental variation blurs the boundaries between genotype classes, producing a smooth distribution.

#### Nilsson-Ehle's Wheat Experiment

Nilsson-Ehle crossed wheat varieties with dark red and white kernels. The F1 was intermediate (medium red). The F2 showed a continuous range of red shades, with the extreme classes (dark red and white) each at about 1/16 for a two-gene system, or 1/64 for a three-gene system.

**Example:** Two unlinked loci, $A$ and $B$, each with a contributing allele (uppercase) and a non-contributing allele (lowercase). Each contributing allele adds one unit of color. Dark red ($AABB$) has 4 units, white ($aabb$) has 0.

**Dihybrid F1 intercross** ($AaBb \times AaBb$):

| Number of contributing alleles | Genotype examples | Phenotype | Frequency |
| --- | --- | --- | --- |
| 4 | $AABB$ | Dark red | 1/16 |
| 3 | $AABb$, $AaBB$ | Medium-dark red | 4/16 |
| 2 | $AAbb$, $aaBB$, $AaBb$ | Medium red | 6/16 |
| 1 | $Aabb$, $aaBb$ | Light red | 4/16 |
| 0 | $aabb$ | White | 1/16 |

The phenotypic ratio is **1:4:6:4:1**, the binomial coefficients for $n = 4$ alleles. This arrangement is a direct consequence of independent assortment and additive effects.

#### General Binomial Expectation

With $n$ diploid loci, each locus having two alleles at frequency 1/2 (as in an F2 from inbred parents), there are $2n$ allele copies. The number of contributing alleles, $k$, follows a binomial distribution:

$$P(k) = \binom{2n}{k}\left(\frac{1}{2}\right)^{2n}$$

The fraction of F2 individuals resembling either extreme parental phenotype is:

$$\left(\frac{1}{4}\right)^{n} = \frac{1}{4^n}$$

| Number of loci ($n$) | Phenotypic classes ($2n+1$) | Fraction resembling each extreme parent | F2 ratio |
| --- | --- | --- | --- |
| 1 | 3 | 1/4 | 1:2:1 |
| 2 | 5 | 1/16 | 1:4:6:4:1 |
| 3 | 7 | 1/64 | 1:6:15:20:15:6:1 |
| 4 | 9 | 1/256 | 1:8:28:56:70:56:28:8:1 |
| 5 | 11 | 1/1024 | 1:10:45:120:210:252:210:120:45:10:1 |

The fraction resembling an extreme parent is a practical estimate of the number of loci: if roughly 1 in 256 F2 individuals is as extreme as a parental line, about 4 segregating loci are inferred. [Inference] This estimate assumes equal, additive effects, no linkage, and no dominance, and it generally underestimates the true number of loci.

```mermaid
flowchart TD
    P["P: AABB (dark red) x aabb (white)"] --> F1["F1: AaBb (medium red)"]
    F1 -->|"intercross"| F2["F2: 16 combinations"]
    F2 --> C4["4 contributing alleles: 1/16, dark red"]
    F2 --> C3["3 contributing alleles: 4/16"]
    F2 --> C2["2 contributing alleles: 6/16, medium red"]
    F2 --> C1["1 contributing allele: 4/16"]
    F2 --> C0["0 contributing alleles: 1/16, white"]
```

### Why Continuous Distributions Arise

Two factors convert discrete genotype classes into a continuous distribution:

1. **Many loci:** as the number of loci increases, the number of genotype classes grows, and the binomial distribution approaches a normal distribution (central limit theorem).
2. **Environmental variance:** nongenetic factors shift each individual's phenotype by a random amount, which smooths the boundaries between adjacent genotype classes.

The normal probability density for a trait with mean $\mu$ and variance $\sigma^2$ is:

$$f(x) = \frac{1}{\sigma\sqrt{2\pi}}\exp\left(-\frac{(x-\mu)^2}{2\sigma^2}\right)$$

For a normal distribution, approximately 68% of values lie within one standard deviation of the mean, 95% within two, and 99.7% within three.

### Molecular and Physiological Basis

Polygenic traits arise because the phenotype is an integrated outcome of many molecular processes.

- **Many small-effect variants:** most contributing variants are common single-nucleotide polymorphisms (SNPs), with a minority being rare variants with larger effects. Most lie in noncoding regions and are thought to alter gene regulation. [Inference] The exact proportion of regulatory versus coding variants differs by trait and study.
- **Network and pathway action:** variants affect genes in shared pathways, so their effects on a trait are often additive or nearly so.
- **Omnigenic model:** a proposed framework in which core genes directly involved in the trait are supplemented by effects of many peripheral genes expressed in relevant cell types, through regulatory networks. [Inference] This model is debated.
- **Gene-by-environment interaction:** the effect of a genotype can depend on environmental conditions, such as diet affecting the genetic influence on body mass index.
- **Epigenetic and developmental noise:** random variation during development contributes nonheritable differences even in genetically identical individuals.

### Classic Examples

| Organism | Trait | Notes |
| --- | --- | --- |
| Wheat | Kernel color | Nilsson-Ehle's multiple-factor system, with roughly 2 to 3 major loci |
| Tobacco | Corolla length | East's classic quantitative experiment |
| Maize | Ear length, yield, plant height | Studied extensively in QTL mapping |
| Human | Height | Thousands of associated variants identified by GWAS, with heritability of about 0.8 in well-nourished populations |
| Human | Skin pigmentation | Several major loci (for example *SLC24A5*, *SLC45A2*, *MC1R*) plus many minor loci |
| Human | Body mass index, blood pressure | Highly polygenic, strongly environment-dependent |
| Human | Intelligence-related measures, educational attainment | Highly polygenic. [Inference] Interpretation is contested because of environmental and social confounding. |
| Human | Susceptibility to type 2 diabetes, coronary artery disease, schizophrenia | Multifactorial disease risk |
| *Drosophila* | Bristle number, wing length | Classic selection experiment organisms |
| Mouse | Body weight, blood pressure | Standard QTL mapping models |
| Cattle | Milk yield, growth rate | Genomic selection in livestock |
| Rice | Grain size, flowering time | Combination of major QTL and many minor loci |
| Tomato | Fruit weight | Several major QTL (for example *fw2.2*) and many minor loci |

#### Human Skin Pigmentation

Skin color varies continuously across human populations. Several loci contribute larger effects (including *SLC24A5*, *SLC45A2*, *OCA2*, *MC1R*, and *TYR*), and genome-wide studies identify additional loci with smaller effects. The trait is additive in approximate terms and is also affected by sun exposure (tanning), so both genotype and environment influence the phenotype. A simple textbook model with three loci gives a 1:6:15:20:15:6:1 distribution among children of parents heterozygous at all three, but actual pigmentation involves more loci and unequal effect sizes.

#### Human Height

Height is one of the best-studied polygenic traits. GWAS of several hundred thousand to millions of individuals have identified thousands of independent variants, together explaining most of the SNP-based heritability. Population mean height also changes with nutrition and health over decades, which illustrates how environment shifts the distribution without changing allele frequencies. [Inference] Height predictions from polygenic scores are less accurate in populations different from the discovery population.

### Quantitative Models of Genetic Effects

#### The Single-Locus Model

For a locus with two alleles, define genotypic values relative to the midpoint $m$ between the two homozygotes:

| Genotype | Genotypic value |
| --- | --- |
| $AA$ | $m + a$ |
| $Aa$ | $m + d$ |
| $aa$ | $m - a$ |

Here $a$ is the **additive effect** (half the difference between homozygotes) and $d$ is the **dominance deviation**. The ratio $d/a$ gives the degree of dominance: 0 for purely additive loci, 1 for complete dominance, and values above 1 for overdominance.

#### The Additive Model Across Loci

For a trait influenced by $n$ loci, the genotypic value under pure additivity is the sum of the single-locus effects:

$$G = \mu + \sum_{i=1}^{n} \left(\text{contribution of locus } i\right)$$

An individual's phenotype $P$ is the genotypic value plus an environmental deviation:

$$P = G + E$$

#### Partitioning Phenotypic Variance

Assuming genotype and environment are uncorrelated and do not interact, the phenotypic variance is the sum of genetic and environmental variances:

$$V_P = V_G + V_E$$

The genetic variance can be divided further:

$$V_G = V_A + V_D + V_I$$

where $V_A$ is the **additive genetic variance** (the heritable component that responds to selection), $V_D$ is the **dominance variance** (from interactions between alleles at the same locus), and $V_I$ is the **epistatic (interaction) variance** (from interactions between loci).

| Component | Symbol | Source | Transmitted to offspring? |
| --- | --- | --- | --- |
| Additive genetic variance | $V_A$ | Average effects of alleles | Yes, predictably |
| Dominance variance | $V_D$ | Allele interactions within loci | Not reliably (alleles are rearranged each generation) |
| Epistatic variance | $V_I$ | Interactions between loci | Not reliably |
| Environmental variance | $V_E$ | Nongenetic factors | No |

For a single locus with allele frequencies $p$ and $q$ and effects $a$ and $d$, the additive and dominance variances in a population at Hardy–Weinberg equilibrium are:

$$V_A = 2pq\left[a + d(q-p)\right]^2, \qquad V_D = \left(2pqd\right)^2$$

### Heritability

#### Broad-Sense Heritability

$$H^2 = \frac{V_G}{V_P}$$

It measures the proportion of phenotypic variance attributable to all genetic variance.

#### Narrow-Sense Heritability

$$h^2 = \frac{V_A}{V_P}$$

It measures the proportion attributable to additive genetic variance, and it determines the response to selection.

| Measure | Symbol | Includes | Primary use |
| --- | --- | --- | --- |
| Broad-sense heritability | $H^2$ | $V_A + V_D + V_I$ | Overall genetic contribution to variation |
| Narrow-sense heritability | $h^2$ | $V_A$ only | Predicting response to selection |

Both range from 0 to 1.

#### Important Properties of Heritability

- Heritability is a **population statistic** specific to a population, an environment, and a time. It changes if allele frequencies or environmental variance change.
- It does **not** measure the degree to which a trait is genetically determined in an individual.
- A high heritability does not imply that a trait is unchangeable by environment. Height has high heritability, yet average height rose substantially with improved nutrition.
- Heritability within a population does not explain differences between populations.
- Heritability estimates depend on the assumptions of the method used, such as no gene-environment correlation.

**Worked example:** A population of plants has $V_P = 40$, $V_G = 28$, and $V_A = 20$.

- $H^2 = 28/40 = 0.70$
- $h^2 = 20/40 = 0.50$
- $V_E = V_P - V_G = 12$

#### Estimating Heritability

| Method | Principle |
| --- | --- |
| Parent–offspring regression | The slope of offspring phenotype on mid-parent phenotype estimates $h^2$ |
| Twin studies | Comparison of monozygotic and dizygotic twin correlations |
| Full-sib and half-sib designs | Covariance among relatives estimates $V_A$ and $V_D$ |
| Realized heritability from selection | Ratio of response to selection differential |
| Animal model (mixed model) | Uses pedigree relationships to estimate variance components |
| SNP-based methods (GCTA, LD score regression) | Estimate the variance explained by common SNPs in unrelated individuals |

**Parent–offspring regression:**

$$h^2 = b_{O,\overline{P}}$$

where $b$ is the regression slope of offspring values on the mid-parent value. If regressing on a single parent, $h^2 = 2b$.

**Twin estimate (Falconer's formula):**

$$h^2 \approx 2\left(r_{MZ} - r_{DZ}\right)$$

where $r_{MZ}$ and $r_{DZ}$ are the correlations for monozygotic and dizygotic twin pairs. [Inference] This formula assumes equal shared environments for both twin types, additivity, and random mating, and it may overestimate heritability when these assumptions fail.

**Worked example:** $r_{MZ} = 0.85$ and $r_{DZ} = 0.50$ give $h^2 \approx 2(0.85 - 0.50) = 0.70$.

### Response to Selection: The Breeder's Equation

The **breeder's equation** predicts how much a population mean changes in one generation of selection:

$$R = h^2 S$$

where $R$ is the **response to selection** (difference between the offspring mean and the original population mean) and $S$ is the **selection differential** (difference between the mean of selected parents and the population mean).

**Worked example:** A maize population has mean ear length 16 cm. Breeders select parents with a mean of 20 cm, so $S = 4$ cm. With $h^2 = 0.40$:

$$R = 0.40 \times 4 = 1.6 \text{ cm}$$

The next generation is expected to average $16 + 1.6 = 17.6$ cm.

A related formulation uses selection intensity $i$ (the standardized selection differential) and the phenotypic standard deviation $\sigma_P$:

$$R = i\, h^2\, \sigma_P = i\, h\, \sigma_A$$

#### Selection Limits and Plateaus

Responses can persist for many generations in long-term selection experiments, as in the Illinois maize oil and protein experiments and in chicken body weight lines, because polygenic traits have abundant standing variation and new mutations replenish it. Eventually, loss of additive variance, antagonistic pleiotropy, and reduced fitness can slow or stop the response.

### Transgressive Segregation

**Transgressive segregation** is the appearance in the F2 (or later) generation of individuals with phenotypes more extreme than either parent. It occurs because each inbred parent can carry a mixture of contributing and non-contributing alleles at different loci, and recombination assembles all contributing alleles (or all non-contributing alleles) in one individual.

**Example:** Parent 1 is $AAbb$ (2 contributing alleles) and parent 2 is $aaBB$ (2 contributing alleles). Both parents have the same phenotype, yet the F2 contains $AABB$ individuals (4 units) and $aabb$ individuals (0 units), which are more extreme than either parent.

Transgressive segregation is evidence that parental lines with similar phenotypes can differ genetically at many loci, and it is exploited in plant breeding.

### Threshold Traits and the Liability Model

Some multifactorial traits are binary (affected or unaffected) yet depend on many genes and environment. The **liability-threshold model** proposes an underlying continuous variable, the **liability**, which is normally distributed in the population. An individual is affected when liability exceeds a threshold.

```mermaid
flowchart LR
    G["Many genetic variants (small effects)"] --> L["Underlying liability (continuous, normally distributed)"]
    E["Environmental factors"] --> L
    L --> T{"Liability above threshold?"}
    T -->|"Yes"| A["Affected"]
    T -->|"No"| U["Unaffected"]
```

Implications of the model:

- The population prevalence determines the threshold position on the liability scale.
- Relatives of an affected individual have a higher mean liability and a higher recurrence risk.
- Risk to relatives is greater when the affected individual is of the less commonly affected sex (the **Carter effect**), because a higher liability is needed to cross that sex's threshold. For example, pyloric stenosis is more common in males, and relatives of affected females have a higher recurrence risk.
- The risk to relatives is higher when the proband is severely affected or when multiple family members are affected.
- Heritability on the liability scale differs from heritability on the observed (0/1) scale.

**Examples of threshold or multifactorial conditions:** cleft lip and palate, neural tube defects, pyloric stenosis, congenital heart disease, type 2 diabetes, schizophrenia, and hypertension.

### Mapping Polygenic Loci

#### Quantitative Trait Locus (QTL) Mapping

QTL mapping in experimental crosses tests whether genotype at a marker is associated with trait value.

**Basic steps:**

1. Cross two inbred lines that differ in the trait to produce F1, then derive an F2, backcross, or recombinant inbred line population.
2. Measure the trait and genotype each individual at many markers.
3. At each marker or interval, test for a difference in mean trait value among genotype classes.
4. Declare a QTL where the test statistic exceeds a genome-wide threshold, often determined by permutation.

The **LOD score** compares the likelihood of data with and without a QTL:

$$\text{LOD} = \log_{10}\frac{L(\text{data}\mid \text{QTL at position})}{L(\text{data}\mid \text{no QTL})}$$

A LOD threshold of about 3 is a traditional single-test criterion, while genome-wide thresholds in crosses are often higher and are set by permutation. The proportion of phenotypic variance explained by a QTL is:

$$R^2 = \frac{V_{QTL}}{V_P}$$

#### Genome-Wide Association Studies (GWAS)

GWAS test millions of SNPs across the genome for association with a trait in a large sample of unrelated individuals. For each SNP, a regression model is fitted:

$$y_i = \mu + \beta\, g_i + \text{covariates} + \varepsilon_i$$

where $y_i$ is the trait value, $g_i \in \{0,1,2\}$ is the number of copies of the tested allele, and $\beta$ is the estimated per-allele effect.

- The conventional genome-wide significance threshold is $p < 5 \times 10^{-8}$, a Bonferroni-type correction for about one million independent common-variant tests.
- **Manhattan plots** display $-\log_{10}(p)$ by genomic position.
- **Quantile-quantile plots** and the **genomic inflation factor** ($\lambda_{GC}$) check for population stratification.
- **Principal components** of genotype data and mixed models control for ancestry and relatedness.
- **Fine-mapping** and **colocalization** analyses attempt to identify the causal variant among correlated (linkage disequilibrium) neighbors.

| Approach | Population | Resolution | Typical use |
| --- | --- | --- | --- |
| Linkage QTL mapping | Experimental crosses or pedigrees | Low (several to tens of cM) | Model organisms, crops |
| Association mapping (GWAS) | Unrelated individuals or diverse panels | Higher (limited by linkage disequilibrium) | Humans, crops, livestock |
| Candidate gene study | Any | Targeted | Historical; prone to false positives |
| Whole-genome sequencing association | Large cohorts | Highest | Rare variants |

#### Missing Heritability

For many traits, the combined effect of genome-wide significant variants explains less variance than family-based heritability estimates indicate. Proposed explanations include many variants with effects too small to detect, rare variants poorly tagged by arrays, structural variants, gene-gene interactions, overestimation of twin-based heritability, and shared-environment confounding. [Inference] The relative importance of these explanations is still debated. Methods using all common SNPs jointly (for example GCTA) capture a larger share of heritability than the sum of significant hits.

### Polygenic Risk Scores

A **polygenic risk score (PRS)** summarizes an individual's inherited propensity for a trait or disease by summing the effects of many variants:

$$\text{PRS}_j = \sum_{i=1}^{M} \hat{\beta}_i\, g_{ij}$$

where $\hat{\beta}_i$ is the estimated effect of variant $i$ from a GWAS, $g_{ij}$ is the number of effect alleles (0, 1, or 2) individual $j$ carries, and $M$ is the number of variants included.

**Properties and caveats:**

- A PRS is a probabilistic estimate, not a diagnosis.
- Predictive accuracy is typically measured as the incremental $R^2$ for quantitative traits or the area under the receiver operating characteristic curve (AUC) for binary traits.
- Accuracy is generally lower in populations that differ in ancestry from the GWAS discovery sample, because of differences in allele frequencies and linkage disequilibrium patterns.
- Environmental and social factors, which a PRS does not capture, are often as important as genetic risk.
- Methods for building a PRS include clumping and thresholding, LDpred, PRS-CS, and lassosum. [Inference] Relative performance varies by trait and dataset.

### Code Examples

Library behavior and output formatting can vary slightly across versions.

**Example:** F2 phenotype distribution for $n$ additive loci.

```python
from math import comb

def f2_distribution(n_loci):
    """Binomial distribution of contributing alleles among F2 progeny
    from an F1 heterozygous at n unlinked, equal, additive loci."""
    total = 4 ** n_loci
    return [comb(2 * n_loci, k) / total for k in range(2 * n_loci + 1)]

for n in (1, 2, 3):
    dist = f2_distribution(n)
    counts = [comb(2 * n, k) for k in range(2 * n + 1)]
    print(f"n = {n}: ratio {':'.join(map(str, counts))}, "
          f"extreme fraction = {dist[0]:.5f} (1/{4 ** n})")
```

**Output**



```
n = 1: ratio 1:2:1, extreme fraction = 0.25000 (1/4)
n = 2: ratio 1:4:6:4:1, extreme fraction = 0.06250 (1/16)
n = 3: ratio 1:6:15:20:15:6:1, extreme fraction = 0.01562 (1/64)
```

**Example:** Simulating a polygenic trait and showing that the phenotype becomes approximately normal.

```python
import numpy as np

rng = np.random.default_rng(1)       # results vary with the seed

def simulate(n_loci, n_individuals, effect=1.0, env_sd=1.0):
    # Allele frequency 0.5 at each locus; genotype = 0, 1, or 2 contributing alleles
    genotypes = rng.binomial(2, 0.5, size=(n_individuals, n_loci))
    genetic_value = effect * genotypes.sum(axis=1)
    env = rng.normal(0, env_sd, n_individuals)
    return genetic_value, genetic_value + env

for n_loci in (1, 5, 50):
    g, p = simulate(n_loci, 50_000)
    h2 = g.var() / p.var()
    skew = ((p - p.mean()) ** 3).mean() / p.std() ** 3
    print(f"loci = {n_loci:2d}: Var(G) = {g.var():6.2f}, Var(P) = {p.var():6.2f}, "
          f"H2 = {h2:.2f}, skewness = {skew:+.3f}")
```

**Output**

Values vary slightly with the seed. A typical run is close to:



```
loci =  1: Var(G) =   0.50, Var(P) =   1.50, H2 = 0.33, skewness = +0.00x
loci =  5: Var(G) =   2.50, Var(P) =   3.50, H2 = 0.71, skewness = +0.00x
loci = 50: Var(G) =  25.0x, Var(P) =  26.0x, H2 = 0.96, skewness = +0.00x
```

Because each locus contributes a variance of $2pq\,a^2 = 0.5$ (with $p = q = 0.5$ and $a = 1$), the genetic variance scales linearly with the number of loci, while the environmental variance stays at 1.

**Example:** Heritability from variance components and the breeder's equation.

```python
def heritabilities(v_a, v_d, v_i, v_e):
    v_g = v_a + v_d + v_i
    v_p = v_g + v_e
    return v_g / v_p, v_a / v_p

H2, h2 = heritabilities(v_a=20, v_d=6, v_i=2, v_e=12)
print(f"H2 = {H2:.2f}, h2 = {h2:.2f}")

population_mean, selected_mean = 16.0, 20.0
S = selected_mean - population_mean
R = h2 * S
print(f"S = {S:.1f}, R = {R:.2f}, next-generation mean = {population_mean + R:.2f}")
```

**Output**



```
H2 = 0.70, h2 = 0.50
S = 4.0, R = 2.00, next-generation mean = 18.00
```

**Example:** Computing a polygenic risk score.

```python
import numpy as np

# Effect sizes (betas) for 5 variants from a hypothetical GWAS
betas = np.array([0.12, -0.05, 0.30, 0.08, -0.20])

# Allele counts (0, 1, 2) for three individuals across the same variants
genotypes = np.array([
    [2, 0, 1, 1, 0],
    [0, 1, 0, 2, 2],
    [1, 1, 2, 0, 1],
])

prs = genotypes @ betas
standardized = (prs - prs.mean()) / prs.std()

for i, (raw, z) in enumerate(zip(prs, standardized), start=1):
    print(f"individual {i}: PRS = {raw:+.2f}, z = {z:+.2f}")
```

**Output**



```
individual 1: PRS = +0.62, z = +1.37
individual 2: PRS = -0.29, z = -1.07
individual 3: PRS = +0.47, z = +0.00
```

The third z-score is near 0 only by coincidence of this small example. In practice, a PRS is standardized against a large reference population, not three individuals.

**Example:** Estimating heritability from twin correlations.

```python
def falconer(r_mz, r_dz):
    h2 = 2 * (r_mz - r_dz)          # additive genetic
    c2 = 2 * r_dz - r_mz            # shared environment
    e2 = 1 - r_mz                   # unique environment
    return h2, c2, e2

h2, c2, e2 = falconer(r_mz=0.85, r_dz=0.50)
print(f"h2 = {h2:.2f}, c2 = {c2:.2f}, e2 = {e2:.2f}, sum = {h2 + c2 + e2:.2f}")
```

**Output**



```
h2 = 0.70, c2 = 0.15, e2 = 0.15, sum = 1.00
```

### Statistical Tools for Polygenic Traits

| Tool | Purpose |
| --- | --- |
| Mean, variance, standard deviation | Describe the distribution of a trait |
| Normal and binomial distributions | Model phenotype and genotype class frequencies |
| Correlation and regression | Quantify resemblance between relatives and heritability |
| Analysis of variance (ANOVA) | Partition variance among genotype, environment, and interaction |
| Chi-square and likelihood ratio tests | Compare observed and expected class counts |
| Mixed linear models | Account for relatedness and population structure |
| Bayesian and penalized regression | Estimate many small effects simultaneously |
| Permutation tests | Establish significance thresholds for QTL scans |

### Environmental Effects and Gene-Environment Interplay

- **Norm of reaction:** the range of phenotypes a single genotype produces across environments. Parallel norms indicate no gene-by-environment interaction, whereas crossing or diverging norms indicate interaction.
- **Gene-by-environment interaction ($G \times E$):** the effect of genotype differs among environments. The variance model becomes $V_P = V_G + V_E + V_{G\times E}$.
- **Gene-environment correlation:** genotypes are not randomly distributed across environments, for example when parents provide both genes and the home environment.
- **Phenotypic plasticity:** the ability of one genotype to produce different phenotypes under different conditions.
- **Canalization:** developmental buffering that reduces phenotypic variation despite genetic or environmental perturbation.

### Related Phenomena and Common Misconceptions

- **Polygenic inheritance versus pleiotropy:** polygenic inheritance is many genes affecting one trait, and pleiotropy is one gene affecting many traits.
- **Polygenic inheritance versus epistasis:** epistasis is an interaction between specific genes that masks or modifies phenotype, whereas polygenic effects are often approximately additive. Epistasis can also contribute to polygenic traits.
- **Polygenic inheritance versus blending inheritance:** continuous variation looks like blending, but alleles remain discrete and segregate, so extreme parental phenotypes reappear in the F2.
- **Polygenic inheritance versus incomplete dominance:** incomplete dominance involves one gene with an intermediate heterozygote, and gives a small number of discrete classes (1:2:1), not a continuous distribution.
- **Polygenic inheritance versus multiple alleles:** multiple alleles are many variants of one gene, while polygenic traits involve many genes.
- **Polygenic versus Mendelian disease:** a Mendelian disease results from a single high-impact variant, and multifactorial disease results from many variants plus environment. The distinction is a continuum, because some Mendelian disease severity is modified by polygenic background.
- **Misconception:** "High heritability means the trait is fixed or not environmentally modifiable." Heritability describes variance in a particular population and environment, and does not forbid environmental change.
- **Misconception:** "Heritability tells how much of an individual's trait is due to genes." It applies to populations, not individuals.
- **Misconception:** "A polygenic score predicts outcomes deterministically." It gives probabilistic information and is limited by ancestry, environment, and the amount of variance captured.
- **Misconception:** "Continuous variation disproves Mendelian inheritance." Fisher's 1918 analysis showed that many Mendelian loci produce continuous variation.
- **Misconception:** "Each polygene has an identical effect." Real effect sizes vary widely, with a few larger effects and many tiny ones.

### Practical Applications

- **Plant and animal breeding:** the breeder's equation guides selection for yield, growth, and milk production. Marker-assisted selection and **genomic selection** predict breeding values from genome-wide markers without phenotyping every individual.
- **Human medicine:** polygenic risk scores are being studied for risk stratification in coronary artery disease, breast cancer, and diabetes, in combination with clinical risk factors. [Inference] Clinical utility and equity across ancestries are still under evaluation.
- **Genetic counseling:** recurrence risks for multifactorial conditions are empirical and are usually lower than Mendelian risks, and they rise with the number of affected relatives and the severity.
- **Evolutionary biology:** polygenic adaptation, in which many small allele frequency shifts produce large phenotypic change, has been proposed for traits such as human height differences across populations. [Inference] Interpretation is sensitive to population stratification in the underlying studies.
- **Conservation genetics:** quantitative variation in fitness-related traits determines the capacity of populations to adapt to changing environments.
- **Forensic and ancestry inference:** pigmentation and facial traits are being predicted from sets of variants, with probabilistic accuracy.
- **Crop improvement:** QTL for yield, disease resistance, and stress tolerance are introgressed from wild relatives into elite varieties.

### Ethical and Interpretive Considerations

- Polygenic scores and heritability estimates are frequently misinterpreted as measures of genetic determinism, so careful communication is needed.
- Scores derived mostly from European-ancestry cohorts perform less accurately in other populations, which could widen health disparities if used uncritically.
- Heritability within a group does not explain average differences between groups, since environments and allele frequencies can differ.
- Use of embryo polygenic screening raises scientific and ethical questions about predictive validity, the magnitude of expected gains, and societal effects. [Unverified] Claims of large gains from such screening should be examined against published modeling studies.

### Summary Table

| Property | Polygenic inheritance |
| --- | --- |
| Definition | Many genes contribute small effects to one trait |
| Phenotype distribution | Continuous, approximately normal |
| Segregation and assortment | Normal (Mendel's laws hold at every locus) |
| F2 ratio for $n$ equal additive loci | Binomial with $2n+1$ classes (for example 1:4:6:4:1 for $n=2$) |
| Fraction resembling each extreme parent | $1/4^n$ |
| Environmental influence | Substantial, with $V_P = V_G + V_E$ |
| Variance components | $V_A$, $V_D$, $V_I$, $V_E$ |
| Heritability | $H^2 = V_G/V_P$, $h^2 = V_A/V_P$ |
| Response to selection | $R = h^2 S$ |
| Mapping approaches | QTL mapping, GWAS, polygenic scores |
| Classic examples | Wheat kernel color, human height, skin pigmentation, blood pressure |
| Typical caveats | Population-specific heritability, missing heritability, ancestry bias in scores |

**Conclusion**

Polygenic inheritance explains how smooth, continuous variation arises from discrete Mendelian factors. Many loci, each obeying the laws of segregation and independent assortment, add small effects to a trait, and environmental variation blurs the genotype classes into a bell-shaped distribution. The framework of variance partitioning, heritability, and the breeder's equation turns this idea into quantitative tools for predicting resemblance between relatives and the response to selection. Modern methods such as QTL mapping, GWAS, and polygenic risk scores identify specific loci and estimate genetic propensity, although they remain limited by small effect sizes, population specificity, and environmental influence. Polygenic inheritance is therefore an extension of Mendelian genetics, not an exception to it.

**Related Topics**

- Quantitative genetics and variance components
- Heritability estimation and twin studies
- Genome-wide association studies and Manhattan plots
- Quantitative trait locus mapping
- Polygenic risk scores and their limitations
- Gene-by-environment interaction and norms of reaction
- Epistasis and gene interaction
- Pleiotropy and genetic correlation
- Multifactorial disease and the liability-threshold model
- Genomic selection in plant and animal breeding
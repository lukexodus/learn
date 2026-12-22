## Heritability


**Heritability** is a population-level statistic that describes the proportion of phenotypic variation in a trait that is attributable to genetic variation among individuals in a particular population, in a particular environment, at a particular time. It is a ratio of variances, so it is dimensionless and ranges from 0 to 1. Heritability does not describe how strongly genes determine a trait in any single individual, and it does not describe how much of a trait is "caused by" genes.

Heritability extends Mendel's rules. Mendel studied discrete traits controlled by single genes. Heritability applies the same genetic principles to continuous (quantitative) traits influenced by many loci and the environment. It does not violate the **law of segregation** (the two alleles of a gene separate into different gametes) or the **law of independent assortment** (alleles of genes on different chromosomes are distributed to gametes independently). Every contributing locus still segregates and assorts normally. What changes is the level of analysis: instead of tracking alleles through crosses, heritability partitions the observed variance of a trait into genetic and nongenetic components and uses the resemblance among relatives to estimate them.

### Definition and Core Concepts

- **Phenotype ($P$):** the measured value of a trait in an individual.
- **Genotypic value ($G$):** the average phenotype of individuals sharing a given genotype across the range of environments considered.
- **Environmental deviation ($E$):** the part of the phenotype not explained by genotype, including nutrition, climate, developmental noise, and measurement error.
- **Phenotypic variance ($V_P$):** the total variance of the trait in the population.
- **Genetic variance ($V_G$):** the variance among genotypic values.
- **Additive genetic variance ($V_A$):** the variance of breeding values, arising from the average effects of alleles. It is the component that parents reliably pass to offspring.
- **Dominance variance ($V_D$):** variance arising from interactions between alleles at the same locus.
- **Epistatic variance ($V_I$):** variance arising from interactions between alleles at different loci.
- **Environmental variance ($V_E$):** variance arising from nongenetic factors.
- **Breeding value:** the sum of the average effects of an individual's alleles, which determines the mean phenotype of its offspring.
- **Broad-sense heritability ($H^2$):** the proportion of phenotypic variance due to all genetic variance.
- **Narrow-sense heritability ($h^2$):** the proportion of phenotypic variance due to additive genetic variance.
- **Realized heritability:** heritability estimated from the observed response to artificial or natural selection.
- **Repeatability ($R$):** the correlation between repeated measurements of the same individual, an upper bound on broad-sense heritability for that trait in many designs.

**Key Points**

- Heritability is a property of a trait in a specific population and environment, not a fixed property of the trait.
- Broad-sense heritability uses all genetic variance, and narrow-sense heritability uses only additive variance.
- Narrow-sense heritability determines the response to selection and the resemblance between parents and offspring.
- High heritability does not mean a trait is immutable, genetically determined for an individual, or unaffected by environment.
- Heritability within a population cannot explain average differences between populations.
- Estimates depend on the method and its assumptions, so values from twin, family, breeding, and genomic designs can differ.

### Variance Partitioning

#### The Basic Model

An individual's phenotype is modeled as the sum of a genetic and an environmental contribution:

$$P = G + E$$

If $G$ and $E$ are uncorrelated, the phenotypic variance is the sum of their variances:

$$V_P = V_G + V_E$$

The genetic variance is further divided into three components:

$$V_G = V_A + V_D + V_I$$

so the full partition is:

$$V_P = V_A + V_D + V_I + V_E$$

If genotype and environment interact (the effect of a genotype depends on the environment) or are correlated (genotypes are nonrandomly distributed across environments), additional terms appear:

$$V_P = V_G + V_E + V_{G\times E} + 2\,\text{Cov}(G,E)$$

| Component | Symbol | Source | Reliably transmitted to offspring? |
| --- | --- | --- | --- |
| Additive genetic | $V_A$ | Average effects of alleles | Yes |
| Dominance | $V_D$ | Allele interactions within loci | No (allele combinations are broken up each generation) |
| Epistatic | $V_I$ | Interactions between loci | No |
| Environmental | $V_E$ | Nongenetic factors | No |
| Gene-by-environment interaction | $V_{G\times E}$ | Genotype-dependent response to environment | No |

#### Variance Components at a Single Locus

For a biallelic locus with allele frequencies $p$ and $q = 1 - p$, additive effect $a$ (half the difference between homozygotes), and dominance deviation $d$, the genotypic values are $+a$, $d$, and $-a$ for $AA$, $Aa$, and $aa$. Under Hardy–Weinberg proportions:

$$V_A = 2pq\left[a + d(q - p)\right]^2, \qquad V_D = (2pqd)^2$$

The **average effect of an allele substitution** is:

$$\alpha = a + d(q - p)$$

so that $V_A = 2pq\alpha^2$. For a trait controlled by many independent loci with additive and dominance effects, the variances sum across loci.

**Worked example:** A locus with $p = q = 0.5$, $a = 2$, and $d = 1$ gives $\alpha = 2 + 1(0) = 2$, so:

$$V_A = 2(0.5)(0.5)(2)^2 = 2.0, \qquad V_D = \left(2 \times 0.5 \times 0.5 \times 1\right)^2 = 0.25$$

Dominance contributes to genetic variance, but the variance that parents transmit is the additive part.

**Worked example (allele frequency dependence):** With $a = 2$ and $d = 2$ (complete dominance), $p = 0.1$:

$$\alpha = 2 + 2(0.9 - 0.1) = 3.6, \qquad V_A = 2(0.1)(0.9)(3.6)^2 = 2.33$$

At $p = 0.5$ with the same effects, $\alpha = 2$ and $V_A = 2.0$. Heritability therefore changes with allele frequency even when allelic effects stay constant.

```mermaid
flowchart TD
    VP["Phenotypic variance VP"] --> VG["Genetic variance VG"]
    VP --> VE["Environmental variance VE"]
    VG --> VA["Additive VA"]
    VG --> VD["Dominance VD"]
    VG --> VI["Epistatic VI"]
    VA --> H2n["Narrow-sense heritability h2 = VA / VP"]
    VG --> H2b["Broad-sense heritability H2 = VG / VP"]
    VP --> H2n
    VP --> H2b
```

### Definitions of Heritability

#### Broad-Sense Heritability

$$H^2 = \frac{V_G}{V_P}$$

It indicates how much of the phenotypic variance is attributable to genetic differences of any kind. It is most useful for clonal or inbred lines, where the full genotype is reproduced.

#### Narrow-Sense Heritability

$$h^2 = \frac{V_A}{V_P}$$

It indicates how much of the phenotypic variance is attributable to the additive effects of alleles. It predicts the resemblance between parents and offspring and the response to selection.

| Measure | Symbol | Numerator | Best for |
| --- | --- | --- | --- |
| Broad-sense | $H^2$ | $V_G = V_A + V_D + V_I$ | Clonal or inbred line evaluation, overall genetic contribution |
| Narrow-sense | $h^2$ | $V_A$ | Predicting selection response in sexually reproducing populations |
| Realized | $h^2_{\text{real}}$ | Observed response | Empirical check from selection experiments |
| SNP-based | $h^2_{\text{SNP}}$ | Variance explained by genotyped SNPs | Genomic studies of unrelated individuals |

The ordering $h^2 \le H^2$ always holds, because $V_A \le V_G$.

#### Heritability on the Observed and Liability Scales

For binary traits such as presence or absence of a disease, heritability can be computed on the observed 0/1 scale or on the **liability scale**, which assumes an underlying normally distributed liability with a threshold. The observed-scale value depends on population prevalence, so the liability-scale value is usually reported for comparison across studies. A standard transformation from observed-scale heritability $h^2_o$ to liability-scale heritability $h^2_l$ is:

$$h^2_l = h^2_o\,\frac{K(1-K)}{z^2}$$

where $K$ is the population prevalence and $z$ is the height of the standard normal density at the threshold $t$ with $P(Z > t) = K$. When cases are oversampled in a study, a further correction for the ratio of cases in the sample to prevalence is used. [Inference] The exact correction depends on the study design.

### Estimating Heritability

```mermaid
flowchart LR
    A["Heritability estimation"] --> B["Resemblance among relatives"]
    A --> C["Selection experiments"]
    A --> D["Variance components from mixed models"]
    A --> E["Genomic methods"]
    B --> B1["Parent-offspring regression"]
    B --> B2["Sibling and half-sibling analysis"]
    B --> B3["Twin and adoption studies"]
    C --> C1["Realized heritability h2 = R / S"]
    D --> D1["Animal model with pedigree"]
    E --> E1["GCTA / GREML"]
    E --> E2["LD score regression"]
    E --> E3["Sibling regression, RDR"]
```

#### Resemblance Among Relatives

Relatives share a known fraction of their genes, so the covariance between their phenotypes depends on the genetic variance components. For a pair of relatives, the expected covariance is:

$$\text{Cov}(P_1, P_2) = r\,V_A + u\,V_D + \dots + \text{Cov}_E$$

where $r$ is the coefficient of relationship (twice the kinship coefficient) and $u$ is the probability that the pair share both alleles at a locus identical by descent.

| Relationship | $r$ | Expected phenotypic covariance (no shared environment) |
| --- | --- | --- |
| Monozygotic twins | 1 | $V_A + V_D + V_I$ (that is, $V_G$) |
| Parent and offspring | 1/2 | $\tfrac{1}{2}V_A$ |
| Full siblings | 1/2 | $\tfrac{1}{2}V_A + \tfrac{1}{4}V_D$ |
| Half siblings | 1/4 | $\tfrac{1}{4}V_A$ |
| Dizygotic twins | 1/2 | $\tfrac{1}{2}V_A + \tfrac{1}{4}V_D$ |
| First cousins | 1/8 | $\tfrac{1}{8}V_A$ |

#### Parent-Offspring Regression

The regression of offspring phenotype on the **mid-parent value** (the average of the two parents) has slope equal to narrow-sense heritability:

$$b_{O\overline{P}} = h^2$$

For regression on a single parent, the slope is half the heritability:

$$b_{OP} = \tfrac{1}{2}h^2 \;\Rightarrow\; h^2 = 2\,b_{OP}$$

**Worked example:** Regressing offspring height on one parent's height gives $b = 0.35$, so $h^2 = 0.70$.

This method requires that parents and offspring be raised in uncorrelated environments, since shared environment inflates the slope.

#### Sibling Analysis

A half-sibling design (for example, many sires each mated to several dams) estimates $V_A$ from the among-sire variance component:

$$\hat{h}^2 = \frac{4\,\sigma^2_{\text{sire}}}{\sigma^2_{\text{sire}} + \sigma^2_{\text{dam(sire)}} + \sigma^2_{\text{within}}}$$

For full siblings, the among-family variance component equals $\tfrac{1}{2}V_A + \tfrac{1}{4}V_D$ plus shared-environment variance, so full-sib estimates are an upper bound on $h^2$ when dominance and common environment are present.

#### Twin Studies

Monozygotic (MZ) twins share essentially all segregating alleles, and dizygotic (DZ) twins share on average half. Comparing the correlations $r_{MZ}$ and $r_{DZ}$ allows a partition of variance into additive genetic ($A$), shared environment ($C$), and unique environment ($E$) components. This is the **ACE model**.

**Falconer's formulas:**

$$h^2 \approx 2\left(r_{MZ} - r_{DZ}\right), \qquad c^2 \approx 2r_{DZ} - r_{MZ}, \qquad e^2 \approx 1 - r_{MZ}$$

**Worked example:** $r_{MZ} = 0.80$ and $r_{DZ} = 0.45$:

- $h^2 \approx 2(0.80 - 0.45) = 0.70$
- $c^2 \approx 2(0.45) - 0.80 = 0.10$
- $e^2 \approx 1 - 0.80 = 0.20$
- The components sum to 1.00.

[Inference] These formulas rely on the **equal environments assumption** (MZ and DZ pairs share environments to the same degree), additivity, no assortative mating, and no gene-environment correlation. Violations can bias the estimates. For example, dominance or epistasis can inflate $h^2$ when $r_{MZ} > 2r_{DZ}$, and assortative mating can inflate DZ correlations and reduce the estimate. Structural equation modeling fits ACE, ADE, and extended models and compares their fit using the likelihood and information criteria.

#### Adoption Studies

Adoption designs compare adoptees with their biological relatives (who share genes but not rearing environment) and with their adoptive relatives (who share environment but not genes). They separate genetic from shared-environment effects when adoptive placement is not selective. [Inference] Selective placement and prenatal environment can bias results.

#### Selection Experiments and Realized Heritability

If a population is selected for a trait, the observed response to selection $R$ relative to the selection differential $S$ gives the realized heritability:

$$h^2_{\text{real}} = \frac{R}{S}$$

**Worked example:** Parents with mean 24 g are selected from a population with mean 20 g, so $S = 4$ g. The offspring mean is 22.6 g, so $R = 2.6$ g and $h^2_{\text{real}} = 2.6/4 = 0.65$.

#### Mixed Models and the Animal Model

The **animal model** (a linear mixed model) estimates variance components using all pedigree relationships simultaneously:

$$\mathbf{y} = \mathbf{X}\mathbf{b} + \mathbf{Z}\mathbf{a} + \mathbf{e}, \qquad \mathbf{a}\sim N\left(0, \mathbf{A}\sigma_A^2\right), \quad \mathbf{e}\sim N\left(0, \mathbf{I}\sigma_e^2\right)$$

where $\mathbf{y}$ is the vector of phenotypes, $\mathbf{b}$ are fixed effects (such as sex or age), $\mathbf{a}$ are random additive genetic effects, and $\mathbf{A}$ is the numerator relationship matrix derived from the pedigree. Heritability is:

$$h^2 = \frac{\sigma^2_A}{\sigma^2_A + \sigma^2_e}$$

Common environmental and maternal effects can be added as extra random effects. This model uses variance components estimated by restricted maximum likelihood (REML) and is standard in animal breeding and wild population studies.

#### Genomic Estimation of Heritability

Genomic methods replace pedigree relationships with genome-wide marker data.

- **GREML (GCTA):** replaces $\mathbf{A}$ with a genomic relationship matrix $\mathbf{G}$ computed from SNPs in unrelated individuals. The estimate is the SNP-based heritability $h^2_{\text{SNP}}$, which reflects variance tagged by common SNPs.
- **LD score regression:** uses GWAS summary statistics. The relationship between association statistics and each SNP's LD score gives both the heritability and the contribution of confounding:

$$\mathbb{E}\left[\chi^2_j\right] = \frac{N h^2}{M}\,\ell_j + N a + 1$$

where $N$ is the sample size, $M$ is the number of SNPs, $\ell_j$ is the LD score of SNP $j$, $h^2$ is the SNP heritability, and $a$ captures confounding such as population stratification. [Inference] Estimates depend on the LD reference and on model assumptions about the distribution of effects.

- **Whole-genome sequence-based and relatedness-based estimates:** methods such as GREML-LDMS, and relatedness-disequilibrium regression (RDR) with close relatives, aim to capture rare variants and reduce confounding by population structure and indirect genetic effects.
- **Within-family GWAS and sibling regression:** use differences between siblings, who share parental environment, to reduce confounding.

| Method | Data | What it estimates | Main caution |
| --- | --- | --- | --- |
| Twin ACE model | MZ and DZ twin pairs | $h^2$, $c^2$, $e^2$ | Equal environments, additivity |
| Parent-offspring regression | Parent and offspring phenotypes | $h^2$ | Shared environment inflates slope |
| Sibling analysis | Full- and half-sib families | $h^2$ (upper bound for full sibs) | Dominance and common environment |
| Animal model (REML) | Phenotypes and pedigree | $h^2$ and other components | Pedigree accuracy |
| Realized heritability | Selection experiment | $h^2_{\text{real}}$ | Drift, inbreeding, and correlated responses |
| GREML / GCTA | Unrelated individuals, SNPs | $h^2_{\text{SNP}}$ | Excludes variants not tagged by SNPs; sensitive to model |
| LD score regression | GWAS summary statistics | $h^2_{\text{SNP}}$ | Needs matching LD reference |
| RDR and within-family methods | Related individuals with genotypes | Direct-effect heritability | Needs large samples of relatives |

### Standard Error of Heritability Estimates

Heritability estimates carry sampling error that depends on design and sample size. As an approximation for a twin design, the standard error of $h^2 = 2(r_{MZ} - r_{DZ})$ is:

$$\text{SE}(h^2) \approx 2\sqrt{\text{Var}(r_{MZ}) + \text{Var}(r_{DZ})}, \qquad \text{Var}(r) \approx \frac{(1 - r^2)^2}{n - 1}$$

where $n$ is the number of pairs of that type.

**Worked example:** With 300 MZ pairs ($r = 0.80$) and 300 DZ pairs ($r = 0.45$):

- $\text{Var}(r_{MZ}) \approx (1 - 0.64)^2/299 = 0.1296/299 \approx 0.000433$
- $\text{Var}(r_{DZ}) \approx (1 - 0.2025)^2/299 = 0.6360/299 \approx 0.002127$
- $\text{SE}(h^2) \approx 2\sqrt{0.000433 + 0.002127} = 2\sqrt{0.00256} \approx 0.10$

The estimate $h^2 \approx 0.70$ has a standard error of about 0.10, so a 95% confidence interval is roughly 0.50 to 0.90. Estimates from half-sib and parent-offspring designs similarly require hundreds to thousands of individuals for precise results.

### Response to Selection: The Breeder's Equation

Narrow-sense heritability links the selection differential $S$ to the expected response $R$ in one generation:

$$R = h^2 S$$

The selection differential can be written using the selection intensity $i$ (the standardized selection differential) and the phenotypic standard deviation $\sigma_P$:

$$S = i\,\sigma_P \quad\Rightarrow\quad R = i\,h^2\,\sigma_P = i\,h\,\sigma_A$$

For truncation selection, $i$ depends on the fraction of the population selected.

| Proportion selected | Selection intensity $i$ (approx., large population, normal trait) |
| --- | --- |
| 50% | 0.80 |
| 20% | 1.40 |
| 10% | 1.75 |
| 5% | 2.06 |
| 1% | 2.67 |

**Worked example:** A trait has $h^2 = 0.40$, $\sigma_P = 5$ units, and the top 10% are selected ($i = 1.75$):

$$R = 1.75 \times 0.40 \times 5 = 3.5 \text{ units per generation}$$

#### Multi-Trait Selection and the Multivariate Breeder's Equation

For several correlated traits, the response vector is:

$$\Delta\bar{\mathbf{z}} = \mathbf{G}\,\mathbf{P}^{-1}\,\mathbf{S} = \mathbf{G}\,\boldsymbol{\beta}$$

where $\mathbf{G}$ is the additive genetic variance–covariance matrix, $\mathbf{P}$ is the phenotypic variance–covariance matrix, $\mathbf{S}$ is the vector of selection differentials, and $\boldsymbol{\beta} = \mathbf{P}^{-1}\mathbf{S}$ is the vector of selection gradients. Genetic correlations among traits (for example from pleiotropy or linkage disequilibrium) can produce correlated responses and constrain evolution.

#### Genetic Correlation

$$r_G = \frac{\text{Cov}_A(X, Y)}{\sqrt{V_A(X)\,V_A(Y)}}$$

The correlated response in trait $Y$ to selection on trait $X$ is:

$$CR_Y = i\,h_X\,h_Y\,r_G\,\sigma_{P_Y}$$

### Evolutionary Meaning of Heritability

- **Evolvability:** the potential for evolutionary change depends on the amount of additive genetic variance. Heritability alone can be misleading, because a trait with a high heritability and a small total variance may be less evolvable than a trait with lower heritability and large variance. **Coefficient of additive genetic variation** and **evolvability** ($I_A = V_A/\bar{z}^2$) are mean-standardized measures that are more comparable across traits.
- **Fisher's fundamental theorem of natural selection:** the rate of increase in mean fitness equals the additive genetic variance in fitness. Fitness traits therefore tend to have lower heritability but not necessarily lower additive variance, because they have large environmental and nonadditive components. [Inference] Empirical studies typically find lower heritability for life-history and fitness traits than for morphological traits.
- **Genetic variance is depleted by selection but replenished by mutation and migration:** these forces together set the equilibrium amount of heritable variation.

### Typical Heritability Values

Values vary by population, environment, and method. The following figures are approximate ranges reported in the literature, and they do not represent fixed constants.

| Trait | Organism | Approximate heritability | Notes |
| --- | --- | --- | --- |
| Height | Human | About 0.7 to 0.9 in well-nourished populations | Twin and family studies; SNP-based estimates are lower, near 0.4 to 0.6 |
| Body mass index | Human | About 0.4 to 0.7 | Twin studies; sensitive to environment |
| Blood pressure | Human | About 0.3 to 0.5 | Varies with age and measurement |
| Type 2 diabetes liability | Human | About 0.3 to 0.7 | Estimates differ by study design |
| Schizophrenia liability | Human | About 0.6 to 0.8 | Twin studies; SNP-based estimates are lower |
| Fingerprint ridge count | Human | Above 0.9 | Highly heritable |
| Milk yield | Dairy cattle | About 0.25 to 0.35 | Selection responds strongly because of large populations and accurate evaluation |
| Litter size | Pigs | About 0.05 to 0.15 | Low heritability, a fitness-related trait |
| Egg production | Chickens | About 0.1 to 0.3 |  |
| Body weight | Mouse | About 0.3 to 0.5 | Laboratory conditions |
| Grain yield | Maize | About 0.2 to 0.5 (per plot, varies by trial) | Strongly affected by environment |
| Plant height | Maize, wheat | About 0.6 to 0.9 | Often high |
| Beak depth | Darwin's finches | About 0.6 to 0.9 | Natural population; high heritability used in selection response studies |
| Clutch size | Wild birds | About 0.2 to 0.4 | Life-history trait |

Traits closely connected to fitness (such as fecundity and survival) usually show lower heritability than morphological traits, because they integrate many sources of environmental variation and because selection has depleted additive variance.

### Heritability in Practice: Worked Examples

**Example 1: Estimating $H^2$ from inbred lines.** A set of genetically uniform inbred lines is grown in a replicated trial. The variance among line means after accounting for replication is $V_G = 12$ and the within-line (environmental) variance is $V_E = 8$.

$$H^2 = \frac{12}{12 + 8} = 0.60$$

For a trial with $r$ replicates per line, the **entry-mean heritability** commonly used in plant breeding is:

$$H^2_{\text{mean}} = \frac{\sigma^2_G}{\sigma^2_G + \sigma^2_{G\times E}/e + \sigma^2_\varepsilon/(er)}$$

where $e$ is the number of environments and $r$ is the number of replicates per environment. Adding replicates and environments increases $H^2_{\text{mean}}$ without changing the biology of the trait.

**Example 2: Heritability changes with the environment.** Suppose a trait has $V_G = 10$ in two environments. In a controlled environment $V_E = 5$, and in a variable field environment $V_E = 20$.

- Controlled: $H^2 = 10/15 = 0.67$
- Field: $H^2 = 10/30 = 0.33$

The genetic variance is the same, and heritability differs because the environmental variance differs.

**Example 3: Heritability is not about individuals.** Height has a heritability of about 0.8 in a well-fed population. This does not mean that 80% of any individual's height comes from genes. It means 80% of the height differences among people in that population are associated with genetic differences. Average height has risen by many centimeters over the past century in many countries because of improved nutrition and health, without large changes in allele frequencies.

### Code Examples

Library behavior and output formatting can vary slightly across versions.

**Example:** Computing variance components and heritabilities.

```python
def heritabilities(v_a, v_d, v_i, v_e, v_ge=0.0):
    v_g = v_a + v_d + v_i
    v_p = v_g + v_e + v_ge
    return {"V_G": v_g, "V_P": v_p, "H2": v_g / v_p, "h2": v_a / v_p}

result = heritabilities(v_a=20, v_d=6, v_i=2, v_e=12)
for k, v in result.items():
    print(f"{k:>3s} = {v:.2f}")
```

**Output**



```
V_G = 28.00
V_P = 40.00
 H2 = 0.70
 h2 = 0.50
```

**Example:** Twin-based ACE estimates and approximate standard error.

```python
import math

def falconer(r_mz, r_dz, n_mz, n_dz):
    h2 = 2 * (r_mz - r_dz)
    c2 = 2 * r_dz - r_mz
    e2 = 1 - r_mz
    var_mz = (1 - r_mz ** 2) ** 2 / (n_mz - 1)
    var_dz = (1 - r_dz ** 2) ** 2 / (n_dz - 1)
    se_h2 = 2 * math.sqrt(var_mz + var_dz)
    return h2, c2, e2, se_h2

h2, c2, e2, se = falconer(r_mz=0.80, r_dz=0.45, n_mz=300, n_dz=300)
print(f"h2 = {h2:.2f} (SE ~ {se:.2f}), c2 = {c2:.2f}, e2 = {e2:.2f}, sum = {h2 + c2 + e2:.2f}")
```

**Output**



```
h2 = 0.70 (SE ~ 0.10), c2 = 0.10, e2 = 0.20, sum = 1.00
```

**Example:** Parent-offspring regression on simulated data.

```python
import numpy as np

rng = np.random.default_rng(21)       # results vary with the seed and sample size

n_loci, n_pairs = 100, 5000
true_h2 = 0.60

def phenotype_from_genotype(g, true_h2, rng):
    gv = g.sum(axis=1)
    va = gv.var()
    ve = va * (1 - true_h2) / true_h2
    return gv, gv + rng.normal(0, np.sqrt(ve), len(gv))

# Parents: random genotypes (allele frequency 0.5, 0/1/2 copies per locus)
mom = rng.binomial(2, 0.5, (n_pairs, n_loci))
dad = rng.binomial(2, 0.5, (n_pairs, n_loci))

# Offspring receive one allele from each parent at each locus
def gamete(g):
    return (rng.random(g.shape) < g / 2).astype(int)

kid = gamete(mom) + gamete(dad)

_, p_mom = phenotype_from_genotype(mom, true_h2, rng)
_, p_dad = phenotype_from_genotype(dad, true_h2, rng)
_, p_kid = phenotype_from_genotype(kid, true_h2, rng)

midparent = (p_mom + p_dad) / 2
slope = np.polyfit(midparent, p_kid, 1)[0]
slope_single = np.polyfit(p_mom, p_kid, 1)[0]
print(f"mid-parent slope = {slope:.2f} (estimates h2)")
print(f"single-parent slope = {slope_single:.2f}, doubled = {2 * slope_single:.2f}")
```

**Output**

Exact numbers vary with the seed. A typical run gives values near the simulated heritability of 0.6:



```
mid-parent slope = 0.6x (estimates h2)
single-parent slope = 0.3x, doubled = 0.6x
```

**Example:** Breeder's equation and response across generations.

```python
def breeders_response(h2, selection_differential):
    return h2 * selection_differential

mean = 100.0
h2 = 0.35
S = 12.0
for gen in range(1, 6):
    R = breeders_response(h2, S)
    mean += R
    print(f"generation {gen}: R = {R:.2f}, mean = {mean:.2f}")
```

**Output**



```
generation 1: R = 4.20, mean = 104.20
generation 2: R = 4.20, mean = 108.40
generation 3: R = 4.20, mean = 112.60
generation 4: R = 4.20, mean = 116.80
generation 5: R = 4.20, mean = 121.00
```

The constant response assumes that $h^2$ and $S$ stay the same each generation. In practice $h^2$ and the achievable $S$ decline over generations as additive variance is depleted by selection, drift, and linkage disequilibrium.

**Example:** Observed-scale to liability-scale conversion.

```python
from scipy.stats import norm

def liability_h2(h2_obs, prevalence):
    t = norm.isf(prevalence)           # threshold: P(Z > t) = K
    z = norm.pdf(t)
    return h2_obs * prevalence * (1 - prevalence) / z ** 2

for K in (0.01, 0.05, 0.20):
    print(f"K = {K:.2f}: h2_liability = {liability_h2(0.10, K):.3f}")
```

**Output**



```
K = 0.01: h2_liability = 0.183
K = 0.05: h2_liability = 0.217
K = 0.20: h2_liability = 0.270
```

### Limitations and Common Pitfalls in Estimation

- **Population specificity:** $h^2$ depends on allele frequencies and environmental variation, so it applies only to the sampled population and environment.
- **Environmental variance and measurement error:** noisy measurements inflate $V_E$ and lower the estimate. Better phenotyping raises heritability without changing the biology.
- **Gene-environment correlation and interaction:** these violate the additive $V_P = V_G + V_E$ model, and the apportionment of variance then becomes ambiguous.
- **Shared environment:** in family studies, common environment (including maternal effects) can be mistaken for genetic resemblance.
- **Assortative mating:** increases genetic similarity between spouses, raising genetic variance and DZ or sibling correlations, and altering twin-based estimates.
- **Dominance and epistasis:** inflate estimates from MZ-based designs and affect the interpretation of broad-sense heritability.
- **Indirect genetic effects and population stratification:** parental genotypes influence offspring through the environment they provide, and ancestry-correlated environments can confound GWAS-based estimates.
- **Dynastic effects:** in population-based genomic heritability estimates, indirect parental effects can be counted as direct heritability. Within-family designs help to separate them.
- **Missing heritability:** the gap between twin or family-based estimates and the heritability explained by genome-wide significant variants (see below).
- **Selection bias and sampling:** volunteers, selective placement, and ascertained case-control samples can bias estimates.
- **Scale dependence:** heritability depends on the scale of measurement. A log transformation of a skewed trait can change the variance components and the estimate.

### Missing Heritability

For many complex traits, the variance explained by the genome-wide significant variants from GWAS is smaller than the heritability estimated from twin and family studies. This gap is called **missing heritability**. The following hierarchy is typical for human height:

| Source | Approximate heritability for height | Interpretation |
| --- | --- | --- |
| Twin and family studies | About 0.8 | Includes all additive effects (and possibly some nonadditive effects and shared environment) |
| SNP heritability (all common SNPs jointly) | About 0.5 to 0.6 | Common variants tagged by array SNPs |
| Whole-genome sequence-based estimates | Approaches the pedigree estimate | Captures rare variants in addition to common variants |
| Genome-wide significant hits only (earlier GWAS) | Small fraction | Individual effects too small to pass the threshold at earlier sample sizes |

[Inference] Proposed explanations include many variants with effects too small to detect, rare variants poorly tagged by arrays, structural variants, gene-gene interactions, overestimated twin heritability (from violations of assumptions), and imperfect LD between causal variants and genotyped SNPs. The relative contribution of each explanation is still debated, and it varies by trait. As sample sizes have grown and sequence data have become more available, the gap for height has narrowed considerably.

### Heritability, Environment, and Change

- **Norm of reaction:** the function describing how the phenotype of a genotype changes across environments. Parallel norms of reaction across genotypes indicate additive genetic and environmental effects with no interaction, and crossing norms indicate $G\times E$.
- **High heritability does not imply immutability.** A trait with high heritability in one environment can be shifted substantially by environmental change, as in height with improved nutrition, or phenylketonuria with a low-phenylalanine diet, a condition with a clear genetic cause and a strongly environment-modifiable outcome.
- **Low heritability does not imply no genetic influence.** A trait can be strongly affected by a gene that is fixed in the population (no variance, so no heritability) or can have low heritability because of large environmental variance. For example, the number of fingers on a human hand is almost entirely developmentally determined by genes, but the variation among people is mostly environmental (accidents) because the genes do not vary, so the heritability of finger number is low. The same logic applies to species-typical traits such as having two eyes.
- **Between-group differences:** heritability within a group does not explain average differences between groups. A classic thought experiment is two handfuls of seeds from a genetically variable stock planted in two soils of different quality. Variation within each plot can be entirely genetic, while the average difference between plots is entirely environmental. [Inference] This principle follows from the definition of heritability as a within-population variance ratio.

### Related Phenomena and Common Misconceptions

- **Heritability versus inheritance:** inheritance is the transmission of genetic material from parents to offspring. Heritability is a statistic about variation within a population. A trait can be inherited (for example, five fingers) and have low heritability.
- **Heritability versus genetic determinism:** a high heritability does not mean that genes determine the trait in a fixed or individual sense.
- **Heritability versus familiality:** a trait can run in families because of shared environment (such as language or diet) without being heritable.
- **Heritability versus penetrance:** penetrance is the probability that a genotype produces a phenotype in an individual. Heritability is a population variance ratio.
- **Heritability versus repeatability:** repeatability is the correlation between repeated measures on the same individual, and it includes permanent environmental effects.
- **Heritability versus evolvability:** evolvability considers the magnitude of additive variance relative to the trait mean, and heritability relates additive variance to total variance.
- **Misconception:** "A heritability of 0.5 means half of a person's trait comes from genes and half from environment." Heritability describes variance in a population, not the contribution within an individual.
- **Misconception:** "Heritability is a fixed property of a trait." It changes with population, environment, age, and the method of estimation.
- **Misconception:** "High heritability means a trait cannot be changed by intervention." Environmental interventions can shift the mean substantially even when heritability is high.
- **Misconception:** "Heritability explains differences between groups." It does not, because it addresses variance within populations.
- **Misconception:** "Narrow-sense and broad-sense heritability are interchangeable." They differ by the nonadditive genetic variance, and they serve different purposes.
- **Misconception:** "Heritability of a disease equals the risk of inheriting the disease." Heritability does not give an individual's risk. Recurrence risk depends on the family history, the genetic architecture, and the environment.

### Practical Applications

- **Plant and animal breeding:** narrow-sense heritability predicts the response to selection. Low-heritability traits benefit from replicated trials, family-based selection, or genomic selection. Broad-sense heritability on a mean basis guides the design of field trials and choice of varieties.
- **Genomic prediction:** heritability bounds the achievable prediction accuracy of genomic selection and polygenic scores. The maximum accuracy for a quantitative trait approaches $\sqrt{h^2}$ for a predictor of breeding value or phenotypic value under ideal conditions.
- **Human genetics and medicine:** heritability estimates guide the choice of traits for gene discovery, and are used in power calculations for GWAS and in assessing the potential value of polygenic scores. [Inference] They do not themselves tell clinicians or patients about an individual's risk.
- **Behavioral and psychiatric genetics:** twin and genomic heritability estimates show the degree to which variation in conditions such as depression or schizophrenia has a genetic component, with the ACE framework and extensions used to model contributions from shared and unique environment.
- **Evolutionary biology and conservation:** heritability and additive variance determine the ability of populations to respond to selection from climate change, disease, or harvesting.
- **Experimental design:** heritability informs how many replicates, environments, and individuals are required to detect genetic effects.

### Summary Table

| Property | Heritability |
| --- | --- |
| Definition | Proportion of phenotypic variance in a population attributable to genetic variance |
| Level of description | Population statistic, not individual |
| Broad-sense | $H^2 = V_G/V_P$ |
| Narrow-sense | $h^2 = V_A/V_P$ |
| Variance partition | $V_P = V_A + V_D + V_I + V_E\ (+\ V_{G\times E} + 2\,\text{Cov}(G,E))$ |
| Mendelian basis | Each contributing locus segregates and assorts according to Mendel's laws |
| Response to selection | $R = h^2 S$ |
| Twin estimate | $h^2 \approx 2(r_{MZ} - r_{DZ})$ |
| Parent-offspring estimate | $h^2 = b_{O\overline{P}}$ (mid-parent regression) or $2b_{OP}$ (single parent) |
| Genomic estimates | $h^2_{\text{SNP}}$ by GREML or LD score regression |
| Main dependencies | Population, allele frequencies, environment, age, and method |
| Main caveats | Not a measure of genetic determination, not applicable between groups, sensitive to assumptions |

**Conclusion**

Heritability turns the idea that offspring resemble their parents into a quantitative statement about variation within a population. Each contributing locus segregates and assorts according to Mendel's laws, and heritability aggregates their effects, together with environmental influences, into a ratio of variances. Broad-sense heritability describes the total genetic contribution to variation, whereas narrow-sense heritability, based on additive variance, determines the resemblance between relatives and the response to selection through the breeder's equation. A wide range of designs, from twin and family studies to mixed models and genome-wide methods, estimate it, each with assumptions that affect interpretation. Heritability is specific to a population and an environment, it does not describe the genetic determination of an individual's trait, and it cannot explain differences between groups. Understood correctly, it is a practical tool in breeding, medical genetics, and evolutionary biology. Heritability is therefore an extension of Mendelian genetics, not an exception to it.

**Related Topics**

- Polygenic inheritance and the multiple-factor hypothesis
- Quantitative trait loci and association mapping
- The breeder's equation and selection response
- Twin and adoption study designs
- Gene-by-environment interaction and norms of reaction
- Genetic correlation and pleiotropy
- Genome-wide association studies and SNP heritability
- Missing heritability and rare variants
- Polygenic risk scores
- Evolvability and Fisher's fundamental theorem of natural selection
## Heritability Estimation

### Overview

Heritability quantifies the proportion of phenotypic variance in a population attributable to genetic variance, rather than environmental or stochastic factors. It is a population-level statistic, not an individual-level one — a heritability of 0.6 for height does not mean 60% of any one person's height is genetic; it means 60% of the variance in height *across the studied population* is associated with genetic variance.

**Key Points**

- Heritability is always defined relative to a specific population, environment, and time
- Heritability estimates do not indicate what proportion of a trait is "fixed" or immutable
- Heritability can change if environmental variance changes, even with no change in genetics

### The Phenotypic Variance Decomposition

The foundational model partitions total phenotypic variance ($V_P$) into genetic and environmental components:

$$V_P = V_G + V_E + V_{GE} + V_{GxE}$$

Where:

- $V_G$ = genetic variance
- $V_E$ = environmental variance
- $V_{GE}$ = covariance between genotype and environment
- $V_{GxE}$ = genotype-by-environment interaction variance

In most simplified models (assuming no gene-environment correlation or interaction):

$$V_P = V_G + V_E$$

### Genetic Variance Decomposition

$V_G$ itself decomposes further:

$$V_G = V_A + V_D + V_I$$

- $V_A$ — **Additive genetic variance**: variance due to the average effects of alleles, summed across loci; the component that responds to selection and is transmitted predictably to offspring
- $V_D$ — **Dominance variance**: variance due to interactions between alleles at the same locus (heterozygote effects deviating from the additive midpoint)
- $V_I$ — **Epistatic (interaction) variance**: variance due to interactions between alleles at different loci

This decomposition is central because the two forms of heritability defined below hinge on which components are included in the numerator.

### Broad-Sense vs. Narrow-Sense Heritability

**Broad-sense heritability** ($H^2$) includes all genetic variance components:

$$H^2 = \frac{V_G}{V_P}$$

**Narrow-sense heritability** ($h^2$) includes only additive genetic variance:

$$h^2 = \frac{V_A}{V_P}$$

$h^2$ is generally the more useful quantity in quantitative genetics and breeding contexts because $V_A$ is the component that determines resemblance between parents and offspring, and thus predicts response to selection. $H^2 \geq h^2$ always, since $V_G \geq V_A$.

```mermaid
flowchart TD
    VP["Total Phenotypic Variance (V_P)"] --> VG["Genetic Variance (V_G)"]
    VP --> VE["Environmental Variance (V_E)"]
    VG --> VA["Additive Variance (V_A)"]
    VG --> VD["Dominance Variance (V_D)"]
    VG --> VI["Epistatic Variance (V_I)"]
    VA -.-> H2n["Narrow-sense h^2 = V_A / V_P"]
    VG -.-> H2b["Broad-sense H^2 = V_G / V_P"]
```

### Estimation Methods

#### 1. Twin Studies

The classical twin design compares phenotypic correlation between monozygotic (MZ) twins (sharing ~100% of segregating alleles) and dizygotic (DZ) twins (sharing ~50% on average, like full siblings).

**Falconer's formula** estimates narrow-sense heritability:

$$h^2 = 2(r_{MZ} - r_{DZ})$$

Where $r_{MZ}$ and $r_{DZ}$ are the intraclass correlations for the trait in MZ and DZ twin pairs, respectively.

**Assumptions:**

- Equal environments assumption (EEA): MZ and DZ twins experience equally similar environments relative to the trait
- No assortative mating
- No gene-environment interaction or correlation
- Twins are representative of the broader population

[Inference] Violations of the EEA (e.g., MZ twins being treated more similarly by parents/environment) tend to inflate heritability estimates from this design, since shared environment gets misattributed to genetics.

#### 2. Parent-Offspring Regression

Regresses offspring phenotype on parental phenotype. For a single parent (mid-parent value not used):

$$h^2 = b_{OP}$$

For **mid-parent regression** (average of both parents' phenotypes vs. offspring):

$$h^2 = b_{O\bar{P}}$$

where $b$ is the regression slope. This method assumes no dominance or epistatic contribution confounds the estimate and no shared environmental effects between parents and offspring beyond genetics.

#### 3. ANOVA / Variance Components from Pedigrees

Using mixed-effects models on pedigree data (e.g., the "animal model" in quantitative genetics), the additive genetic relationship matrix ($A$-matrix) is used to partition variance via restricted maximum likelihood (REML):

$$y = X\beta + Za + e$$

Where $y$ is the phenotype vector, $X\beta$ are fixed effects, $Za$ is the random additive genetic effect with covariance structure $A\sigma_A^2$, and $e$ is residual error. This is the standard approach in animal and plant breeding (e.g., dairy cattle genetic evaluations).

#### 4. GCTA / SNP-Based Heritability (GREML)

Modern human genetics typically cannot rely on controlled pedigrees, so **genome-wide complex trait analysis (GCTA)** estimates heritability from genome-wide SNP data in unrelated individuals using a genetic relationship matrix (GRM) built from common SNPs:

$$h^2_{SNP} = \frac{V_A}{V_P}$$

estimated via REML on the GRM. This yields **SNP-heritability**, which is typically *lower* than twin-based heritability because it only captures variance tagged by common SNPs on the genotyping array, missing rare variants, structural variants, and some non-additive effects.

**Example**

For human height:

- Twin-based $h^2 \approx 0.8$
- SNP-based $h^2_{SNP} \approx 0.4$–0.5 (as of large GWAS-era cohorts) [Unverified — exact figures vary by cohort, ancestry, and SNP panel used]

This gap is termed the **"missing heritability" problem**.

#### 5. Linkage Disequilibrium Score Regression (LDSC)

Uses GWAS summary statistics alone (no individual-level genotypes required) by regressing SNP association test statistics ($\chi^2$) on LD scores, exploiting the fact that SNPs in high LD with many other SNPs will show inflated test statistics proportional to polygenic signal:

$$E[\chi^2_j] = \frac{N h^2_{SNP} \, l_j}{M} + N a + 1$$

Where $N$ is sample size, $M$ is the number of SNPs, $l_j$ is the LD score of SNP $j$, and $a$ captures confounding (e.g., population stratification).

### The Missing Heritability Problem

**Key Points**

- Twin/family-based heritability estimates for many traits substantially exceed SNP-based estimates
- Proposed explanations include: rare variants of large effect not captured by common-SNP arrays, structural variation, epigenetic and parent-of-origin effects, gene-gene interactions (epistasis) not captured in additive models, and overestimation bias in classical twin designs from EEA violations
- Whole-genome sequencing and larger, more diverse cohorts are progressively narrowing this gap [Inference]

### Common Misinterpretations

- **"High heritability means unmodifiable."** False — phenylketonuria (PKU) is a single-gene, near-100%-heritable condition, yet is fully manageable via dietary intervention, since heritability says nothing about intervenability.
- **"Heritability explains individual differences causally."** Heritability is a variance-partitioning statistic in a specific population under specific conditions; it does not imply individual causal mechanism.
- **"Heritability of 0.5 means 50% genes, 50% environment for each person."** Heritability is a population-variance ratio, not a per-individual mixture.
- **"Zero heritability means genes play no role."** Zero heritability can occur if there is no genetic *variance* in the population studied (e.g., number of limbs in humans is ~100% genetically determined but has ~0 heritability, since there is essentially no variance to partition).

### Worked Example

Suppose a study of birth weight in a livestock population finds:

- $r_{MZ} = 0.80$
- $r_{DZ} = 0.45$

Applying Falconer's formula:

$$h^2 = 2(0.80 - 0.45) = 2(0.35) = 0.70$$

This suggests approximately 70% of the variance in birth weight in this population/environment is attributable to additive genetic effects.

**Output**

$h^2 \approx 0.70$ (narrow-sense heritability estimate from twin correlations)

### Factors That Bias Heritability Estimates

| Source of Bias | Effect on Estimate |
| --- | --- |
| Assortative mating | Inflates $h^2$ (increases genetic variance among relatives) |
| Gene-environment correlation | Can inflate or deflate depending on direction |
| Shared environment (unaccounted) | Inflates estimates that attribute shared variance to genetics |
| Restricted range of environments studied | Can inflate $h^2$ by shrinking $V_E$ artificially |
| Genotyping array density/MAF spectrum | Deflates SNP-based $h^2$ relative to true $h^2$ |

[Inference] Because environmental variance is context-dependent, heritability estimates from one population/environment (e.g., a high-income country with relatively homogeneous access to nutrition and healthcare) should not be extrapolated to a population with substantially different environmental variance.

### Related Topics

- Genotype-by-environment interaction ($V_{GxE}$)
- Genomic best linear unbiased prediction (GBLUP) and breeding value estimation
- Polygenic risk scores and their relationship to SNP-heritability
- Assortative mating and its effect on genetic variance
- The "animal model" in quantitative genetics
- Rare variant association studies and whole-genome sequencing approaches to missing heritability
- Epigenetics and transgenerational non-genetic inheritance
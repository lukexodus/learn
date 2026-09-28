## Population Structure and Fixation Index


### Overview

Population structure refers to the non-random distribution of genetic variation across subdivided populations, typically arising from restricted gene flow (migration), geographic isolation, mating system differences, or selection. The **fixation index** ($F_{ST}$), developed within Sewall Wright's F-statistics framework, quantifies the degree of genetic differentiation among subpopulations relative to the total population.

### Causes of Population Structure

**Key Points**

- **Restricted gene flow**: geographic distance, physical barriers, or behavioral isolation limiting migration between demes
- **Genetic drift**: acts independently in each subpopulation, causing allele frequencies to diverge over time, especially in small populations
- **Local adaptation**: divergent selection pressures across environments driving differentiation at specific loci
- **Founder effects and bottlenecks**: rapid establishment of isolated subpopulations from small founding groups
- **Non-random mating**: assortative mating or inbreeding within local demes

### Wright's F-Statistics Framework

Sewall Wright developed a hierarchical framework partitioning total genetic variation into components attributable to different levels of population structure: individuals (I), subpopulations (S), and the total population (T).

**Key Points**

- $F_{IS}$: inbreeding coefficient of individuals relative to their subpopulation — measures deviation from Hardy-Weinberg expectations within demes
- $F_{ST}$: differentiation of subpopulations relative to the total population — measures genetic variance partitioned among demes
- $F_{IT}$: overall inbreeding coefficient of individuals relative to the total population

These three statistics are related by:

$$1 - F_{IT} = (1 - F_{IS})(1 - F_{ST})$$

### Defining $F_{ST}$

**Heterozygosity-Based Definition**

$$F_{ST} = \frac{H_T - H_S}{H_T}$$

where:

- $H_T$ = expected heterozygosity of the total (pooled) population, assuming random mating across the whole
- $H_S$ = average expected heterozygosity within subpopulations

**Key Points**

- $F_{ST}$ measures the proportional reduction in heterozygosity due to population subdivision (the Wahlund effect)
- Ranges from 0 (no differentiation — subpopulations have identical allele frequencies) to 1 (complete differentiation — subpopulations fixed for different alleles)

### The Wahlund Effect

**Key Points**

- When a population is subdivided and allele frequencies differ among subpopulations, pooling samples across subpopulations and treating them as a single random-mating unit produces an apparent heterozygote deficit relative to Hardy-Weinberg expectations
- This deficit is not due to actual inbreeding or non-random mating within demes, but purely an artifact of pooling structured data
- Directly explains why $H_T > H_S$ under population structure, which is the basis of the $F_{ST}$ formula

### Interpretation Scale (Wright's Guidelines)

| $F_{ST}$ Range | Interpretation |
| --- | --- |
| 0 – 0.05 | Little genetic differentiation |
| 0.05 – 0.15 | Moderate differentiation |
| 0.15 – 0.25 | Great differentiation |
| > 0.25 | Very great differentiation |

[Inference: These thresholds are conventional guidelines rather than statistically derived universal cutoffs; interpretation should account for marker type, mutation rate, and study-specific context.]

### $F_{ST}$ and Migration: The Island Model

Under Wright's island model, subpopulations exchange migrants at rate $m$ with a common migrant pool, reaching an equilibrium between migration (homogenizing) and drift (diversifying) forces.

**Key Points**

- At equilibrium, for effective subpopulation size $N_e$ and migration rate $m$:

$$F_{ST} \approx \frac{1}{4N_e m + 1}$$

- This yields the widely cited approximation that roughly **one migrant per generation** ($N_e m \approx 1$) is often sufficient to prevent strong genetic differentiation via drift alone, since this yields $F_{ST} \approx 0.2$
- Higher migration rates homogenize allele frequencies across subpopulations (lower $F_{ST}$); lower migration rates allow drift to dominate, increasing differentiation

```mermaid
flowchart LR
    A["Subpopulation 1"] <-->|"Migration rate m"| C["Migrant Pool"]
    B["Subpopulation 2"] <-->|"Migration rate m"| C
    D["Subpopulation 3"] <-->|"Migration rate m"| C
    C -->|"High m: homogenization, low FST"| E["Low Differentiation"]
    C -->|"Low m: drift dominates, high FST"| F["High Differentiation"]
```

### Coalescent Interpretation of $F_{ST}$

**Key Points**

- $F_{ST}$ can be reformulated in coalescent terms as a function of relative coalescence times:

$$F_{ST} \approx \frac{\bar{T}_B - \bar{T}_W}{\bar{T}_B}$$

where $\bar{T}_B$ is the mean coalescence time for a pair of lineages sampled from different subpopulations (between), and $\bar{T}_W$ is the mean coalescence time for a pair sampled from the same subpopulation (within)

- Population structure increases $\bar{T}_B$ relative to $\bar{T}_W$, since lineages from different demes must "wait" for migration events before they can coalesce (in the structured coalescent)
- This connects directly to the structured coalescent framework, where coalescence is restricted to within-deme lineage pairs except following a migration event

### Estimating $F_{ST}$ from Data

#### Weir and Cockerham's Estimator

The most widely used method-of-moments estimator, denoted $\theta$ (theta-hat), corrects for finite sample size and unequal sample sizes across subpopulations, providing an unbiased estimate of $F_{ST}$ from empirical allele frequency data.

**Key Points**

- Preferred over naive heterozygosity-ratio calculations in most modern population genetics software (e.g., used in tools such as VCFtools, PLINK, Arlequin)
- Accounts for variance in allele frequency estimates due to finite sampling

#### AMOVA (Analysis of Molecular Variance)

**Key Points**

- Partitions total molecular variance into hierarchical components: among groups, among populations within groups, within populations
- Produces analogous statistics ($\Phi_{ST}$, $\Phi_{CT}$, $\Phi_{SC}$) generalizing $F_{ST}$ to multi-level hierarchical structure and various genetic distance measures

### Related Differentiation Statistics

| Statistic | Basis | Notes |
| --- | --- | --- |
| $F_{ST}$ (Wright) | Heterozygosity reduction | Classic, widely used, sensitive to within-population diversity |
| $G_{ST}$ (Nei) | Multi-allelic generalization | Extends to loci with more than two alleles |
| $D_{est}$ (Jost) | Allelic diversity partitioning | Addresses bias when within-population diversity is very high (e.g., microsatellites) |
| $\Phi_{ST}$ (AMOVA) | Molecular variance with distance | Incorporates sequence divergence, not just allele identity |

[Inference: $F_{ST}$ can be biased downward for highly polymorphic markers (e.g., microsatellites) because maximum possible $F_{ST}$ is constrained when within-population heterozygosity is very high; $G_{ST}$ and $D_{est}$ were developed partly to address this limitation.]

### Detecting Population Structure: Complementary Methods

**Key Points**

- **STRUCTURE / ADMIXTURE**: Bayesian/likelihood clustering algorithms inferring the number of ancestral populations ($K$) and individual admixture proportions from multilocus genotype data
- **Principal Component Analysis (PCA)**: dimensionality reduction visualizing genetic similarity/distance among individuals, often revealing clinal or discrete clustering corresponding to geography
- **Phylogenetic/network methods**: constructing trees or networks from genetic distance matrices to visualize relationships among subpopulations

### Example: Simple $F_{ST}$ Calculation

Given two subpopulations with allele frequencies at a biallelic locus:

- Subpopulation 1: $p_1 = 0.8$ (so $H_1 = 2(0.8)(0.2) = 0.32$)
- Subpopulation 2: $p_2 = 0.2$ (so $H_2 = 2(0.2)(0.8) = 0.32$)

$$H_S = \frac{H_1 + H_2}{2} = 0.32$$

Total pooled allele frequency: $\bar{p} = \frac{0.8 + 0.2}{2} = 0.5$

$$H_T = 2(0.5)(0.5) = 0.50$$



$$F_{ST} = \frac{H_T - H_S}{H_T} = \frac{0.50 - 0.32}{0.50} = 0.36$$

This indicates very great differentiation between the two subpopulations, consistent with their strongly divergent allele frequencies despite identical within-population heterozygosity.

### Locus-Specific Outliers and Selection Scans

**Key Points**

- Under neutrality, $F_{ST}$ is expected to be relatively consistent across loci genome-wide, governed by shared demographic history (drift, migration)
- Loci with **unusually elevated $F_{ST}$** relative to the genome-wide background may indicate local adaptation (divergent selection favoring different alleles in different environments)
- Loci with **unusually low $F_{ST}$** may indicate balancing selection or high migration/homogenizing gene flow at that specific region
- $F_{ST}$ outlier scans (e.g., $F_{ST}$-heterozygosity methods, BayeScan) are widely used to identify candidate loci under spatially varying selection

### Limitations of $F_{ST}$

**Key Points**

- Sensitive to within-population diversity: highly polymorphic markers can constrain maximum achievable $F_{ST}$, complicating cross-marker-type comparisons
- Does not directly measure demographic history independent of mutation rate assumptions for some formulations
- Assumes an implicit model (e.g., island model) that may not reflect actual migration patterns (e.g., stepping-stone or isolation-by-distance models fit some systems better)
- A single genome-wide $F_{ST}$ value can mask substantial locus-to-locus heterogeneity driven by selection

### Population Structure and the Coalescent: Summary Link

Population structure directly extends the standard coalescent (which assumes panmixia) into the **structured coalescent**, where lineages coalesce only within demes and must migrate (backward in time) to coalesce with lineages from other demes. $F_{ST}$ can thus be understood as a summary statistic capturing the net effect of this structured genealogical process on observed allele frequency variance.

**Related Topics**

- Coalescent Theory
- Structured Coalescent and Migration Models
- Isolation-by-Distance and Stepping-Stone Models
- STRUCTURE/ADMIXTURE Bayesian Clustering
- Local Adaptation and Selection Scans
- Wahlund Effect and Hardy-Weinberg Deviations
- Balancing Selection and Polymorphism
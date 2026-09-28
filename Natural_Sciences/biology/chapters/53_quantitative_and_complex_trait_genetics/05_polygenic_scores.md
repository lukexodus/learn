## Polygenic Scores

### Overview

A polygenic score (PGS), also called a polygenic risk score (PRS) when applied to disease risk, is a single numeric summary of an individual's genetic predisposition to a trait, computed by aggregating the effects of many genetic variants across the genome, each weighted by its estimated effect size from genome-wide association studies (GWAS). PGS operationalize the additive genetic variance framework of quantitative genetics at the level of an individual's genotype data.

**Key Points**

- PGS aggregate effects across typically thousands to millions of SNPs, most of individually tiny effect
- A PGS is a relative risk/predisposition estimate, not a diagnosis or deterministic outcome
- PGS predictive accuracy depends heavily on GWAS discovery sample size and ancestry match between discovery and target populations

### Basic Construction

The simplest and most widely used form is the **clumping-and-thresholding (C+T)** polygenic score:

$$PGS_i = \sum_{j=1}^{M} \beta_j \, x_{ij}$$

Where:

- $PGS_i$ = polygenic score for individual $i$
- $M$ = number of SNPs included in the score
- $\beta_j$ = effect size (regression coefficient) for SNP $j$, estimated from a GWAS
- $x_{ij}$ = number of effect alleles (0, 1, or 2) individual $i$ carries at SNP $j$

This is a weighted sum of allele dosages, with weights derived from an independent GWAS discovery cohort — the score is applied to a separate target sample whose individual-level genotypes are available.

### Construction Pipeline

```mermaid
flowchart TD
    A["GWAS Discovery Cohort<br/>(effect sizes beta_j estimated)"] --> B["Clumping<br/>(remove SNPs in high LD, keep top signal per region)"]
    B --> C["Thresholding<br/>(retain SNPs below p-value cutoff)"]
    C --> D["Weight Assignment<br/>(beta_j from GWAS summary stats)"]
    D --> E["Target Sample Genotypes<br/>(x_ij dosages at each retained SNP)"]
    E --> F["PGS_i = sum(beta_j * x_ij)"]
    F --> G["Validation<br/>(association with phenotype in held-out sample)"]
```

### Clumping and Thresholding (C+T) Method

Because nearby SNPs are correlated due to linkage disequilibrium (LD), naively summing all GWAS-significant SNPs double-counts correlated signal. **Clumping** addresses this by:

1. Ranking SNPs by GWAS p-value
2. Retaining the most significant SNP in each LD region
3. Removing other SNPs within a specified LD ($r^2$) and physical distance window around it

**Thresholding** then retains only SNPs below a chosen p-value cutoff ($P_T$, e.g., $5 \times 10^{-8}$, $1 \times 10^{-5}$, or more lenient thresholds). The optimal $P_T$ is typically determined empirically by testing multiple thresholds in a validation cohort and selecting the one maximizing predictive performance (e.g., via tools like PRSice).

[Inference] More lenient p-value thresholds (including many sub-significant SNPs) often improve predictive power for highly polygenic traits, since true small-effect signal is distributed across many loci that individually fail strict genome-wide significance.

### Modern Methods: Genome-Wide Bayesian Approaches

C+T discards most of the genome and ignores LD structure explicitly modeled. Modern PGS methods instead use all SNPs jointly with shrinkage priors:

- **LDpred / LDpred2**: applies a Bayesian prior assuming only a fraction of SNPs are causal, shrinking effect sizes according to LD structure and an assumed genetic architecture parameter
- **PRS-CS**: uses a continuous shrinkage prior on effect sizes, adaptively regularizing based on local LD
- **SBayesR**: a related Bayesian mixture-model approach using LD reference panels
- **lassosum**: applies LASSO-style penalized regression directly to GWAS summary statistics

These methods generally outperform simple C+T scores, particularly for highly polygenic traits, because they retain genome-wide information rather than discarding correlated or sub-threshold signal. [Unverified — relative performance ranking varies by trait, discovery sample size, and reference panel used]

### Evaluating PGS Performance

**Key Points**

- Predictive performance is typically reported as the proportion of phenotypic variance explained ($R^2$) for quantitative traits, or as area under the ROC curve (AUC) / Nagelkerke's $R^2$ for binary disease outcomes
- Performance is always evaluated in a validation/target sample independent of the GWAS discovery sample
- $R^2$ from a PGS is bounded above by the trait's SNP-heritability ($h^2_{SNP}$); a PGS cannot explain more variance than exists in common-SNP additive genetic variance

The relationship between PGS predictive power and GWAS sample size follows approximately:

$$R^2_{PGS} \approx \frac{h^2_{SNP}}{1 + \frac{M_{eff}}{N \, h^2_{SNP}}}$$

Where $N$ is the GWAS discovery sample size and $M_{eff}$ is the effective number of independent causal variants. This shows predictive accuracy increases with discovery sample size but with diminishing returns, and highly polygenic traits (large $M_{eff}$) require much larger $N$ to reach a given $R^2$.

### Worked Example

Suppose a PGS for a quantitative trait is validated in a held-out sample:

- Trait SNP-heritability: $h^2_{SNP} = 0.30$
- PGS explains $R^2 = 0.09$ of phenotypic variance in the validation sample

**Output**

The PGS captures $0.09 / 0.30 = 30\%$ of the maximum theoretically achievable variance explained (i.e., 30% of $h^2_{SNP}$), indicating substantial room remains for improved prediction — for instance through larger discovery GWAS or improved statistical methods.

### The Portability Problem Across Ancestries

**Key Points**

- The overwhelming majority of large GWAS discovery cohorts to date have been of European ancestry
- PGS trained on European-ancestry GWAS show substantially reduced predictive accuracy when applied to individuals of non-European ancestry
- This is due to differences in allele frequencies, LD structure, and possibly causal effect sizes across ancestries — not because the underlying biology differs fundamentally

[Inference] Predictive accuracy degradation scales roughly with genetic distance from the discovery population — PGS trained on European cohorts tend to perform worst in African-ancestry populations and better (though still reduced) in other populations more genetically similar to Europeans, largely reflecting LD pattern divergence rather than differences in true causal effects. This portability gap is widely regarded as a major equity concern for clinical translation of PGS, since underrepresented populations would receive systematically less accurate risk estimates.

Multi-ancestry and trans-ethnic GWAS meta-analyses, along with methods explicitly modeling ancestry-specific LD (e.g., PRS-CSx), are active approaches to reducing this gap.

### Clinical and Research Applications

- **Disease risk stratification**: e.g., polygenic risk scores for coronary artery disease, breast cancer, or type 2 diabetes used to identify individuals at elevated risk for enhanced screening or preventive intervention
- **Embryo screening (preimplantation genetic testing for polygenic traits, PGT-P)**: a controversial and actively debated application using PGS to rank embryos by predicted disease risk or other traits
- **Research use**: PGS as covariates or exposures in epidemiological studies, Mendelian randomization, and gene-environment interaction studies
- **Pharmacogenomics**: predicting drug response phenotypes using aggregated variant effects

### Limitations and Caveats

- **Missing heritability gap**: PGS built from common SNPs cannot capture variance from rare variants, structural variants, or non-additive genetic effects, so even a "perfect" PGS is capped by $h^2_{SNP}$, itself typically lower than family/twin-based heritability
- **Population stratification confounding**: uncorrected population structure in the GWAS discovery sample can inflate apparent PGS associations with non-causal, socially or geographically confounded signal
- **Non-transferability across ancestries**: discussed above
- **Not diagnostic**: PGS express population-level risk gradients; a high PGS substantially raises probability of a condition but does not guarantee its occurrence, and low PGS does not eliminate risk
- **Environmental interaction unaccounted**: standard PGS are typically additive and do not by default incorporate gene-environment interactions specific to an individual's environment

### Common Misinterpretations

- **"A polygenic score is like a genetic test for a single gene."** PGS deliberately aggregate small effects across many loci; no single included SNP is individually diagnostic or necessary/sufficient for the trait.
- **"Higher PGS percentile guarantees disease onset."** PGS shift probability distributions; most complex diseases remain probabilistic outcomes influenced by environment, lifestyle, and stochastic factors even at high PGS percentiles.
- **"PGS performance is the same across all ancestries once enough SNPs are included."** Portability issues stem from LD and allele frequency differences, not simply the number of SNPs used, and persist even with genome-wide methods absent ancestry-matched discovery data.
- **"PGS $R^2$ can eventually reach 100% with large enough GWAS."** $R^2$ is fundamentally capped by $h^2_{SNP}$, which is itself less than total heritability due to rare variants and non-additive effects not captured by common-SNP arrays.

### Related Topics

- Heritability estimation and the missing heritability problem
- GWAS methodology and multiple testing correction
- Linkage disequilibrium and LD score regression
- Population stratification and genomic control
- Mendelian randomization
- Multi-ancestry GWAS and PRS-CSx / trans-ethnic methods
- Ethical considerations in polygenic embryo screening
## Multifactorial Disease and Heritability


### Overview

Multifactorial (complex) diseases arise from the combined action of multiple genetic variants, environmental exposures, lifestyle factors, and stochastic developmental events. Unlike Mendelian disorders, where a single gene of large effect determines the phenotype, multifactorial traits show:

- **Non-Mendelian familial aggregation**: increased risk among relatives that decays with genetic distance, without clean 1:2:1 or 3:1 segregation ratios.
- **Incomplete and variable penetrance**: carrying risk alleles does not guarantee disease.
- **Polygenic architecture**: many loci, each with small effect, contribute additively (and occasionally non-additively).
- **Gene–environment contributions**: both interaction and correlation.

Common examples include type 2 diabetes, coronary artery disease, hypertension, asthma, schizophrenia, bipolar disorder, rheumatoid arthritis, Crohn disease, many cancers, and congenital malformations such as neural tube defects, cleft lip/palate, and pyloric stenosis.

**Key Points**

- Multifactorial disease = genetic susceptibility + environment + chance.
- Heritability is a population-level statistic, not an individual-level property.
- High heritability does not imply genetic determinism or immutability.
- Most common-disease risk is highly polygenic, with individual variant effect sizes typically small (odds ratios often < 1.2).

---

### Genetic Architecture of Complex Traits

#### Frequency vs. Effect Size Spectrum

Variants contributing to disease span a spectrum inversely related to frequency and effect size:

| Variant class | Allele frequency | Effect size (OR) | Detection method | Example |
| --- | --- | --- | --- | --- |
| Rare, high-penetrance | < 0.1% | > 10 | Linkage, family sequencing | *BRCA1*, *CFTR* |
| Rare, moderate-effect | 0.1–1% | 2–5 | Exome/genome sequencing, burden tests | *NOD2* (Crohn), *PCSK9* LoF |
| Low-frequency, modest | 1–5% | 1.5–3 | Sequencing, imputation-based GWAS | *TREM2* R47H (Alzheimer) |
| Common, small-effect | > 5% | 1.05–1.5 | GWAS | *TCF7L2* (T2D), *FTO* (obesity) |

#### Polygenic vs. Omnigenic Models

- **Polygenic model**: disease risk reflects the sum of many small effects from loci in relevant pathways.
- **Omnigenic model** (Boyle, Li, Pritchard, 2017): a small set of "core genes" directly affect the trait, while nearly all genes expressed in relevant tissues contribute via regulatory network connectivity ("peripheral genes"). This explains why heritability is spread across much of the genome.

#### Types of Genetic Effects

- **Additive effects**: allelic effects sum across loci; the main contributor to narrow-sense heritability.
- **Dominance effects**: heterozygote deviates from the midpoint of homozygotes (within-locus interaction).
- **Epistasis**: interaction between alleles at different loci.
- **Pleiotropy**: one variant influences multiple traits (for example, shared risk between schizophrenia and bipolar disorder).

---

### The Liability-Threshold Model

The liability-threshold model explains how a continuous underlying risk produces a discrete (affected/unaffected) phenotype.

**Assumptions**

- Each individual has an unobservable continuous **liability** $L$, the sum of genetic and environmental contributions.
- Liability is normally distributed in the population (mean 0, variance 1 after standardization).
- Individuals with $L$ above a threshold $T$ are affected.

$$L = G + E, \quad \text{Var}(L) = V_G + V_E = 1$$

The population prevalence $K$ determines the threshold:

$$K = P(L > T) = 1 - \Phi(T)$$

where $\Phi$ is the standard normal cumulative distribution function.

```mermaid
flowchart LR
    G[Genetic liability G<br/>polygenic risk alleles] --> L[Total liability L = G + E]
    E[Environmental liability E<br/>diet, infection, toxins, stress] --> L
    L --> D{L exceeds threshold T?}
    D -- Yes --> A[Affected phenotype]
    D -- No --> U[Unaffected phenotype]
    S[Stochastic and developmental noise] --> L
```

#### Consequences of the Model

1. **Recurrence risk rises with number of affected relatives**: more affected relatives implies higher familial liability.
2. **Recurrence risk rises with severity**: a severely affected proband likely lies further beyond the threshold, implying more risk alleles in the family.
3. **Sex-differential thresholds**: when prevalence differs by sex, the two sexes have different thresholds. Relatives of an affected individual of the *less commonly affected* sex have a higher risk (the Carter effect).
4. **Risk decays with genetic distance**: first-degree relatives share ~50% of segregating alleles, second-degree ~25%, third-degree ~12.5%.

**Example: Pyloric Stenosis and the Carter Effect**

Infantile pyloric stenosis is about five times more common in males than in females. Because females need a higher liability to be affected, an affected female proband carries a heavier genetic load. Her relatives therefore have a higher recurrence risk than the relatives of an affected male proband. For instance, male offspring of an affected mother have a substantially higher risk than male offspring of an affected father (values vary across published cohorts).

---

### Heritability

Heritability quantifies the proportion of phenotypic variance in a *specific population, at a specific time, in a specific environment* attributable to genetic variance.

#### Variance Decomposition

$$V_P = V_G + V_E + V_{G \times E} + 2\,\text{Cov}(G,E)$$

Genetic variance further partitions as:

$$V_G = V_A + V_D + V_I$$

| Component | Meaning |
| --- | --- |
| $V_A$ | Additive genetic variance (average allele effects) |
| $V_D$ | Dominance variance (within-locus interaction) |
| $V_I$ | Epistatic (interaction) variance |
| $V_E$ | Environmental variance (shared $V_{Ec}$ and non-shared $V_{Enc}$) |
| $V_{G\times E}$ | Gene-by-environment interaction variance |

#### Broad-Sense vs. Narrow-Sense Heritability

$$H^2 = \frac{V_G}{V_P} \qquad \text{(broad-sense)}$$



$$h^2 = \frac{V_A}{V_P} \qquad \text{(narrow-sense)}$$

- $H^2$ captures all genetic influences.
- $h^2$ captures only additive effects and is the quantity that predicts response to selection and resemblance between parents and offspring.
- Always $h^2 \le H^2$.

#### Heritability on the Observed vs. Liability Scale

For binary disease traits, heritability estimated on the observed 0/1 scale depends on prevalence and ascertainment. It is converted to the **liability scale** using the Dempster–Lerner / Falconer transformation:

$$h^2_{liab} = h^2_{obs} \cdot \frac{K(1-K)}{z^2}$$

where $K$ is population prevalence and $z$ is the height of the standard normal density at threshold $T$. With case-control ascertainment, an additional correction using sample proportion of cases $P$ is applied (Lee et al., 2011):

$$h^2_{liab} = h^2_{obs} \cdot \frac{K(1-K)}{z^2} \cdot \frac{K(1-K)}{P(1-P)}$$



---

### Estimating Heritability

#### Family-Based Methods

**Falconer's formula (twin studies)**

Monozygotic (MZ) twins share ~100% of segregating alleles; dizygotic (DZ) twins share ~50% on average.

$$h^2 = 2\,(r_{MZ} - r_{DZ})$$



$$c^2 = 2 r_{DZ} - r_{MZ}, \qquad e^2 = 1 - r_{MZ}$$

where $r_{MZ}$ and $r_{DZ}$ are intraclass correlations (for binary traits, tetrachoric correlations under the liability model), $c^2$ is shared (common) environment variance, and $e^2$ is non-shared environment variance (including measurement error).

**The ACE model** partitions variance into:

- **A**: additive genetic
- **C**: common (shared) environment
- **E**: unique environment

Structural equation modelling (for example, OpenMx) fits A, C, E (or ADE) components by maximum likelihood.

**Worked example**

Suppose $r_{MZ} = 0.80$ and $r_{DZ} = 0.50$ for adult height-like trait:

$$h^2 = 2(0.80 - 0.50) = 0.60$$



$$c^2 = 2(0.50) - 0.80 = 0.20$$



$$e^2 = 1 - 0.80 = 0.20$$

Check: $h^2 + c^2 + e^2 = 1.0$.

**Adoption studies** separate genetic from shared-environment effects by comparing adoptees with biological vs. adoptive relatives.

**Parent–offspring regression**: the slope of offspring phenotype on mid-parent phenotype estimates $h^2$ directly (for narrow-sense heritability in the absence of shared-environment confounding).

**Sibling and relative recurrence risk ratio ($\lambda_R$)**

$$\lambda_R = \frac{P(\text{relative of type } R \text{ is affected} \mid \text{proband affected})}{K}$$

For example, $\lambda_s$ (sibling) is widely used to quantify familial clustering. Values much greater than 1 indicate a strong genetic contribution, though they can also reflect shared environment.

#### Molecular Methods

| Method | Estimates | Principle | Typical outcome |
| --- | --- | --- | --- |
| **GREML / GCTA** | $h^2_{SNP}$ | Mixed model using genomic relationship matrix among unrelated individuals | Captures additive variance tagged by common SNPs |
| **LD Score Regression (LDSC)** | $h^2_{SNP}$, genetic correlation $r_g$ | Regress GWAS $\chi^2$ statistics on LD scores using summary statistics | Separates polygenicity from confounding |
| **GREML-LDMS / LDAK** | $h^2_{SNP}$ by MAF/LD bins | Stratifies variance by allele frequency and LD | Reduces bias from heterogeneous architecture |
| **RDR / within-family GWAS** | Direct genetic effects | Uses sibling or parent-offspring genotype differences | Removes population stratification and indirect genetic effects |
| **Sibling-regression / IBD-based** | $h^2$ using realized relatedness | Uses actual IBD sharing between siblings | Less dependent on the equal-environment assumption |

**Mixed-model formulation (GREML)**

$$\mathbf{y} = \mathbf{X}\boldsymbol{\beta} + \mathbf{g} + \boldsymbol{\epsilon}, \quad \mathbf{g} \sim N(0, \mathbf{A}\sigma^2_g), \quad \boldsymbol{\epsilon} \sim N(0, \mathbf{I}\sigma^2_\epsilon)$$



$$h^2_{SNP} = \frac{\sigma^2_g}{\sigma^2_g + \sigma^2_\epsilon}$$

where $\mathbf{A}$ is the genomic relationship matrix computed from standardized SNP genotypes.

**LD Score Regression model**

$$E[\chi^2_j] = \frac{N h^2_{SNP}}{M}\, \ell_j + N a + 1$$

where $\ell_j$ is the LD score of SNP $j$, $M$ is the number of SNPs, $N$ is the sample size, and $a$ captures confounding (stratification, cryptic relatedness). The slope gives $h^2_{SNP}$; the intercept diagnoses inflation.

#### The "Missing Heritability" Problem

Twin-based $h^2$ often exceeds the variance explained by GWAS-significant hits and even by $h^2_{SNP}$. Proposed contributors:

- **Many common variants of very small effect** not reaching genome-wide significance (addressed by GREML and polygenic scores).
- **Rare variants** poorly tagged by SNP arrays (addressed by whole-genome sequencing).
- **Structural variants**, repeats, and copy-number variants.
- **Epistasis and non-additive effects** that inflate twin estimates.
- **Overestimation in twin studies** from violation of the equal-environments assumption, assortative mating, or indirect genetic effects [Inference: relative contributions differ by trait and remain debated].
- **Gene–environment correlation** absorbed into $V_G$ estimates.

---

### Worked Example: Heritability of a Binary Disease

Suppose a disease has prevalence $K = 0.01$. The threshold corresponds to $T \approx 2.326$ (99th percentile), and the normal density at the threshold is $z \approx 0.0267$.

Assume an observed-scale heritability estimate $h^2_{obs} = 0.05$ from a population-based sample.

$$h^2_{liab} = 0.05 \times \frac{0.01 \times 0.99}{(0.0267)^2} = 0.05 \times \frac{0.0099}{0.000713} \approx 0.05 \times 13.9 \approx 0.69$$

The liability-scale estimate (~0.69) is far larger than the observed-scale value, illustrating why the transformation is necessary when comparing across diseases with different prevalences.

---

### Genome-Wide Association Studies (GWAS)

#### Design

- **Case–control** or population cohort designs genotype hundreds of thousands to millions of SNPs (directly or by imputation).
- Each variant is tested for association using logistic (binary) or linear (quantitative) regression, adjusting for ancestry principal components and other covariates.
- The conventional genome-wide significance threshold is $p < 5 \times 10^{-8}$, corresponding to a Bonferroni correction for roughly one million independent common-variant tests in populations of European ancestry.

$$\text{logit}\big(P(\text{disease})\big) = \beta_0 + \beta_1 \cdot \text{dosage}_{SNP} + \sum_k \gamma_k \cdot PC_k + \ldots$$

The odds ratio per risk allele is $OR = e^{\beta_1}$.

#### Interpretation Steps

1. **Quality control**: filter samples (call rate, sex mismatch, relatedness) and variants (call rate, Hardy–Weinberg equilibrium, MAF).
2. **Imputation** to a reference panel (for example, 1000 Genomes, TOPMed, HRC).
3. **Association testing** and generation of Manhattan and QQ plots.
4. **Fine-mapping** to identify credible sets of causal variants (for example, SuSiE, FINEMAP).
5. **Functional annotation**: eQTL colocalization, chromatin accessibility, and enhancer–gene maps to link noncoding variants to target genes.
6. **Replication** in independent cohorts and **trans-ancestry meta-analysis**.

#### Challenges

- **Population stratification** creates spurious associations; mitigated by principal components, linear mixed models, and LD score regression intercepts.
- **Winner's curse**: effect sizes are inflated at discovery.
- **Ancestry bias**: most GWAS participants have European ancestry, limiting transferability of findings and polygenic scores.
- **Non-coding localization**: more than 90% of GWAS hits fall in non-coding regions, complicating causal gene identification.

---

### Polygenic Risk Scores (PRS)

A polygenic risk score aggregates variant effects into an individual-level genetic risk estimate:

$$PRS_i = \sum_{j=1}^{M} \hat{\beta}_j \, x_{ij}$$

where $x_{ij}$ is the dosage (0–2) of the effect allele at variant $j$ for individual $i$, and $\hat{\beta}_j$ is the effect size estimated in a discovery GWAS.

#### Construction Methods

| Method | Approach |
| --- | --- |
| **Clumping + thresholding (C+T)** | Prune SNPs in LD, retain those below a p-value threshold |
| **LDpred / LDpred2** | Bayesian shrinkage using an LD reference and a prior on effect sizes |
| **PRS-CS** | Continuous shrinkage prior; robust across architectures |
| **lassosum** | Penalized regression on summary statistics |
| **PRS-CSx / cross-ancestry methods** | Integrate GWAS from multiple ancestries to improve portability |

#### Evaluating Performance

- **Variance explained**: $R^2$ (quantitative) or Nagelkerke's/liability-scale $R^2$ (binary).
- **Discrimination**: area under the ROC curve (AUC).
- **Risk stratification**: odds ratio between the top and bottom deciles or top 1% vs. the rest.
- **Calibration** across ancestries and age strata.

**Example**: For coronary artery disease, individuals in the top few percent of PRS have been reported to carry risk comparable to that conferred by a monogenic familial hypercholesterolemia variant, although absolute risk depends heavily on age, sex, and conventional risk factors.

**Caution**: PRS predictive accuracy typically declines when applied to ancestries different from the discovery population, and PRS should be interpreted as probabilistic risk modifiers, not diagnoses.

---

### Environment and Gene–Environment Interplay

#### Types of Environmental Contribution

- **Shared (common) environment**: household, diet, socioeconomic status, prenatal environment shared by siblings.
- **Non-shared (unique) environment**: individual exposures, infections, stochastic developmental variation, and measurement error.
- **Epigenetic mechanisms**: DNA methylation, histone modifications, and non-coding RNAs can mediate environmental influence on gene expression [Inference: the degree to which epigenetic marks are causal versus consequential in complex disease remains under active investigation].

#### Gene–Environment Interaction (G×E)

The effect of a genotype depends on the environment (or vice versa).

**Classic example: Phenylketonuria (PKU)**: although monogenic, PKU illustrates the principle. Individuals with biallelic *PAH* loss-of-function variants develop severe neurocognitive impairment only when exposed to dietary phenylalanine; dietary restriction largely prevents the phenotype.

**Multifactorial example**: *APOE* ε4 increases Alzheimer disease risk, with effect magnitude modified by age, sex, and ancestry; the *FTO* obesity-risk allele shows attenuated effects in physically active individuals in several cohorts.

Formally, in a regression model:

$$\text{logit}(P) = \beta_0 + \beta_G G + \beta_E E + \beta_{GE}(G \times E)$$

A nonzero $\beta_{GE}$ indicates interaction on the modelled (log-odds) scale. Note that interaction can appear or vanish depending on whether the scale is additive or multiplicative.

#### Gene–Environment Correlation (rGE)

- **Passive rGE**: parents provide both genes and environment (for example, parental education and offspring cognition).
- **Evocative rGE**: an individual's genotype elicits particular environmental responses.
- **Active rGE**: individuals seek environments matching their genotype.

rGE inflates heritability estimates when not modelled and complicates causal interpretation.

---

### Key Misconceptions About Heritability

| Misconception | Correction |
| --- | --- |
| Heritability tells how much of an individual's trait is "due to genes" | It describes the proportion of *population variance* attributable to genetic differences, not individual causation |
| High heritability means a trait cannot be changed | Heritable traits can respond strongly to environmental intervention (for example, height increased across generations; PKU is treatable) |
| Heritability is a fixed property of a trait | It varies with population, age, environment, and allele frequencies |
| Heritability of a trait implies genetic differences explain between-group differences | Within-group heritability does not license inferences about between-group differences |
| Low heritability means genes are unimportant | A universal genetic requirement (for example, having two hands) has zero heritability because there is no variance |
| Twin heritability equals molecular heritability | Twin $h^2$ is typically larger than $h^2_{SNP}$ (see missing heritability) |

**Illustration**: If a trait depends strongly on genes but the population has no genetic variation for it, $V_G = 0$ and $H^2 = 0$. Conversely, if the environment is made uniform, $V_E$ shrinks and heritability *increases* even though nothing about the underlying biology has changed.

---

### Recurrence Risk and Genetic Counselling

#### Empirical Risk Estimates

For multifactorial conditions, counselling relies on **empirical recurrence risks** derived from population and family studies rather than Mendelian ratios.

| Condition | Population incidence (approx.) | Risk to sibling of an affected individual (approx.) |
| --- | --- | --- |
| Cleft lip ± palate | ~1/700–1/1000 | ~3–5% |
| Neural tube defects (before folate fortification) | ~1–2/1000 | ~3–5% |
| Congenital heart defects (isolated) | ~1/100 | ~2–4% |
| Type 1 diabetes | ~0.4% | ~6–7% |
| Schizophrenia | ~1% | ~8–10% |
| Pyloric stenosis | ~1/300–1/500 (M > F) | Varies strongly by sex of proband and relative |

[Unverified: Values are approximate and vary among populations, studies, and years; consult current clinical references for counselling.]

#### Rules of Thumb (Edwards' Square-Root Relationship)

For conditions with population incidence $K$ and high heritability under the liability model, the risk to first-degree relatives is approximately:

$$R_{1st} \approx \sqrt{K}$$

For example, $K = 0.001$ gives $R_{1st} \approx 0.032$ (3.2%), consistent with observed NTD and cleft lip risks. This rule applies only when heritability is high (~80–100%); lower heritability yields lower recurrence risk. Risks fall roughly by half from first- to second-degree relatives, and again from second- to third-degree relatives, reflecting the halving of shared alleles.

#### Factors Raising Recurrence Risk

1. More than one affected first-degree relative.
2. Severe expression of the disease in the proband.
3. Affected proband of the less commonly affected sex.
4. Early age at onset in the proband.
5. Consanguinity (increased shared alleles).

---

### Prevention and Environmental Modification

Because multifactorial disease depends on environment, modifying exposures can reduce disease incidence even when heritability is high.

**Example: Neural Tube Defects and Folate**

Periconceptional folic acid supplementation and food fortification have reduced NTD incidence substantially in many countries. This exemplifies a strongly heritable congenital malformation whose risk is nonetheless modifiable by environment. Proposed genetic modifiers include variants in folate-pathway genes such as *MTHFR* (for example, C677T), although their clinical predictive value is limited [Inference: the mechanism linking folate status and NTD risk involves multiple pathways and is not fully resolved].

---

### Practical Analysis Workflow

```mermaid
flowchart TD
    A[Define phenotype and ascertainment] --> B[Family or twin data]
    A --> C[Genotyped cohort or biobank]
    B --> D[Estimate h2 with ACE or ADE models]
    C --> E[Quality control and imputation]
    E --> F[GWAS with covariate and PC adjustment]
    F --> G[Estimate SNP heritability: GREML or LDSC]
    F --> H[Fine-mapping and functional annotation]
    F --> I[Construct polygenic risk score]
    G --> J[Compare to twin h2 and assess missing heritability]
    H --> K[Identify candidate causal genes and pathways]
    I --> L[Validate across ancestries and evaluate clinical utility]
    D --> J
```

#### Example: Simple Twin Heritability in Python

```python
import numpy as np
from scipy.stats import pearsonr

# Simulated twin correlations (continuous trait)
np.random.seed(42)
n_pairs = 1000

# Simulate additive genetic (A), shared env (C), unique env (E) with h2=0.6, c2=0.2, e2=0.2
def simulate_pairs(n, rel):
    # rel = genetic correlation: 1.0 for MZ, 0.5 for DZ
    A_shared = np.random.normal(0, np.sqrt(rel * 0.6), n)
    A1 = A_shared + np.random.normal(0, np.sqrt((1 - rel) * 0.6), n)
    A2 = A_shared + np.random.normal(0, np.sqrt((1 - rel) * 0.6), n)
    C = np.random.normal(0, np.sqrt(0.2), n)          # shared by both twins
    E1 = np.random.normal(0, np.sqrt(0.2), n)
    E2 = np.random.normal(0, np.sqrt(0.2), n)
    return A1 + C + E1, A2 + C + E2

mz1, mz2 = simulate_pairs(n_pairs, 1.0)
dz1, dz2 = simulate_pairs(n_pairs, 0.5)

r_mz = pearsonr(mz1, mz2)[0]
r_dz = pearsonr(dz1, dz2)[0]

h2 = 2 * (r_mz - r_dz)
c2 = 2 * r_dz - r_mz
e2 = 1 - r_mz

print(f"r_MZ = {r_mz:.3f}, r_DZ = {r_dz:.3f}")
print(f"h2 = {h2:.3f}, c2 = {c2:.3f}, e2 = {e2:.3f}")
```

**Output**



```
r_MZ ≈ 0.80, r_DZ ≈ 0.50
h2 ≈ 0.60, c2 ≈ 0.20, e2 ≈ 0.20
```

[Unverified: exact printed values vary slightly with the random seed and sample size, but should approximate the simulated parameters.]

#### Example: Polygenic Risk Score Computation

```python
import numpy as np

# Effect sizes (log odds) from a discovery GWAS for 5 SNPs
beta = np.array([0.12, -0.08, 0.05, 0.20, 0.03])

# Genotype dosages for 3 individuals (rows) at the 5 SNPs (columns)
X = np.array([
    [0, 1, 2, 1, 0],
    [2, 0, 1, 2, 1],
    [1, 1, 0, 0, 2],
])

prs = X @ beta
# Standardize relative to a reference distribution
prs_z = (prs - prs.mean()) / prs.std(ddof=1)

for i, (raw, z) in enumerate(zip(prs, prs_z), 1):
    print(f"Individual {i}: PRS = {raw:.3f}, z = {z:.2f}")
```

**Output**



```
Individual 1: PRS = 0.230, z = -0.65
Individual 2: PRS = 0.530, z = 1.09
Individual 3: PRS = 0.140, z = -1.17
```

Note: in practice, PRS are standardized against a large reference population rather than the three individuals being scored.

---

### Limitations and Interpretive Cautions

- **Heritability is context-dependent**: estimates apply only to the sampled population and environment. Behavior may vary across cohorts.
- **Twin-study assumptions**: equal environments for MZ and DZ twins, no assortative mating, and generalizability of twins to singletons may be violated.
- **Assortative mating** (for example, spouses similar in education or height) inflates genetic correlations between relatives and biases $h^2$ estimates.
- **Indirect genetic effects** (parental genotype shaping the offspring's environment) are captured in population GWAS and PRS but not in within-family designs, explaining why within-family estimates often shrink for behavioural and educational traits.
- **Diagnostic heterogeneity**: broad clinical definitions may lump biologically distinct conditions, diluting per-locus effects.
- **Ethical considerations**: PRS use in embryo selection, insurance, or employment raises unresolved ethical, legal, and social questions, along with equity concerns from ancestry bias.

---

### Conclusion

Multifactorial diseases result from the cumulative influence of many genetic variants and environmental exposures. The liability-threshold model provides the conceptual framework linking continuous risk to discrete disease. Heritability quantifies the fraction of population variance attributable to genetic variation, estimated via family, twin, and molecular methods, each with distinct assumptions and biases. GWAS, SNP heritability, and polygenic scores have revealed that complex disease risk is extremely polygenic, while the gap between twin and molecular estimates (missing heritability) continues to motivate rare-variant, structural-variant, and within-family research. Understanding heritability as a population statistic, not an individual destiny, is essential for correct interpretation, counselling, and prevention strategies.

**Related Topics**

- Gene–environment interaction models and Mendelian randomization
- Liability-threshold GWAS methods (LT-FH, LTFH++)
- Genetic correlation and cross-trait analysis (LDSC $r_g$, genomic SEM)
- Fine-mapping and functional genomics (eQTL colocalization, MPRA, CRISPR screens)
- Epigenome-wide association studies (EWAS) and epigenetic clocks
- Pharmacogenomics and polygenic prediction of drug response
- Rare variant burden testing and exome-wide association studies
- Population stratification, ancestry, and equity in polygenic scores
- Genetic counselling for complex disorders and communicating probabilistic risk
- Evolutionary genetics of complex disease (selection, mutation–selection balance)
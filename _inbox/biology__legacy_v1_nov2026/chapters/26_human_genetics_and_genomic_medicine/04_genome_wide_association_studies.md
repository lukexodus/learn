## Genome Wide Association Studies


A **genome-wide association study (GWAS)** is a hypothesis-free scan that tests hundreds of thousands to tens of millions of genetic variants across the genomes of many individuals. It looks for variants whose allele frequencies differ systematically between people with and without a disease (case-control design) or that correlate with a quantitative trait (for example height, LDL cholesterol, or blood pressure). It rests on **linkage disequilibrium (LD)**, the non-random correlation between alleles at nearby positions. A genotyped variant can therefore "tag" an untyped causal variant nearby, so the whole genome can be surveyed without sequencing every base. GWAS has become the standard tool for discovering the genetic architecture of common, complex traits, and its results feed risk prediction, drug-target discovery, and causal inference.

**Key Points**

- A GWAS tests one variant at a time (or one variant per regression model) for association with a phenotype, adjusting for covariates such as age, sex, and genetic ancestry.
- The conventional genome-wide significance threshold is $p < 5 \times 10^{-8}$, a Bonferroni-type correction for roughly one million effectively independent common-variant tests in European-ancestry genomes.
- Typical common-variant effects are small, with odds ratios of about 1.05–1.3 per allele, so thousands to millions of participants are needed.
- An associated variant marks a **locus**, not necessarily a causal variant or gene. Fine-mapping, functional annotation, and expression colocalization are needed to move from association to mechanism.
- Most associated variants (roughly 90% in early catalogues) lie in non-coding regions and are enriched in regulatory elements.
- Population stratification, cryptic relatedness, batch effects, and differential genotyping between cases and controls are the main sources of false positives. Principal components, mixed models, and LD score regression address them.
- Meta-analysis across cohorts and biobanks is the main route to the sample sizes required for discovery.
- Participants of European ancestry still dominate published GWAS, which limits the portability of results and polygenic scores to other ancestries.
- Downstream uses include polygenic risk scores, Mendelian randomization, heritability and genetic correlation estimation, and genetically supported drug-target prioritization.

---

### Rationale and Scope

#### Why Genome-Wide Association

Before GWAS, genetic studies of common disease relied on **linkage analysis** in families and on **candidate-gene association studies**. Linkage has low power for variants with modest effects. Candidate-gene studies depend on prior biological hypotheses, were usually underpowered, and many of their findings failed to replicate. GWAS removed the need for a prior hypothesis. It also exploited the **common disease–common variant (CDCV) hypothesis**, which proposes that a substantial share of the heritable risk of common diseases comes from common alleles (minor allele frequency above about 1–5%) with modest effects. Association tests are more powerful than linkage for such variants.

#### What a GWAS Can and Cannot Show

| A GWAS can | A GWAS cannot (by itself) |
| --- | --- |
| Identify genomic regions where variation is statistically associated with a trait | Prove that the lead variant is causal |
| Estimate per-allele effect sizes and allele frequencies | Identify the target gene with certainty |
| Estimate SNP heritability and genetic correlation between traits (with summary-statistic methods) | Establish a causal role of an environmental exposure |
| Support polygenic scores and causal inference through Mendelian randomization | Explain the biology without functional follow-up |

#### Core Concepts (Refresher)

| Term | Definition |
| --- | --- |
| Single-nucleotide polymorphism (SNP) | A single-base variant present in a substantial fraction (conventionally above 1%) of a population |
| Minor allele frequency (MAF) | Frequency of the less common allele at a variant |
| Linkage disequilibrium (LD) | Non-random association of alleles at different loci. Measured by $D = p_{AB} - p_A p_B$ and by the squared correlation $r^2$ |
| Haplotype | A combination of alleles on one chromosome that tend to be inherited together |
| Tag SNP | A genotyped variant that is highly correlated ($r^2$ close to 1) with other variants in its region |
| Hardy-Weinberg equilibrium (HWE) | Expected genotype frequencies $p^2, 2pq, q^2$ under random mating, no selection, and no population structure |
| Effect allele | The allele whose dosage is coded 0, 1, or 2 in the regression. The effect estimate refers to this allele |
| Allele dosage | The number of copies of the effect allele (0, 1, 2), or an expected fractional value for imputed variants |
| Locus | A genomic region containing one or more correlated associated variants (a "peak") |
| Lead (index) variant | The variant with the smallest p-value in a locus |
| Credible set | The smallest set of variants with a specified posterior probability (for example 95%) of containing the causal variant |

The LD correlation between two biallelic variants A and B is:

$$r^2 = \frac{D^2}{p_A(1-p_A)\,p_B(1-p_B)}$$

If a tag SNP has correlation $r^2$ with the causal variant, the non-centrality of its association test is approximately multiplied by $r^2$. Roughly $1/r^2$ times more samples are then needed to detect the signal through the tag than through the causal variant itself.

---

### Historical Milestones

- **1996:** Risch and Merikangas argue that association studies in large samples have greater power than linkage to detect common variants of modest effect.
- **2002:** An early genome-scale case-control association study of myocardial infarction in a Japanese cohort tests about 90,000 SNPs and identifies the *LTA* gene region.
- **2002–2005:** The International HapMap Project catalogues common variation and LD across populations. High-density SNP arrays make genome-wide genotyping affordable.
- **2005:** A GWAS of age-related macular degeneration (96 cases and 50 controls) identifies the *CFH* Y402H variant. It is widely regarded as the first major GWAS success, and it succeeded because the effect was large.
- **2007:** The Wellcome Trust Case Control Consortium (WTCCC) analyzes about 14,000 cases of seven diseases against about 3,000 shared controls. It establishes quality-control standards, the $5 \times 10^{-8}$ convention, and replication norms. Loci such as 9p21 (coronary artery disease), *FTO* (obesity), and *TCF7L2* (type 2 diabetes) are established.
- **2008:** Pe'er and others, and Dudbridge and Gusnanto, derive the genome-wide significance threshold from the effective number of independent tests.
- **2008–2015:** The 1000 Genomes Project provides reference haplotypes for imputation. Consortia (GIANT, DIAGRAM, CARDIoGRAMplusC4D, PGC, among others) pool hundreds of thousands of samples through meta-analysis. The problem of "missing heritability" is widely discussed.
- **2010 onward:** LD score regression (2015), mixed-model association, fine-mapping, expression colocalization, and Mendelian randomization become routine.
- **2015–present:** Biobanks with genotype and electronic health record data (UK Biobank, FinnGen, Million Veteran Program, BioBank Japan, All of Us, and others) permit GWAS of hundreds to thousands of phenotypes. GWAS of height reaches more than five million individuals and thousands of independent signals.
- **2020s:** Whole-exome and whole-genome sequencing in biobanks extends association testing to rare variants. Multi-ancestry GWAS and multi-ancestry polygenic scores become a priority.

---

### Study Designs

| Design | Description | Strengths | Limitations |
| --- | --- | --- | --- |
| Population case-control | Compare allele frequencies in affected individuals and unaffected controls | Efficient for rarer diseases; can use shared controls | Sensitive to stratification, selection bias, and differential genotyping |
| Cohort / biobank (quantitative or binary traits) | Genotype a large population sample linked to measurements or health records | Many phenotypes from one genotype set; prospective data | Healthy-volunteer bias; phenotype misclassification from health records |
| Family-based (TDT and trio designs) | Compare alleles transmitted and not transmitted from heterozygous parents to affected offspring | Immune to population stratification | Requires parental DNA; lower power per individual |
| Within-sibship GWAS | Regress sibling phenotype differences on genotype differences | Controls for population structure and indirect (parental) genetic effects | Large sample of sibling pairs needed; reduced power |
| Admixture mapping | Tests association between local ancestry and phenotype in admixed populations | Powerful for traits whose risk differs across ancestral populations | Detects broad regions, needs ancestry-informative markers |
| Extreme-phenotype designs | Genotype individuals from the tails of a trait distribution | Increases power per genotyped sample | Risk of non-generalizable estimates |
| Proxy-phenotype GWAS ("GWAS-by-proxy") | Uses family history of a disease in participants as a proxy for disease status | Inflates effective sample size for late-onset diseases (for example Alzheimer disease) | Effect estimates are diluted and need rescaling |

The **transmission disequilibrium test (TDT)** counts, among heterozygous parents, how often each allele is transmitted ($b$) to an affected child versus not transmitted ($c$):

$$\chi^2_{TDT} = \frac{(b-c)^2}{b+c}, \quad 1\ \text{degree of freedom}$$

#### Phenotype Definition and Control Selection

- **Cases:** Use consistent, validated diagnostic criteria. Heterogeneous case definitions dilute genetic effects. In electronic health record biobanks, groups of billing codes (for example "phecodes") serve as proxies, and misclassification reduces power.
- **Controls:** Population controls are acceptable for rare diseases, but "screened" controls free of the disease increase power for common diseases. Controls should be ancestry-matched and ascertained similarly to cases. Shared controls cut cost but must be genotyped and processed identically.
- **Quantitative traits:** Adjust for age, sex, and ancestry principal components. Consider known modifiers (for example correcting LDL cholesterol for statin use). Rank-based inverse normal transformation is common for skewed traits. It standardizes the distribution but can alter effect-size interpretation. Adjusting for a heritable covariate that is itself influenced by the trait (such as body mass index in a study of a metabolic trait) can create **collider bias**.
- **Binary traits in biobanks:** Case-control ratios can be extremely imbalanced (for example 1:100). This affects the calibration of standard tests for rare variants.

---

### Genotyping and Imputation

#### Genotyping Technologies

| Technology | Content | Typical use |
| --- | --- | --- |
| SNP genotyping arrays | About 0.5–2 million tag and content-optimized variants | Most large GWAS. Cheap per sample, used with imputation |
| Whole-exome sequencing | Protein-coding regions | Rare coding variants, gene-burden tests |
| Whole-genome sequencing (WGS) | Nearly all variation including non-coding and structural variants | Rare and low-frequency variant discovery; reference panels |
| Low-pass sequencing | Shallow sequencing (for example 0.5–2×) combined with imputation | Cost-effective alternative to arrays in some populations |

#### Imputation

**Genotype imputation** infers genotypes at untyped variants by matching a study sample's haplotypes to a densely sequenced **reference panel**. It involves two steps: **phasing** (inferring haplotypes, for example with Eagle or SHAPEIT) and **imputation** (for example with minimac4, Beagle, or IMPUTE5).

| Reference panel | Approximate content |
| --- | --- |
| 1000 Genomes Project (phase 3) | About 2,500 individuals from 26 populations, tens of millions of variants |
| Haplotype Reference Consortium (HRC) | About 32,000 individuals of mostly European ancestry |
| TOPMed | Roughly 100,000 deeply sequenced genomes across multiple ancestries |

Imputed genotypes are stored as **dosages** (expected allele counts, 0–2) or genotype probabilities. Imputation quality is reported as an INFO score (IMPUTE) or $R^2$ (minimac), and variants are usually filtered at a threshold (commonly 0.3 for common variants, with stricter values for low-frequency variants, depending on the study). Imputation accuracy declines for rare variants and when the panel poorly represents the study population. Choose a panel that matches the study ancestry whenever possible.

**Practical considerations**

- **Genome build:** GRCh37 and GRCh38 coordinates differ. Mixing builds shifts variant positions, so lift over carefully and record the build.
- **Strand and allele coding:** Strand mismatches between the study data and the reference panel must be corrected. Palindromic A/T and C/G SNPs are ambiguous and are resolved using allele frequency or removed.
- **Variant identifiers:** Prefer unambiguous `chr:pos:ref:alt` identifiers over rsIDs, especially for indels and multiallelic sites.

---

### Quality Control

Quality control (QC) protects against technical artifacts that mimic association. The thresholds below are typical values, and the exact choices differ by study design, array, and ancestry.

| Level | Check | Typical criterion | Purpose |
| --- | --- | --- | --- |
| Sample | Call rate | Exclude if missingness above about 2–5% | Remove poor-quality DNA |
| Sample | Sex check | Compare X-chromosome heterozygosity (F statistic) with reported sex | Detect sample swaps |
| Sample | Heterozygosity | Exclude outliers (for example beyond ±3 SD) | Contamination or inbreeding |
| Sample | Relatedness | KING kinship above about 0.0884 (second-degree or closer) → keep one of each pair, or model relatedness | Avoid inflated statistics from duplicated information |
| Sample | Ancestry | Principal components relative to a reference panel; exclude outliers or analyze groups separately | Control population structure |
| Variant | Call rate | Exclude if missingness above about 1–5% | Genotyping failures |
| Variant | HWE | Exclude if $p < 10^{-6}$ in controls (or the whole sample for quantitative traits) | Genotyping errors |
| Variant | Differential missingness | Test missingness between cases and controls | Flag platform or batch artifacts |
| Variant | MAF | Exclude below about 0.01 (common-variant GWAS) | Unstable estimates |
| Variant | Imputation quality | INFO or $R^2$ above about 0.3–0.8 | Remove poorly imputed variants |
| Study | Batch and plate effects | Randomize cases and controls across plates and arrays; test for plate association | Prevent spurious signals |

HWE is tested in controls rather than cases, because a true disease-associated variant can deviate from HWE in cases.

---

### Association Testing

#### Genotype Models

| Model | Coding (dosage of effect allele) | Notes |
| --- | --- | --- |
| Additive (default) | 0, 1, 2 | Good power under additive, dominant, and recessive-like effects; one degree of freedom |
| Dominant | 0 for AA, 1 for Aa or aa | Used for specific hypotheses |
| Recessive | 0 for AA or Aa, 1 for aa | Used for specific hypotheses |
| Genotypic | Separate parameters for Aa and aa | Two degrees of freedom; lower power if the effect is additive |
| Heterozygote advantage | Tests the heterozygote effect | Rare in practice |

#### Allelic Test (Case-Control Counts)

With allele counts $a$ and $b$ (risk allele and other allele) among cases and $c$ and $d$ among controls, and $n = a+b+c+d$:

$$\chi^2 = \frac{n\,(ad-bc)^2}{(a+b)(c+d)(a+c)(b+d)}$$

This has one degree of freedom under the null. Because it treats alleles as independent observations, it assumes Hardy-Weinberg equilibrium and no stratification. Regression-based tests are preferred in practice because they accommodate covariates.

#### Regression Models

For individual $i$, let $g_i$ be the effect-allele dosage and $\mathbf{c}_i$ a vector of covariates (age, sex, ancestry principal components, batch).

**Quantitative trait (linear regression):**

$$y_i = \alpha_0 + \beta\, g_i + \boldsymbol{\gamma}^\top \mathbf{c}_i + \epsilon_i$$

**Binary trait (logistic regression):**

$$\text{logit}\,P(y_i=1) = \alpha_0 + \beta\, g_i + \boldsymbol{\gamma}^\top \mathbf{c}_i$$

The effect size $\hat\beta$ is the change in the trait per effect allele (linear) or the log odds ratio per effect allele (logistic), so $\text{OR} = e^{\hat\beta}$. The Wald statistic is $z = \hat\beta/\widehat{SE}$ with two-sided $p = 2\Phi(-|z|)$. Score tests and likelihood-ratio tests are alternatives. Score tests are computationally cheaper because the null model is fit once per trait.

#### Mixed Models and Whole-Genome Regression

When the sample contains related individuals or subtle structure, a **linear mixed model** adds a random polygenic effect:

$$\mathbf{y} = X\boldsymbol{\alpha} + \mathbf{g}\,\beta + \mathbf{u} + \boldsymbol{\epsilon}, \qquad \mathbf{u}\sim N(0,\sigma_g^2 K),\quad \boldsymbol{\epsilon}\sim N(0,\sigma_e^2 I)$$

where $K$ is the **genetic relatedness matrix (GRM)**, with entries:

$$K_{ik} = \frac{1}{M}\sum_{j=1}^{M}\frac{(g_{ij}-2f_j)(g_{kj}-2f_j)}{2f_j(1-f_j)}$$

and $f_j$ is the allele frequency of variant $j$. Modern tools use a **leave-one-chromosome-out (LOCO)** scheme, building the polygenic term from all chromosomes except the one being tested. This avoids "proximal contamination", where the tested variant is included in its own random effect and reduces power.

#### Handling Case-Control Imbalance and Rare Variants

When cases are much rarer than controls, standard logistic score tests can give miscalibrated p-values for low-frequency variants. Two remedies are the **saddlepoint approximation (SPA)**, used by SAIGE, and **Firth penalized regression**, used by REGENIE and PLINK 2 (through its Firth fallback). Both address the failure of asymptotic normal approximations in sparse tables.

**Effective sample size** for a case-control study, equivalent to a balanced design:

$$N_{eff} = \frac{4}{1/N_{cases} + 1/N_{controls}}$$

For 10,000 cases and 100,000 controls, $N_{eff} \approx 36{,}364$. Adding controls beyond roughly a 4:1 to 10:1 ratio yields diminishing returns.

#### Software Overview

| Tool | Approach | Notes |
| --- | --- | --- |
| PLINK 1.9 / 2.0 | Linear and logistic regression; Firth fallback; QC; PCA | Standard for QC and small to medium analyses |
| BOLT-LMM | Mixed model with Bayesian mixture prior | Efficient for biobank-scale quantitative traits |
| SAIGE / SAIGE-GENE | Mixed logistic model with SPA | Handles imbalance, gene-based tests |
| REGENIE | Two-step whole-genome regression with Firth/SPA | Fast, scalable, supports quantitative and binary traits |
| fastGWA / fastGWA-GLMM (GCTA) | Sparse GRM mixed models | Scalable to very large cohorts |
| GEMMA, EMMAX | Mixed models | Common in model organisms and smaller human cohorts |
| METAL | Meta-analysis | Standard-error or sample-size-weighted schemes |

Software flags and behaviors change between versions, so consult the documentation of the version used.

```mermaid
flowchart TD
    A["Select phenotype and covariates"] --> B{"Quantitative or binary?"}
    B -->|Quantitative| C{"Related individuals or biobank scale?"}
    B -->|Binary| D{"Severe case-control imbalance or rare variants?"}
    C -->|No| E["Linear regression with ancestry PCs (PLINK 2)"]
    C -->|Yes| F["Mixed model or whole-genome regression (BOLT-LMM, REGENIE, fastGWA)"]
    D -->|No| G["Logistic regression with ancestry PCs"]
    D -->|Yes| H["SPA or Firth-corrected model (SAIGE, REGENIE)"]
    E --> I["Per-variant beta, SE, p-value"]
    F --> I
    G --> I
    H --> I
```

#### The X Chromosome and Special Regions

- The **X chromosome** is often excluded in older GWAS because of analytical complexity. Common practice codes males as 0 or 2 (assuming full dosage compensation) and includes sex as a covariate, or analyzes the sexes separately and meta-analyzes. Pseudo-autosomal regions are handled as autosomes. Models of X-inactivation affect power.
- The **HLA region** has extreme LD and high allelic diversity. Association there is often analyzed after imputing classical HLA alleles and amino-acid positions (for example with SNP2HLA or HIBAG), and independent signals are resolved by conditional analysis.

---

### Statistical Power and Sample Size

#### Determinants of Power

Power depends on sample size, effect size, allele frequency, the significance threshold, the genotype model, and LD between the tested variant and the causal variant. For an additive quantitative trait scaled to unit variance, with per-allele effect $\beta$ (in SD units) and effect-allele frequency $f$, the variance explained by one variant is:

$$R^2 = 2f(1-f)\beta^2$$

The association statistic follows a non-central $\chi^2_1$ distribution with non-centrality parameter approximately:

$$\lambda \approx \frac{N\,R^2}{1-R^2}$$

Power is $P(\chi^2_{1,\lambda} > c_\alpha)$ where $c_\alpha$ is the critical value for the chosen $\alpha$. Solving for $N$ at a given power gives:

$$N \approx \frac{(z_{1-\alpha/2} + z_{1-\gamma})^2\,(1-R^2)}{R^2}$$

where $\gamma$ is the type II error probability, so $1-\gamma$ is the power. At $\alpha = 5\times10^{-8}$ and 80% power, $(z_{1-\alpha/2} + z_{1-\gamma})^2 \approx 39.6$.

**Example**

```python
from statistics import NormalDist

nd = NormalDist()
alpha, power = 5e-8, 0.80
z_alpha = -nd.inv_cdf(alpha / 2)          # two-sided critical z
z_power = nd.inv_cdf(power)
ncp_needed = (z_alpha + z_power) ** 2     # non-centrality needed for 80% power

def required_n(maf, beta_sd):
    r2 = 2 * maf * (1 - maf) * beta_sd ** 2
    return ncp_needed * (1 - r2) / r2

print(f"Required NCP = {ncp_needed:.1f}")
print("MAF   beta(SD)   approx. N")
for beta in (0.05, 0.02):
    for maf in (0.05, 0.30, 0.50):
        n = required_n(maf, beta)
        print(f"{maf:.2f}  {beta:.2f}       {round(n, -3):>10,.0f}")

cases, controls = 10_000, 100_000
n_eff = 4 / (1 / cases + 1 / controls)
print(f"Effective N for {cases:,} cases and {controls:,} controls = {n_eff:,.0f}")
```

**Output**

```text
Required NCP = 39.6
MAF   beta(SD)   approx. N
0.05  0.05          167,000
0.30  0.05           38,000
0.50  0.05           32,000
0.05  0.02        1,042,000
0.30  0.02          236,000
0.50  0.02          198,000
Effective N for 10,000 cases and 100,000 controls = 36,364
```

The calculation assumes a perfectly typed causal variant, an additive model, a normally distributed trait, and independent observations. Real studies need larger samples to account for imperfect tagging and imputation, covariate adjustment, and relatedness. A halving of the per-allele effect size raises the required sample size roughly fourfold, and lower allele frequency raises it substantially.

#### The Winner's Curse

Effect sizes of variants selected because they passed a stringent threshold tend to be overestimated, particularly when the study is underpowered for that variant. Replication in an independent sample, or shrinkage methods that correct for selection, give less biased estimates.

---

### Significance Thresholds and Multiple Testing

Testing millions of variants inflates false positives. At $\alpha = 0.05$ per test, 1,000,000 independent tests would yield about 50,000 false positives. Because of LD, common variants in a European-ancestry genome represent about one million effectively independent tests, so a Bonferroni correction gives:

$$\alpha_{GW} = \frac{0.05}{10^6} = 5\times10^{-8}$$

| Threshold | Typical meaning |
| --- | --- |
| $p < 5\times10^{-8}$ | Genome-wide significant (conventional) |
| $p < 1\times10^{-5}$ | "Suggestive" association, requiring replication |
| $p < 5\times10^{-9}$–$10^{-8}$ and stricter | Proposed for sequencing-based studies with many rare variants or for populations with more diversity and shorter LD blocks (exact values depend on method and MAF stratum) |

Additional corrections may apply when many phenotypes are tested (for example the hundreds to thousands of traits in a biobank-wide scan). Some analyses use false discovery rate control for exploratory analyses of secondary results. Genome-wide significance is a statistical threshold and does not on its own confirm that an association is real. Replication, consistency across cohorts, and orthogonal evidence strengthen conclusions.

---

### Confounding and Bias

#### Population Stratification

When allele frequencies and disease prevalence both differ across ancestral subpopulations, ancestry confounds the genotype–phenotype relationship, and variants that merely differ in frequency between groups appear associated. Controls include:

- **Principal components (PCs)** of genotypes (typically 5–20) as covariates.
- **Mixed models** that model relatedness and structure through the GRM.
- **Family-based designs** (TDT, within-sibship) that are immune to stratification.
- **Ancestry-matched sampling** and analysis within homogeneous groups followed by meta-analysis.

PCs capture broad structure better than fine-scale geographic or environmental structure, and residual stratification can persist in very large studies (for example for traits like height, which differ along geographic gradients).

#### Genomic Inflation and LD Score Regression

The **genomic inflation factor** compares the median observed test statistic with its null expectation:

$$\lambda_{GC} = \frac{\text{median}(\chi^2_{obs})}{0.4549}$$

where 0.4549 is the median of a $\chi^2$ distribution with one degree of freedom. A value near 1 indicates well-calibrated tests. A value above 1 can reflect confounding, but it can also reflect true polygenicity, since many variants are truly associated and large GWAS routinely have $\lambda_{GC}$ well above 1. Dividing all statistics by $\lambda_{GC}$ ("genomic control") is conservative for polygenic traits.

**LD score regression (LDSC)** separates polygenic signal from confounding. A variant in a region of high LD "tags" more variants and so has a larger expected association statistic under polygenicity, whereas confounding inflates statistics regardless of LD:

$$E[\chi^2_j] = \frac{N h^2_{SNP}}{M}\,\ell_j + N a + 1$$

Here $N$ is the sample size, $M$ the number of variants, $h^2_{SNP}$ the SNP heritability, $\ell_j$ the LD score of variant $j$, and $a$ captures confounding. The **intercept** is $1 + Na$. An intercept near 1 suggests little confounding, and the **attenuation ratio** $(\text{intercept}-1)/(\overline{\chi^2}-1)$ estimates the fraction of inflation due to confounding.

**Example**

```python
from statistics import median

chi2 = [0.05, 0.20, 0.35, 0.52, 0.61, 0.90, 1.40, 2.30, 4.10]
lam_gc = median(chi2) / 0.4549
print(f"lambda_GC = {lam_gc:.2f}")

mean_chi2, ldsc_intercept = 1.50, 1.05
ratio = (ldsc_intercept - 1) / (mean_chi2 - 1)
print(f"LDSC attenuation ratio = {ratio:.2f}")
```

**Output**

```text
lambda_GC = 1.34
LDSC attenuation ratio = 0.10
```

The first number comes from a toy list of nine statistics. Real genome-wide estimates use millions of variants.

#### Other Sources of Bias

| Bias | Mechanism | Mitigation |
| --- | --- | --- |
| Cryptic relatedness / duplicates | Related individuals share alleles and phenotype | Relatedness filtering, mixed models |
| Batch and platform effects | Cases and controls genotyped on different arrays or plates | Randomization, joint calling, differential-missingness filters |
| Differential genotyping error | Systematic error correlated with case status | Stringent variant QC, visual cluster plots for top hits |
| Selection and ascertainment | Cases or participants not representative (for example severe cases only, healthy-volunteer biobanks) | Careful sampling description, sensitivity analyses |
| Collider bias | Conditioning on a covariate affected by both genotype and trait | Avoid adjusting for downstream heritable covariates without justification |
| Assortative mating | Non-random mating on the trait induces correlations among causal alleles | Within-family estimates; interpretation caution |
| Indirect genetic effects ("genetic nurture") | Parental genotypes affect offspring phenotype through the environment | Within-sibship and trio designs |
| Winner's curse | Selection on significance overestimates effects | Independent replication, shrinkage |
| Allele-coding and strand errors | Mismatched effect alleles across cohorts | Harmonization, frequency checks, palindromic SNP handling |

---

### Visualization and Reporting of Results

#### Manhattan Plot

A **Manhattan plot** shows $-\log_{10}(p)$ for each variant against its genomic position. Chromosomes are alternately shaded, and peaks mark loci. A horizontal line is drawn at the genome-wide significance threshold.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 680 350" width="680" height="350" font-family="sans-serif" font-size="12">
<title>Manhattan Plot Schematic (svg_diagram)</title>
<text x="340" y="22" text-anchor="middle" font-size="15" font-weight="bold" fill="currentColor">Manhattan Plot Schematic (svg_diagram)</text>
<line x1="60" y1="45" x2="60" y2="290" stroke="currentColor" stroke-width="1.5" />
<line x1="60" y1="290" x2="660" y2="290" stroke="currentColor" stroke-width="1.5" />
<g fill="currentColor" font-size="11" text-anchor="end">
<text x="54" y="294">0</text>
<text x="54" y="254">2</text>
<text x="54" y="214">4</text>
<text x="54" y="174">6</text>
<text x="54" y="134">8</text>
<text x="54" y="94">10</text>
<text x="54" y="54">12</text>
</g>
<text transform="rotate(-90 16 170)" x="16" y="170" text-anchor="middle" fill="currentColor">-log10(P)</text>
<line x1="60" y1="144" x2="660" y2="144" stroke="currentColor" stroke-width="1.5" stroke-dasharray="8 4" />
<line x1="60" y1="190" x2="660" y2="190" stroke="currentColor" stroke-width="1" stroke-dasharray="2 4" />
<text x="66" y="138" fill="currentColor" font-size="11">p = 5e-8 (genome-wide significance)</text>
<text x="66" y="184" fill="currentColor" font-size="11">p = 1e-5 (suggestive)</text>
<g fill="currentColor" fill-opacity="0.9">
<circle cx="68" cy="284" r="2.2" /><circle cx="75" cy="276" r="2.2" /><circle cx="83" cy="288" r="2.2" /><circle cx="90" cy="272" r="2.2" /><circle cx="97" cy="281" r="2.2" /><circle cx="104" cy="286" r="2.2" /><circle cx="72" cy="262" r="2.2" /><circle cx="100" cy="255" r="2.2" />
<circle cx="166" cy="283" r="2.2" /><circle cx="173" cy="279" r="2.2" /><circle cx="181" cy="287" r="2.2" /><circle cx="195" cy="284" r="2.2" />
<circle cx="190" cy="80" r="2.6" /><circle cx="188" cy="96" r="2.2" /><circle cx="192" cy="104" r="2.2" /><circle cx="186" cy="122" r="2.2" /><circle cx="194" cy="128" r="2.2" /><circle cx="184" cy="150" r="2.2" /><circle cx="196" cy="160" r="2.2" /><circle cx="189" cy="176" r="2.2" /><circle cx="182" cy="196" r="2.2" /><circle cx="198" cy="210" r="2.2" /><circle cx="190" cy="225" r="2.2" />
<circle cx="266" cy="282" r="2.2" /><circle cx="274" cy="288" r="2.2" /><circle cx="282" cy="275" r="2.2" /><circle cx="290" cy="284" r="2.2" /><circle cx="298" cy="271" r="2.2" /><circle cx="305" cy="286" r="2.2" /><circle cx="285" cy="240" r="2.2" />
<circle cx="366" cy="285" r="2.2" /><circle cx="374" cy="278" r="2.2" /><circle cx="398" cy="266" r="2.2" /><circle cx="405" cy="280" r="2.2" />
<circle cx="385" cy="126" r="2.6" /><circle cx="383" cy="142" r="2.2" /><circle cx="388" cy="150" r="2.2" /><circle cx="380" cy="170" r="2.2" /><circle cx="391" cy="182" r="2.2" /><circle cx="378" cy="205" r="2.2" /><circle cx="386" cy="230" r="2.2" />
<circle cx="466" cy="281" r="2.2" /><circle cx="474" cy="287" r="2.2" /><circle cx="482" cy="276" r="2.2" /><circle cx="490" cy="284" r="2.2" /><circle cx="498" cy="270" r="2.2" /><circle cx="506" cy="288" r="2.2" /><circle cx="478" cy="232" r="2.2" />
<circle cx="566" cy="283" r="2.2" /><circle cx="574" cy="279" r="2.2" /><circle cx="598" cy="284" r="2.2" /><circle cx="606" cy="277" r="2.2" />
<circle cx="586" cy="134" r="2.6" /><circle cx="584" cy="150" r="2.2" /><circle cx="589" cy="168" r="2.2" /><circle cx="580" cy="196" r="2.2" /><circle cx="592" cy="215" r="2.2" />
</g>
<g fill="currentColor" fill-opacity="0.45">
<circle cx="115" cy="285" r="2.2" /><circle cx="122" cy="279" r="2.2" /><circle cx="130" cy="287" r="2.2" /><circle cx="138" cy="272" r="2.2" /><circle cx="146" cy="283" r="2.2" /><circle cx="153" cy="276" r="2.2" /><circle cx="127" cy="250" r="2.2" />
<circle cx="216" cy="284" r="2.2" /><circle cx="224" cy="288" r="2.2" /><circle cx="232" cy="277" r="2.2" /><circle cx="240" cy="285" r="2.2" /><circle cx="248" cy="270" r="2.2" /><circle cx="255" cy="282" r="2.2" /><circle cx="236" cy="215" r="2.2" />
<circle cx="316" cy="286" r="2.2" /><circle cx="324" cy="280" r="2.2" /><circle cx="332" cy="288" r="2.2" /><circle cx="340" cy="273" r="2.2" /><circle cx="348" cy="284" r="2.2" /><circle cx="355" cy="278" r="2.2" /><circle cx="337" cy="200" r="2.2" />
<circle cx="416" cy="283" r="2.2" /><circle cx="424" cy="288" r="2.2" /><circle cx="432" cy="276" r="2.2" /><circle cx="440" cy="285" r="2.2" /><circle cx="448" cy="271" r="2.2" /><circle cx="456" cy="281" r="2.2" />
<circle cx="516" cy="285" r="2.2" /><circle cx="524" cy="279" r="2.2" /><circle cx="532" cy="287" r="2.2" /><circle cx="540" cy="274" r="2.2" /><circle cx="548" cy="283" r="2.2" /><circle cx="555" cy="288" r="2.2" /><circle cx="530" cy="246" r="2.2" />
<circle cx="616" cy="282" r="2.2" /><circle cx="624" cy="288" r="2.2" /><circle cx="632" cy="277" r="2.2" /><circle cx="640" cy="285" r="2.2" /><circle cx="648" cy="272" r="2.2" /><circle cx="655" cy="283" r="2.2" /><circle cx="640" cy="185" r="2.2" />
</g>
<text x="190" y="68" text-anchor="middle" fill="currentColor" font-size="11">Locus A</text>
<text x="385" y="114" text-anchor="middle" fill="currentColor" font-size="11">Locus B</text>
<text x="586" y="122" text-anchor="middle" fill="currentColor" font-size="11">Locus C</text>
<g fill="currentColor" font-size="11" text-anchor="middle">
<text x="85" y="305">1</text><text x="135" y="305">2</text><text x="185" y="305">3</text><text x="235" y="305">4</text><text x="285" y="305">5</text><text x="335" y="305">6</text>
<text x="385" y="305">7</text><text x="435" y="305">8</text><text x="485" y="305">9</text><text x="535" y="305">10</text><text x="585" y="305">11</text><text x="635" y="305">12</text>
</g>
<text x="360" y="322" text-anchor="middle" fill="currentColor" font-size="12">Genomic position (chromosomes 1–12 shown, abridged; alternating solid and light shading)</text>
<text x="360" y="340" text-anchor="middle" fill="currentColor" font-size="11">Each point is one variant. Peaks arise because correlated variants (LD) share low p-values.</text>
</svg>

#### Other Standard Plots

| Plot | Content | Use |
| --- | --- | --- |
| Quantile-quantile (QQ) plot | Observed versus expected $-\log_{10}(p)$ under the null | Detect inflation (early deviation) versus true signal (late departure at the tail) |
| Regional (locus) plot | $-\log_{10}(p)$ around a locus, colored by LD with the lead variant, with gene tracks (for example LocusZoom) | Inspect signal shape and candidate genes |
| Forest plot | Per-cohort effect estimates with confidence intervals | Assess heterogeneity across cohorts |
| Allele frequency versus effect size scatter | Effect size against MAF for associated variants | Summarize architecture (inverse relationship between frequency and effect) |

**Example**

A minimal Manhattan plot with pandas and matplotlib. Column names and plotting options are illustrative, and library versions may change defaults.

```python
import numpy as np
import pandas as pd
import matplotlib.pyplot as plt

df = pd.read_csv("gwas.tsv", sep="\t")      # columns: CHR, BP, P
df = df.sort_values(["CHR", "BP"])
df["mlogp"] = -np.log10(df["P"])

offset, ticks, labels = 0, [], []
fig, ax = plt.subplots(figsize=(12, 4))
for i, (chrom, g) in enumerate(df.groupby("CHR", sort=True)):
    x = g["BP"] + offset
    ax.scatter(x, g["mlogp"], s=3, color="0.2" if i % 2 == 0 else "0.6")
    ticks.append((x.min() + x.max()) / 2)
    labels.append(str(chrom))
    offset += g["BP"].max()

ax.axhline(-np.log10(5e-8), ls="--", color="red")
ax.set_xticks(ticks)
ax.set_xticklabels(labels, fontsize=7)
ax.set_xlabel("Chromosome")
ax.set_ylabel(r"$-\log_{10}(P)$")
fig.savefig("manhattan.png", dpi=200, bbox_inches="tight")
```

#### Reporting Standards

Summary statistics should include at least: chromosome, position, genome build, effect allele, other allele, effect-allele frequency, effect size (beta or log OR), standard error, p-value, and sample size (per variant when it varies). The GWAS Catalog's standard summary-statistics format and the STREGA reporting guideline (an extension of STROBE for genetic association studies) describe expected reporting. Sharing full summary statistics enables meta-analysis, LD score regression, fine-mapping, and Mendelian randomization by others.

---

### Meta-Analysis and Replication

Meta-analysis combines per-cohort summary statistics to boost power without sharing individual-level data. For $K$ cohorts with effect estimates $\hat\beta_k$ and standard errors $SE_k$, **fixed-effect inverse-variance weighting** uses weights $w_k = 1/SE_k^2$:

$$\hat\beta_{meta} = \frac{\sum_k w_k \hat\beta_k}{\sum_k w_k}, \qquad SE_{meta} = \frac{1}{\sqrt{\sum_k w_k}}$$

**Heterogeneity** is assessed with Cochran's $Q$ and the $I^2$ statistic:

$$Q = \sum_k w_k(\hat\beta_k-\hat\beta_{meta})^2, \qquad I^2 = \max\!\left(0,\ \frac{Q-(K-1)}{Q}\right)$$

When cohorts measure the trait on different scales, or when only p-values and directions are available, the sample-size-weighted **Stouffer** method combines signed z-scores: $Z = \sum_k \sqrt{N_k}\,z_k \big/ \sqrt{\sum_k N_k}$. Random-effects and trans-ancestry methods (for example MR-MEGA, which models allele-frequency-related heterogeneity across ancestries) address cases where true effects differ across cohorts.

**Example**

```python
import math

cohorts = [("A", 0.10, 0.04), ("B", 0.08, 0.03), ("C", 0.15, 0.06)]  # (name, beta, SE)
w = [1 / s ** 2 for _, _, s in cohorts]
beta = sum(wi * b for wi, (_, b, _) in zip(w, cohorts)) / sum(w)
se = 1 / math.sqrt(sum(w))
z = beta / se
p = math.erfc(abs(z) / math.sqrt(2))

q = sum(wi * (b - beta) ** 2 for wi, (_, b, _) in zip(w, cohorts))
df = len(cohorts) - 1
i2 = max(0.0, (q - df) / q) * 100
p_het = math.exp(-q / 2)          # valid for chi-square with 2 degrees of freedom

print(f"Meta-analysis beta = {beta:.4f}, SE = {se:.4f}, Z = {z:.2f}, p = {p:.1e}")
print(f"Cochran Q = {q:.2f} (df = {df}), p_het = {p_het:.2f}, I2 = {i2:.0f}%")
```

**Output**

```text
Meta-analysis beta = 0.0959, SE = 0.0223, Z = 4.30, p = 1.7e-05
Cochran Q = 1.10 (df = 2), p_het = 0.58, I2 = 0%
```

The combined estimate is more precise than any single cohort, yet at $p \approx 1.7\times10^{-5}$ it remains below genome-wide significance. This illustrates why consortia keep enlarging sample sizes.

**Replication** in an independent sample, with the same direction of effect and a significance level adjusted for the number of loci tested, remains important. Consistency across ancestries gives additional support.

---

### Post-GWAS Analysis

```mermaid
flowchart TD
    A["GWAS summary statistics"] --> B["Locus definition and clumping"]
    B --> C["Conditional analysis for independent signals"]
    C --> D["Statistical fine-mapping: PIPs and credible sets"]
    D --> E["Functional annotation: coding, regulatory, chromatin"]
    E --> F["eQTL and pQTL colocalization"]
    F --> G["Gene prioritization: variant-to-gene evidence"]
    G --> H["Experimental validation: CRISPR, reporter assays, cell and animal models"]
    A --> I["SNP heritability and genetic correlation: LDSC"]
    A --> J["Gene-level and pathway enrichment: MAGMA"]
    A --> K["Polygenic risk scores"]
    A --> L["Mendelian randomization"]
    G --> M["Biological mechanism and drug-target hypotheses"]
    H --> M
```

#### Defining Independent Loci

**Clumping** groups variants around lead variants. For example, PLINK's clump function takes the most significant variant, removes variants above an LD threshold with it within a window, and repeats. **Conditional and joint analysis** (for example GCTA-COJO) tests whether additional signals remain after conditioning on the lead variant, using summary statistics and an LD reference matched to the study ancestry. Loci are usually reported with a distance window (for example 500 kb on each side of the lead variant).

#### Fine-Mapping

Fine-mapping uses LD and effect-size information to compute the posterior probability that each variant is causal.

Under a **single-causal-variant** assumption, Wakefield's approximate Bayes factor for variant $j$ is:

$$\text{ABF}_j = \sqrt{\frac{V_j}{V_j+W}}\;\exp\!\left(\frac{z_j^2}{2}\cdot\frac{W}{V_j+W}\right)$$

where $V_j = SE_j^2$, $W$ is the prior variance of the true effect, and $z_j = \hat\beta_j/SE_j$. The **posterior inclusion probability (PIP)** is $\text{PIP}_j = \text{ABF}_j / \sum_k \text{ABF}_k$. A **95% credible set** contains the top variants ranked by PIP until the cumulative probability reaches 0.95.

Methods that allow several causal variants include SuSiE, FINEMAP, and PolyFun (which adds functional priors). They need an accurate in-sample or ancestry-matched LD reference, and errors in LD can distort results. Cross-ancestry fine-mapping tends to narrow credible sets because LD patterns differ across populations.

**Example**

```python
import math

variants = {"var1": (0.14, 0.02), "var2": (0.13, 0.02),
            "var3": (0.10, 0.02), "var4": (0.06, 0.02)}   # (beta, SE)
W = 0.04    # prior variance of the true effect (prior SD = 0.2)

def log_abf(beta, se, w=W):
    v = se ** 2
    r = w / (v + w)
    z2 = (beta / se) ** 2
    return 0.5 * math.log(1 - r) + 0.5 * z2 * r

labf = {k: log_abf(b, s) for k, (b, s) in variants.items()}
m = max(labf.values())
denom = sum(math.exp(v - m) for v in labf.values())
pip = {k: math.exp(v - m) / denom for k, v in labf.items()}

cum, cred = 0.0, []
for k, p in sorted(pip.items(), key=lambda kv: kv[1], reverse=True):
    cred.append(k)
    cum += p
    if cum >= 0.95:
        break

for k, p in pip.items():
    print(f"{k}  PIP = {p:.3f}")
print("95% credible set:", ", ".join(cred))
```

**Output**

```text
var1  PIP = 0.966
var2  PIP = 0.034
var3  PIP = 0.000
var4  PIP = 0.000
95% credible set: var1
```

This toy example ignores LD between variants. The single-causal-variant model can be misleading in loci with multiple independent signals.

#### Functional Annotation and Variant-to-Gene Mapping

| Evidence | Resources and methods | Question addressed |
| --- | --- | --- |
| Coding consequence | Variant effect predictors (for example VEP, SnpEff) | Does the variant alter protein sequence? |
| Regulatory annotation | ENCODE, Roadmap Epigenomics, ATAC-seq, histone marks, transcription factor motifs | Does the variant sit in an active enhancer or promoter in a relevant cell type? |
| Chromatin conformation | Hi-C, promoter-capture Hi-C | Which gene does the regulatory element contact? |
| eQTL / sQTL / pQTL | GTEx, eQTLGen, other QTL resources | Does the variant change expression, splicing, or protein levels? |
| Rare-variant support | Exome or genome burden tests | Do rare loss-of-function variants in the same gene affect the trait? |
| Integrated scores | Open Targets variant-to-gene score, polygenic priority scores | Combined evidence for a causal gene |

**Colocalization** (for example *coloc*) tests whether a GWAS signal and an eQTL signal share the same causal variant. Its Bayesian framework assigns posterior probabilities to five hypotheses, and $PP_{H4}$ is the probability that both traits share one causal variant. **Transcriptome-wide association studies (TWAS)** (PrediXcan, FUSION) impute gene expression from genotype and test its association with the trait. **Summary-data-based Mendelian randomization (SMR/HEIDI)** tests whether expression mediates a GWAS signal, with a heterogeneity test to distinguish causality from linkage. These approaches suggest candidate genes but remain subject to LD confounding and tissue mismatch.

**Gene-level and pathway analysis:** MAGMA and related tools aggregate variant-level statistics into gene-level scores and test enrichment of gene sets and cell types (for example brain cell types for psychiatric traits). They help show which biological pathways and tissues are involved.

#### Heritability and Genetic Correlation

**SNP heritability** ($h^2_{SNP}$) is the proportion of phenotypic variance explained by all common SNPs, estimated from individual-level data (GREML/GCTA) or summary statistics (LDSC). For a binary trait, the observed-scale estimate is converted to the **liability scale** using the population prevalence $K$, the proportion of cases in the sample $P$, and the standard normal density $z$ at the liability threshold:

$$h^2_{liability} = h^2_{observed}\,\frac{K(1-K)}{z^2}\cdot\frac{K(1-K)}{P(1-P)}$$

**Genetic correlation** ($r_g$) between two traits measures the shared genetic influence and can be estimated from two sets of summary statistics with cross-trait LDSC. **Stratified LDSC** partitions heritability across functional annotations and cell-type-specific regulatory regions, which indicates the tissues and mechanisms involved. The "missing heritability" gap between pedigree-based heritability and the variance explained by genome-wide significant SNPs is partly filled by many variants with small effects, and sequencing-based approaches recover additional variance for some traits. [Inference] Comparable gains may be possible for other traits as sample size and sequencing coverage grow, but this has not been shown for all traits.

#### Polygenic Risk Scores

A **polygenic risk score (PRS)** sums effect-allele dosages weighted by GWAS effect sizes:

$$\text{PRS}_i = \sum_{j=1}^{M}\hat\beta_j\,g_{ij}$$

Methods include clumping and thresholding, Bayesian shrinkage (LDpred2, PRS-CS), and multi-ancestry methods (for example PRS-CSx). A PRS must be built in a training set and validated in an independent sample. Accuracy falls when the target ancestry differs from the training GWAS, because allele frequencies, LD, and effect sizes differ.

#### Mendelian Randomization

**Mendelian randomization (MR)** uses GWAS-identified variants as instrumental variables to estimate the causal effect of an exposure (for example LDL cholesterol) on an outcome (for example coronary disease). It relies on three assumptions: the variant is associated with the exposure (relevance), is independent of confounders (independence), and affects the outcome only through the exposure (exclusion restriction). For one variant, the Wald ratio is $\hat\beta_Y/\hat\beta_X$. With multiple variants, the inverse-variance weighted (IVW) estimate combines them:

$$\hat\beta_{IVW} = \frac{\sum_j \hat\beta_{Xj}\hat\beta_{Yj}\sigma_{Yj}^{-2}}{\sum_j \hat\beta_{Xj}^2\sigma_{Yj}^{-2}}$$

Sensitivity analyses (MR-Egger, weighted median, MR-PRESSO) probe horizontal pleiotropy.

---

### Extensions Beyond Standard GWAS

| Extension | Description |
| --- | --- |
| Rare-variant and gene-burden tests | Collapse rare variants within a gene (burden tests, SKAT, SKAT-O) using exome or genome sequencing. Biobank exome sequencing of several hundred thousand participants has enabled gene-level discovery for many traits |
| Whole-genome association | Includes non-coding and structural variants and improves fine-mapping, but requires large samples and stricter thresholds |
| Multi-ancestry GWAS | Combines ancestries to improve power, fine-mapping resolution, and transferability. Methods address allele-frequency and LD differences |
| Multi-trait analysis | MTAG and similar methods borrow strength across genetically correlated traits. Multivariate methods identify shared and trait-specific loci |
| PheWAS | Tests one variant (or PRS) against many phenotypes in an EHR-linked biobank, revealing pleiotropy and potential drug side effects |
| Gene–environment (G×E) GWAS | Tests interaction between variants and exposures, using a joint 2-degree-of-freedom test or variance-based tests. It needs very large samples and careful modelling of scale |
| Molecular-trait GWAS | Treats expression (eQTL), splicing, methylation (mQTL), or protein levels (pQTL) as the phenotype, linking variants to molecular mechanisms |
| Structural variant association | Tests copy-number and complex structural variants, for example structural alleles of *C4* in the MHC region in schizophrenia |
| Time-to-event and longitudinal GWAS | Uses survival models or repeated measures for age-at-onset and progression traits |
| Admixture mapping | Tests local-ancestry segments for association in admixed populations |

---

### Landmark Findings

| Year (approx.) | Trait | Finding | Significance |
| --- | --- | --- | --- |
| 2005 | Age-related macular degeneration | *CFH* Y402H common variant with a large effect | First widely recognized GWAS discovery; implicated complement pathway |
| 2007 | Coronary artery disease | 9p21 locus (non-coding, near *CDKN2B-AS1*), odds ratio about 1.25 per allele | Revealed a risk locus with no known protein-coding mechanism |
| 2007 | Obesity | *FTO* locus; homozygotes weighed about 3 kg more in the original report | Later work linked the locus to *IRX3/IRX5* regulation in adipocyte precursors, not *FTO* itself |
| 2007 onward | Type 2 diabetes | *TCF7L2* and many beta-cell function loci | Showed the importance of insulin secretion |
| 2006–2010 | Inflammatory bowel disease | *IL23R*, *ATG16L1* and many immune loci | Identified IL-23 signaling and autophagy, which are therapeutic targets |
| 2008 | Fetal hemoglobin | *BCL11A* locus | Led to therapeutic genome-editing strategies targeting the erythroid enhancer of *BCL11A* in sickle cell disease and β-thalassemia |
| 2010 | LDL cholesterol | 1p13 locus (*SORT1*) | Functional follow-up showed that a non-coding variant creates a transcription-factor binding site and alters hepatic expression |
| 2014 | Schizophrenia | 108 loci in the first large consortium analysis, rising to 287 in a later analysis | Established extreme polygenicity and implicated synaptic and immune genes |
| 2016 | Schizophrenia (MHC) | Structural variation of complement component 4 (*C4A/C4B*) | Connected GWAS signals to synaptic pruning biology |
| 2020 | Severe COVID-19 | 3p21.31 locus and the *ABO* region | Rapid GWAS identified host genetic risk factors |
| 2022 | Height | About 5.4 million individuals; over 12,000 independent common variants | Signals appear to approach saturation of common-variant variance in European-ancestry samples |
| 2022 | Alzheimer disease | About 75 risk loci, strongest at *APOE* | Implicated microglia, endocytosis, and lipid metabolism |

Drug targets with human genetic support are reported in several analyses to have roughly two to two-and-a-half times higher odds of clinical success than targets without it. The estimates depend on how support is defined and on the dataset.

---

### Practical Pipeline Example

The commands below sketch a typical workflow with PLINK 2 and REGENIE. File names are placeholders, flag names and defaults differ across versions, and each step needs parameters appropriate to the study. Consult the installed version's documentation.

```bash
# 1. Variant and sample QC on genotyped data
plink2 --bfile raw --maf 0.01 --geno 0.02 --mind 0.02 --hwe 1e-6 \
       --make-bed --out qc

# 2. LD pruning and ancestry principal components
plink2 --bfile qc --indep-pairwise 200 50 0.1 --out pruned
plink2 --bfile qc --extract pruned.prune.in --pca 10 --out pcs

# 3a. Simple association (unrelated samples, logistic regression with Firth fallback)
plink2 --bfile qc --pheno pheno.txt --pheno-name case_status \
       --covar pcs.eigenvec --covar-name PC1-PC10 \
       --glm firth-fallback hide-covar --out gwas_plink

# 3b. Biobank-scale alternative: REGENIE two-step whole-genome regression
regenie --step 1 --bed qc_pruned --phenoFile pheno.txt --covarFile covar.txt \
        --bt --bsize 1000 --out step1
regenie --step 2 --bgen imputed.bgen --sample imputed.sample \
        --phenoFile pheno.txt --covarFile covar.txt --bt --firth --approx \
        --pred step1_pred.list --bsize 400 --minINFO 0.3 --out step2

# 4. Clumping of significant signals into independent loci (PLINK 1.9)
plink --bfile ref_panel --clump gwas_summary.txt \
      --clump-p1 5e-8 --clump-r2 0.1 --clump-kb 1000 --out loci

# 5. SNP heritability with LD score regression
munge_sumstats.py --sumstats gwas_summary.txt --snp SNP --a1 A1 --a2 A2 \
                  --p P --N-col N --merge-alleles w_hm3.snplist --out trait
ldsc.py --h2 trait.sumstats.gz --ref-ld-chr eur_w_ld_chr/ \
        --w-ld-chr eur_w_ld_chr/ --out trait_h2
```

A METAL script for fixed-effect meta-analysis of two cohorts (command names can differ by version):

```text
SCHEME STDERR
AVERAGEFREQ ON
MINMAXFREQ ON
MARKERLABEL SNP
ALLELELABELS A1 A2
EFFECTLABEL BETA
STDERRLABEL SE
PVALUELABEL P
FREQLABEL FREQ
PROCESS cohort1.txt
PROCESS cohort2.txt
ANALYZE HETEROGENEITY
```

---

### Limitations, Equity, and Ethics

**Methodological limitations**

- **Association, not causation:** LD makes the lead variant a proxy. Pinpointing causal variants and genes requires fine-mapping and functional evidence.
- **Small effects and modest individual prediction:** Single loci have little predictive value. Polygenic scores aggregate them but give probabilistic estimates.
- **Phenotype quality:** Heterogeneity, misclassification, and ascertainment bias (for example healthy-volunteer bias in biobanks) can bias results and reduce power.
- **Non-additive effects:** Standard additive models can miss dominance and epistasis. Most studies find that additive effects explain most of the genetic variance for common traits.
- **Interpretation of heritability:** $h^2_{SNP}$ is a population- and environment-specific variance ratio, not a measure of how "genetic" a disease is in an individual.

**Equity and representation**

Published GWAS have been dominated by participants of European ancestry, with the exact share depending on the audit year and counting method. The consequences are lower accuracy of polygenic scores in other ancestry groups, uneven discovery power, and larger numbers of variants of uncertain significance in underrepresented populations. Building large, diverse cohorts, using ancestry-aware methods, and reporting ancestry composition transparently are recognized priorities.

**Ethical and social considerations**

- **Misinterpretation and determinism:** Genetic associations describe probabilities. They do not establish inevitability.
- **Between-group comparisons:** Within-population GWAS results cannot be used to explain differences between populations, because LD, allele frequencies, and environments differ across groups.
- **Privacy and consent:** Summary statistics can in principle reveal participation in small cohorts, so data sharing needs governance. Participants should understand how data will be used.
- **Discrimination:** Legal protections differ by country. For example, the US Genetic Information Nondiscrimination Act covers health insurance and employment but not life, disability, or long-term care insurance.
- **Return of results:** Policies on returning individual findings from research GWAS differ and depend on clinical validity and actionability.

---

### Common Pitfalls and Misconceptions

- **"The lead variant is the causal variant."** It is usually a correlated tag. Fine-mapping and functional work are needed to identify the causal variant.
- **"The nearest gene is the target gene."** Regulatory variants often act on genes hundreds of kilobases away. Use chromatin interaction, eQTL, and other evidence.
- **"A significant locus has a large effect."** Most loci have odds ratios between about 1.05 and 1.3.
- **"A high $\lambda_{GC}$ proves confounding."** Polygenicity also inflates statistics. LD score regression helps separate the two.
- **"Principal components remove all stratification."** Fine-scale structure and environmental gradients can persist, particularly in large studies. Family-based and within-sibship designs offer robustness.
- **"HWE failure in the whole sample means a bad variant."** Test HWE in controls, since a true association can cause departures in cases.
- **"Imputed variants are as reliable as genotyped ones."** Imputation accuracy depends on the panel, allele frequency, and ancestry. Filter by INFO or $R^2$.
- **"Strand and allele coding are trivial."** Mismatched effect alleles across cohorts silently produce wrong meta-analysis results.
- **"Mixing genome builds is harmless."** Coordinates shift between builds. Always record and harmonize the build.
- **"Case-control imbalance does not matter."** It can cause miscalibrated p-values for rare variants unless SPA or Firth-type corrections are used.
- **"GWAS results transfer to all ancestries."** Allele frequencies, LD, and sometimes effect sizes differ, so scores and loci need evaluation in each target population.
- **"A non-significant variant has no effect."** It may be underpowered. Absence of evidence is not evidence of absence.

---

### Key Databases and Software

| Resource | Purpose |
| --- | --- |
| GWAS Catalog | Curated catalogue of published associations and summary statistics |
| UK Biobank, FinnGen, Million Veteran Program, BioBank Japan, All of Us | Large biobanks with genotype and phenotype data |
| Disease and trait consortia (for example PGC, GIANT, DIAGRAM, CARDIoGRAMplusC4D) | Pooled meta-analysis data |
| 1000 Genomes Project, HRC, TOPMed | Reference panels for imputation and LD |
| gnomAD | Population allele frequencies and gene constraint |
| GTEx, eQTLGen | Expression QTL resources |
| PGS Catalog | Published polygenic scores |
| Open Targets Genetics | Variant-to-gene and target prioritization |
| LocusZoom | Regional association plots |
| PLINK, REGENIE, SAIGE, BOLT-LMM, fastGWA | Association software |
| METAL, GWAMA, MR-MEGA | Meta-analysis software |
| LDSC, GCTA | Heritability and genetic correlation |
| SuSiE, FINEMAP, PolyFun, coloc | Fine-mapping and colocalization |
| MAGMA | Gene-level and gene-set analysis |
| TwoSampleMR, MendelianRandomization | Mendelian randomization software |

---

**Conclusion**

Genome-wide association studies test millions of variants for association with a phenotype by exploiting linkage disequilibrium. They have revealed that common traits and diseases are highly polygenic, with thousands of loci of small effect, most of them regulatory. Credible results depend on large samples, careful quality control, control of stratification and relatedness, stringent significance thresholds, and replication. Association signals become biological insight through fine-mapping, annotation, expression colocalization, and functional experiments. They also support polygenic risk scores, heritability and genetic correlation estimates, Mendelian randomization, and genetically informed drug-target selection. The main challenges are the limited ancestry diversity of existing studies, the difficulty of identifying causal variants and genes, and the probabilistic, modest predictive value of single loci.

**Related Topics**

- Linkage disequilibrium, haplotype structure, and reference panels
- Population structure, ancestry inference, and principal component analysis
- Mixed models, whole-genome regression, and saddlepoint approximation methods
- Statistical fine-mapping and Bayesian credible sets
- Expression QTL analysis, colocalization, and transcriptome-wide association studies
- Polygenic risk score construction, calibration, and cross-ancestry portability
- Mendelian randomization and causal inference
- Rare-variant association and exome and genome sequencing studies
- Heritability estimation, genetic correlation, and the missing heritability debate
- Biobanks, phenotype curation, and phenome-wide association studies
- Functional genomics: CRISPR screens, massively parallel reporter assays, and variant-to-function studies
- Ethical, legal, and social implications of large-scale genomic research
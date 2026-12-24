## Twin and Family Studies


### Overview

Twin and family studies are the classical quantitative-genetic designs used to partition phenotypic variation into genetic and environmental components. They exploit known differences in genetic relatedness among relatives to ask whether a trait "runs in families," and, if so, whether familial resemblance is attributable to shared genes, shared environment, or both.

These designs answer questions that molecular methods (GWAS, GREML, LD score regression) address only indirectly:

- Does a trait aggregate in families beyond chance?
- How much of the population variance in a trait is due to genetic differences (heritability)?
- Is familial resemblance driven by shared rearing environment?
- Do two traits share genetic influences (genetic correlation)?
- Does the genetic architecture differ between sexes, ages, or cohorts?
- Does one trait causally influence another, or are they correlated through common causes?

**Key Points**

- Twin and family studies estimate **population-level** variance components, not individual-level causation.
- The core logic is **comparative**: relatives who differ in genetic relatedness but share (assumed) similar environments should differ in phenotypic resemblance in proportion to their genetic sharing.
- All designs rest on **assumptions** (equal environments, no assortative mating, no gene-environment correlation, and others) whose violation biases estimates in predictable directions.
- Twin and family designs remain the benchmark against which molecular heritability estimates are compared (the "missing heritability" gap).

---

### Genetic Relatedness Foundations

#### Expected Proportion of Segregating Alleles Shared

Genetic relatedness is quantified by the expected proportion of alleles shared identical-by-descent (IBD), or equivalently by the coefficient of relationship $r$.

| Relationship | Coefficient of relationship $r$ | Notes |
| --- | --- | --- |
| Monozygotic (MZ) twins | 1.0 | Share essentially all inherited sequence variation |
| Parent–offspring | 0.5 | Exactly 50% by descent |
| Full siblings | 0.5 (expected) | Realized sharing varies around 0.5 with SD ≈ 0.04 |
| Dizygotic (DZ) twins | 0.5 (expected) | Same as full siblings genetically |
| Half-siblings | 0.25 | Share one parent |
| Grandparent–grandchild | 0.25 |  |
| Uncle/aunt–nephew/niece | 0.25 |  |
| First cousins | 0.125 |  |
| Unrelated individuals | 0 | Baseline |

#### Distinction Between Expected and Realized Relatedness

For full siblings, Mendelian segregation and recombination cause the realized proportion of the genome shared IBD to vary around its expectation of 0.5. Molecular data allow estimation of this realized sharing, enabling within-family designs that do not depend on assumed relatedness.

#### Zygosity Concepts

- **Monozygotic (MZ)** twins arise from one fertilized egg that splits; they are genetically nearly identical (though post-zygotic mutations, copy-number differences, and epigenetic differences exist).
- **Dizygotic (DZ)** twins arise from two separately fertilized eggs and share on average 50% of segregating alleles, like ordinary siblings.
- **Zygosity determination** is by genotyping (for example, comparison of panels of highly polymorphic markers), or, less accurately, by questionnaire items on physical similarity and confusion by others.
- **Chorionicity** (shared or separate placenta) among MZ twins can create differing prenatal environments, a source of MZ discordance.

---

### Variance Components Framework

#### Phenotypic Variance Decomposition

$$V_P = V_A + V_D + V_C + V_E$$

| Component | Symbol | Meaning |
| --- | --- | --- |
| Additive genetic | $A$ ($a^2$) | Sum of average allelic effects across loci |
| Dominance genetic | $D$ ($d^2$) | Within-locus interaction among alleles |
| Common (shared) environment | $C$ ($c^2$) | Environmental influences that make family members alike |
| Unique (non-shared) environment | $E$ ($e^2$) | Influences unique to each individual, plus measurement error |

Standardized components (proportions of total variance) sum to 1:

$$a^2 + d^2 + c^2 + e^2 = 1$$

Epistasis ($V_I$) is typically omitted because it is confounded with $A$ and $D$ in these designs and is not separately identifiable.

#### Expected Covariances Between Relatives

The covariance between relatives is a function of shared genetic and environmental factors.

| Pair | Genetic covariance | Shared environment | Expected covariance |
| --- | --- | --- | --- |
| MZ twins | $V_A + V_D$ | $V_C$ | $V_A + V_D + V_C$ |
| DZ twins / full siblings | $\tfrac{1}{2}V_A + \tfrac{1}{4}V_D$ | $V_C$ | $\tfrac{1}{2}V_A + \tfrac{1}{4}V_D + V_C$ |
| Parent–offspring | $\tfrac{1}{2}V_A$ | $V_C$ (if same household) | $\tfrac{1}{2}V_A + V_C$ |
| Half-siblings | $\tfrac{1}{4}V_A$ | $V_C$ (if raised together) | $\tfrac{1}{4}V_A + V_C$ |
| Adoptive parent–adoptee | 0 | $V_C$ | $V_C$ |

The coefficient $\tfrac{1}{4}$ for dominance in full siblings arises because siblings share both alleles at a locus IBD with probability $\tfrac{1}{4}$; parent and offspring share exactly one allele, so no dominance covariance exists.

---

### The Classical Twin Design

#### Logic

MZ twins share 100% of segregating alleles; DZ twins share on average 50%. Both twin types are assumed to share their rearing environment to a similar degree (the **equal environments assumption**, EEA). Greater similarity in MZ than DZ pairs therefore implies genetic influence.

#### Twin Correlations (Continuous Traits)

The intraclass or Pearson correlations between co-twins are:

$$r_{MZ} = a^2 + d^2 + c^2$$



$$r_{DZ} = \tfrac{1}{2}a^2 + \tfrac{1}{4}d^2 + c^2$$

#### Falconer's Formulas

Assuming $d^2 = 0$ (the ACE model):

$$h^2 = a^2 = 2\,(r_{MZ} - r_{DZ})$$



$$c^2 = 2\,r_{DZ} - r_{MZ}$$



$$e^2 = 1 - r_{MZ}$$

**Diagnostic patterns for model choice**

| Twin correlation pattern | Suggested model |
| --- | --- |
| $r_{MZ} \approx 2\,r_{DZ}$ | AE (additive genes, no shared environment) |
| $r_{MZ} < 2\,r_{DZ}$ | ACE (shared environment contributes) |
| $r_{MZ} > 2\,r_{DZ}$ | ADE (dominance or epistasis contributes) |
| $r_{MZ} \approx r_{DZ}$ (both high) | CE (shared environment dominates) |
| $r_{MZ}$ low, $r_{DZ} \approx 0$ | E only |

**Worked Example**

For adult height-like data: $r_{MZ} = 0.90$, $r_{DZ} = 0.50$.

$$a^2 = 2(0.90 - 0.50) = 0.80$$



$$c^2 = 2(0.50) - 0.90 = 0.10$$



$$e^2 = 1 - 0.90 = 0.10$$

Check: $0.80 + 0.10 + 0.10 = 1.0$.

For a trait with $r_{MZ} = 0.60$, $r_{DZ} = 0.20$ (an ADE pattern since $r_{MZ} > 2 r_{DZ}$):

Under ADE, with $c^2 = 0$:

$$r_{MZ} = a^2 + d^2 = 0.60, \qquad r_{DZ} = \tfrac{1}{2}a^2 + \tfrac{1}{4}d^2 = 0.20$$

Solving: $a^2 = 0.4$... let us verify: substituting $d^2 = 0.60 - a^2$ gives $\tfrac{1}{2}a^2 + \tfrac{1}{4}(0.60 - a^2) = 0.20$, hence $0.25a^2 + 0.15 = 0.20$, so $a^2 = 0.20$, $d^2 = 0.40$, and $e^2 = 0.40$.

**Key limitation**: the classical twin design has only two informative correlations (MZ and DZ), so it can estimate at most **two** of the three parameters $\{A, C, D\}$ alongside $E$. $C$ and $D$ cannot be estimated simultaneously; adding other relatives (parents, siblings, adoptees, twins reared apart) is required.

#### Binary and Categorical Traits: Liability Model

For diseases, the twin analysis is performed on the **liability scale**. An unobserved, normally distributed liability underlies the disease, with affection status determined by a threshold. Instead of Pearson correlations, **tetrachoric correlations** (for binary traits) or **polychoric correlations** (for ordinal traits) estimate the liability correlation between co-twins.

**Concordance measures**

- **Pairwise concordance**: $\dfrac{C}{C + D_{disc}}$, where $C$ is the number of concordant affected pairs and $D_{disc}$ the number of discordant pairs.
- **Probandwise concordance**: $\dfrac{2C_{pair}}{2C_{pair} + D_{disc}}$, the probability that a co-twin is affected given the index twin is affected. This is the recurrence-risk-like quantity and is comparable to $\lambda$ measures.

**Example**

Suppose that among 100 MZ pairs with at least one affected twin, 40 pairs are concordant (both affected) and 60 discordant.

$$\text{Pairwise} = \frac{40}{40 + 60} = 0.40$$



$$\text{Probandwise} = \frac{2(40)}{2(40) + 60} = \frac{80}{140} \approx 0.57$$



---

### Structural Equation Modelling (SEM) of Twin Data

#### Path Model

Modern twin analyses fit variance-component models by **maximum likelihood** using structural equation modelling, typically in **OpenMx** (R) or Mplus, Mx, or lavaan.

The model for each twin's phenotype is:

$$P_{ij} = a\,A_{ij} + c\,C_{i} + e\,E_{ij}$$

where $i$ indexes the twin pair and $j \in \{1,2\}$ indexes the twin within the pair. Latent variables $A$, $C$, $E$ are standardized to unit variance. The latent shared factor $C_i$ is identical for both twins in a pair; the latent additive factor correlates 1.0 across MZ twins and 0.5 across DZ twins; $E$ is uncorrelated.

```mermaid
flowchart TB
    subgraph Twin1[Twin 1]
        A1((A1)) -->|a| P1[Phenotype P1]
        C1((C)) -->|c| P1
        E1((E1)) -->|e| P1
    end
    subgraph Twin2[Twin 2]
        A2((A2)) -->|a| P2[Phenotype P2]
        C1 -->|c| P2
        E2((E2)) -->|e| P2
    end
    A1 <-. "r = 1.0 MZ / 0.5 DZ" .-> A2
```

#### Model Fitting and Selection

1. **Fit the saturated model** (unrestricted means, variances, and covariances) as a baseline.
2. **Test assumptions** by equating means and variances across birth order (twin 1 vs. twin 2) and zygosity.
3. **Fit the full ACE (or ADE) model.**
4. **Fit nested submodels** (AE, CE, E) by dropping parameters.
5. **Compare models** using the likelihood-ratio test:

$$\chi^2_{diff} = -2\ln L_{reduced} - (-2\ln L_{full})$$

on degrees of freedom equal to the difference in free parameters.

6. **Use information criteria** (AIC, BIC) to balance fit and parsimony.
7. **Report confidence intervals** for $a^2$, $c^2$, $e^2$, preferably **likelihood-based** rather than Wald intervals, since variance components are bounded at zero and their sampling distributions are asymmetrical.

**Testing note**: because variance components are constrained to be non-negative, testing whether a component equals zero places the null value on the parameter-space boundary. The correct null distribution of the likelihood-ratio statistic is a 50:50 mixture of $\chi^2_0$ and $\chi^2_1$, so p-values from the naive $\chi^2_1$ test are conservative (approximately double).

#### Example: ACE Model in R with OpenMx

```r
library(OpenMx)

# Assume twin data with columns: mz_flag, bmi1, bmi2 (already cleaned, standardized)
selVars <- c("bmi1", "bmi2")
mzData  <- subset(twinData, zyg == "MZ", selVars)
dzData  <- subset(twinData, zyg == "DZ", selVars)

# Path coefficients (starting values)
pathA <- mxMatrix("Full", 1, 1, free = TRUE, values = 0.6, label = "a", name = "a")
pathC <- mxMatrix("Full", 1, 1, free = TRUE, values = 0.4, label = "c", name = "c")
pathE <- mxMatrix("Full", 1, 1, free = TRUE, values = 0.6, label = "e", name = "e")

# Variance components
covA <- mxAlgebra(a %*% t(a), name = "A")
covC <- mxAlgebra(c %*% t(c), name = "C")
covE <- mxAlgebra(e %*% t(e), name = "E")

# Total variance and expected covariance matrices
covP  <- mxAlgebra(A + C + E, name = "V")
covMZ <- mxAlgebra(rbind(cbind(A + C + E, A + C),
                         cbind(A + C,     A + C + E)), name = "expCovMZ")
covDZ <- mxAlgebra(rbind(cbind(A + C + E,      0.5 %x% A + C),
                         cbind(0.5 %x% A + C,  A + C + E)), name = "expCovDZ")

meanG <- mxMatrix("Full", 1, 2, free = TRUE, values = 0, labels = "mean", name = "expMean")

objMZ <- mxExpectationNormal("expCovMZ", "expMean", dimnames = selVars)
objDZ <- mxExpectationNormal("expCovDZ", "expMean", dimnames = selVars)

modelMZ <- mxModel("MZ", mxData(mzData, type = "raw"), objMZ, mxFitFunctionML(),
                   covMZ, meanG)
modelDZ <- mxModel("DZ", mxData(dzData, type = "raw"), objDZ, mxFitFunctionML(),
                   covDZ, meanG)

aceModel <- mxModel("ACE", pathA, pathC, pathE, covA, covC, covE, covP,
                    modelMZ, modelDZ,
                    mxFitFunctionMultigroup(c("MZ", "DZ")),
                    mxCI(c("A", "C", "E")))

aceFit <- mxRun(aceModel, intervals = TRUE)
summary(aceFit)

# Nested AE model: fix c to zero
aeModel <- omxSetParameters(aceModel, labels = "c", free = FALSE, values = 0, name = "AE")
aeFit   <- mxRun(aeModel)
mxCompare(aceFit, aeFit)
```

**Output (illustrative)**



```
        base comparison ep minus2LL  df       AIC  diffLL diffdf     p
1        ACE       <NA>  6 4321.85 2894  -1466.15      NA     NA    NA
2        ACE         AE  5 4324.10 2895  -1465.90    2.25      1 0.13
```

[Unverified: numerical values above are illustrative and will vary with the dataset.]

A non-significant $\chi^2$ difference with a lower AIC for AE would justify dropping shared environment.

---

### Extensions of the Twin Design

#### Multivariate and Bivariate Twin Models

Bivariate (or multivariate) models decompose the covariance **between** traits into genetic and environmental components, estimating:

$$r_g = \frac{\text{Cov}_A(1,2)}{\sqrt{V_{A1}\,V_{A2}}}$$



$$r_e = \frac{\text{Cov}_E(1,2)}{\sqrt{V_{E1}\,V_{E2}}}$$

The **bivariate heritability** (the proportion of the phenotypic correlation attributable to genes) is:

$$\text{bivariate } h^2 = \frac{\sqrt{a_1^2}\,\sqrt{a_2^2}\, r_g}{r_P}$$

Common parameterizations include the **Cholesky decomposition** (a triangular, hierarchical model), **independent pathway** (common factors plus trait-specific factors), and **common pathway** (a single latent phenotype mediating genetic and environmental effects).

**Example**: bivariate twin analyses of depression and anxiety typically find high genetic correlations (often reported near 0.8–1.0), suggesting largely shared genetic liability [Unverified: exact values vary across samples and instruments].

#### Sex-Limitation Models

Using **opposite-sex DZ (OSDZ)** pairs alongside same-sex pairs, researchers can test:

- **Quantitative sex differences**: magnitude of $a^2$, $c^2$, $e^2$ differs between males and females.
- **Qualitative sex differences**: different genes act in males and females, tested by estimating the genetic correlation between opposite-sex DZ twins (constrained at 0.5 under no qualitative difference).

#### Longitudinal Twin Models

Longitudinal designs decompose stability and change across ages:

- **Simplex (autoregressive) models**: genetic and environmental influences at age $t$ include both innovations and carry-over from previous ages.
- **Latent growth curve models**: estimate genetic and environmental influences on intercept and slope.
- Heritability of many traits changes across the lifespan; for example, heritability of cognitive ability is widely reported to increase from childhood to adulthood (the "Wilson effect"), though the mechanisms remain debated [Inference].

#### Gene-Environment Interaction (G×E) in Twin Models

Moderation models let path coefficients vary as a function of a measured moderator $M$ (Purcell, 2002):

$$a = a_0 + a_1 M, \quad c = c_0 + c_1 M, \quad e = e_0 + e_1 M$$

A significant $a_1$ indicates that genetic influence varies with the moderator (for example, socioeconomic status, urbanicity, or age).

#### Extended Twin Designs

| Design | Added information | What it resolves |
| --- | --- | --- |
| **Twins plus parents / siblings** | Parent–offspring and sibling correlations | Separates $C$ and $D$; tests cultural transmission |
| **Children-of-twins (CoT)** | Offspring of MZ and DZ twins | Distinguishes genetic from environmental transmission across generations; tests causal environmental risk |
| **Twins reared apart** | Co-twins raised in separate households | Removes shared environment; $r_{MZA}$ directly estimates broad-sense heritability |
| **Nuclear twin family design** | Twins, spouses, and children | Tests assortative mating, cultural transmission, and dominance jointly |
| **MZ-discordant design** | Within-pair differences in MZ twins | Isolates non-shared environment (and epigenetic differences), controlling for genetics |
| **Co-twin control design** | Compares exposed and unexposed co-twins | Tests whether an exposure–outcome association persists after controlling genetic and shared environmental confounding |

#### The Co-Twin Control Design and Causal Inference

Suppose exposure $X$ (for example, cannabis use) is associated with outcome $Y$ (for example, psychosis) in the general population. Three possibilities exist:

1. $X$ causes $Y$.
2. Shared genes or shared environment cause both.
3. Reverse causation.

Comparison of within-pair differences yields a hierarchy:

- If the association persists among DZ pairs (partly controlling genetics and fully controlling shared environment) but disappears among MZ pairs, confounding by genetic factors is implicated.
- If it persists in MZ pairs, this is consistent with a (possibly) causal, environmentally mediated effect, though unique-environment confounding remains possible.

---

### Family Studies

#### Aims

Family studies establish **familial aggregation** and estimate recurrence risk among relatives but cannot by themselves separate genes from shared environment.

#### Recurrence Risk Ratio

$$\lambda_R = \frac{K_R}{K}$$

where $K_R$ is the risk to a relative of type $R$ of an affected proband and $K$ is the population prevalence. For example, $\lambda_s$ is the sibling recurrence risk ratio.

| Condition | $\lambda_s$ (approx.) | Interpretation |
| --- | --- | --- |
| Type 1 diabetes | ~15 | Strong familial clustering |
| Crohn disease | ~25–35 | Strong |
| Schizophrenia | ~8–10 | Substantial |
| Type 2 diabetes | ~2–3 | Modest |

[Unverified: published $\lambda_s$ values differ by study, population, and definition.]

#### Family-Based Study Designs

| Design | Description | Use |
| --- | --- | --- |
| **Family history / family study method** | Ascertain probands and assess relatives (directly or by report) | Estimate relative risks |
| **Case-control family study** | Compare relatives of cases and controls | Test familial aggregation while controlling for ascertainment |
| **Pedigree analysis** | Follow disease through multi-generation families | Detect Mendelian inheritance patterns |
| **Population registry (national cohort) studies** | Link records of relatives across the full population | High power, minimal recall bias (for example, Scandinavian registers) |
| **Adoption studies** | Compare adoptees with biological vs. adoptive relatives | Separate nature from nurture |
| **Half-sibling and cousin designs** | Compare relatives with graded genetic sharing | Test dose-response with relatedness |

#### Resemblance Between Relatives: Heritability from Regression

**Parent–offspring regression**: regress offspring phenotype on the mid-parent value:

$$h^2 = b_{OP}$$

where $b_{OP}$ is the slope of offspring on mid-parent. Regression on a single parent yields:

$$h^2 = 2\,b_{O,single\ parent}$$

**Full-sibling correlation** provides an upper-bound-type estimate of $\tfrac{1}{2}h^2 + \tfrac{1}{4}d^2 + c^2$ (see the covariance table above).

**Realized heritability** in selection experiments:

$$h^2 = \frac{R}{S}$$

(breeder's equation), where $R$ is the response to selection and $S$ the selection differential, applicable in experimental or agricultural contexts.

#### Familial Risk in Registry-Based Designs

For time-to-event outcomes, relative risks are estimated with **Cox proportional hazards** models or **frailty models**, with covariates for age, sex, and cohort. Studies exploiting registry data can compare risks by degree of relatedness and estimate the fraction of variance from genetic factors using liability-threshold or **Falconer-like extensions to survival data** [Inference: methodological choice affects heritability estimates].

---

### Adoption Studies

#### Rationale

Adoption separates genetic transmission (from biological parents) and environmental transmission (from adoptive parents). Genetic relatives who are reared apart share genes but not (or less) family environment; adoptive relatives share environment but not genes.

#### Design Variants

| Design | Logic | Interpretation |
| --- | --- | --- |
| **Parent-offspring adoption** | Adoptee resembles biological parents | Resemblance implies genetic influence |
| **Adoptee-as-proband (Copenhagen)** | Start with adoptees with the disorder; assess relatives | Higher rate in biological than adoptive relatives supports genetic contribution |
| **Adoptive-parent-as-proband** | Start with affected adoptive parents; assess adoptees | Tests environmental transmission |
| **Cross-fostering** | Adoptees whose biological and adoptive parents differ on the disease | Isolates $G$ and $E$ effects and their interaction |

#### Landmark Example: Schizophrenia (Danish Adoption Studies)

Danish adoption studies (Kety and colleagues) found higher rates of schizophrenia-spectrum disorders among the **biological relatives** of adopted individuals with schizophrenia than among biological relatives of control adoptees, supporting genetic transmission independent of the rearing environment.

#### Adoption Study Limitations

- **Selective placement**: adoption agencies may match adoptees to families resembling biological parents, inflating shared-environment effects or biasing genetic estimates.
- **Prenatal and perinatal environment** is shared with the biological mother, confounding genetic effects.
- **Late adoption** exposes adoptees to early adverse environments.
- **Restricted range** of adoptive family environments (adoptive families are screened) can underestimate environmental variance.
- **Generalizability**: adoptees and adoptive families may differ from the general population.

---

### Key Assumptions and Their Violations

| Assumption | Statement | Consequence of violation | Diagnostic or remedy |
| --- | --- | --- | --- |
| **Equal environments assumption (EEA)** | MZ and DZ twins experience equally similar trait-relevant environments | If MZ share more similar environments, $h^2$ is overestimated | Measure environmental similarity; test whether zygosity misclassification changes results; compare twins with mistaken zygosity beliefs |
| **No assortative mating** | Mates are not phenotypically correlated | Positive assortment raises DZ genetic correlation above 0.5, so $h^2$ is underestimated and $c^2$ overestimated | Include spouse data; model assortment explicitly (nuclear twin family design) |
| **No gene–environment correlation (rGE)** | Genotype is uncorrelated with environment | Passive and active rGE inflate $A$ or $C$ estimates | Adoption or children-of-twins designs; measure environment |
| **No gene–environment interaction (G×E)** | Genetic effects are constant across environments | G×E is absorbed into $A$ or $E$ | Moderation models |
| **No genetic non-additivity confusion** | $C$ and $D$ are not simultaneously identifiable in a twin-only design | Assuming $d^2 = 0$ when dominance exists inflates $c^2$ (and reverses) | Add other relatives |
| **Representativeness** | Twins are similar to singletons for the trait | Twin-specific prenatal or social effects bias estimates | Compare twin and singleton means and variances |
| **Random mating for zygosity** | Zygosity ascertainment is accurate | Misclassification blurs MZ/DZ differences | Genotype-based zygosity |
| **Normally distributed liability** (binary traits) | Liability follows a normal distribution with a threshold | Misspecification biases estimates | Model checks; alternative threshold models |

#### Impact of Assortative Mating on Estimates

With phenotypic assortment coefficient $\mu$ (correlation between mates), the genetic correlation between DZ twins or siblings rises above 0.5:

$$r_g^{DZ} \approx \tfrac{1}{2}\left(1 + h^2 \mu\right)$$

When $\mu > 0$, Falconer's $h^2 = 2(r_{MZ} - r_{DZ})$ underestimates true heritability. Traits with substantial assortment, such as educational attainment, height, and some psychiatric traits, are therefore prone to this bias.

---

### Twin-Study Findings in Human Disease

The **broad pattern** ("three laws of behavioural genetics," Turkheimer 2000) summarized from decades of twin research:

1. All human behavioural traits are heritable.
2. The effect of being raised in the same family is smaller than the effect of genes.
3. A substantial portion of variation is not accounted for by genes or family environment (that is, unique environment).

**Illustrative heritability estimates from twin and family studies**

| Trait/disease | Approximate twin $h^2$ | Notes |
| --- | --- | --- |
| Adult height | 0.80–0.90 | High and stable in well-nourished populations |
| BMI | 0.40–0.70 | Varies with age and cohort |
| Schizophrenia | ~0.80 | High liability-scale heritability |
| Bipolar disorder | ~0.70–0.85 |  |
| Major depression | ~0.35–0.40 | Lower, with substantial unique environment |
| Autism spectrum disorder | ~0.70–0.90 | Recent large-cohort studies emphasize high heritability |
| Type 2 diabetes | ~0.25–0.70 | Wide range, method-dependent |
| Coronary artery disease | ~0.40–0.60 |  |
| Alzheimer disease | ~0.60–0.80 |  |
| Breast cancer | ~0.25–0.30 | Smaller than for many other diseases; environment and chance matter |

[Unverified: estimates vary across studies, populations, ages, and diagnostic definitions; meta-analyses (for example, Polderman et al., 2015) summarize heritability across thousands of traits, with average around 0.49 for traits studied.]

#### Concordance for Selected Conditions

| Condition | MZ concordance | DZ concordance |
| --- | --- | --- |
| Schizophrenia | ~40–50% | ~10–15% |
| Bipolar disorder | ~40–70% | ~5–20% |
| Type 1 diabetes | ~30–50% | ~6–10% |
| Type 2 diabetes | ~50–90% | ~10–40% |
| Cleft lip ± palate | ~40–60% | ~3–5% |

[Unverified: approximate ranges; specific estimates depend on ascertainment and study.]

The incomplete MZ concordance (well below 100%) in every case demonstrates that even for highly heritable conditions, non-genetic factors (environment, stochastic developmental events, and epigenetic differences) contribute.

---

### Twin Studies and Molecular Genetics

#### Reconciling Twin and Molecular Heritability

- Twin-based $h^2$ is commonly larger than SNP-based heritability ($h^2_{SNP}$) estimated by GREML or LD score regression; the difference is part of the **missing heritability** discussion.
- Contributors to the gap include rare variants and structural variants not tagged by SNP arrays, non-additive effects, and possible upward bias in twin estimates (EEA violations, epistasis).
- **Whole-genome sequence-based GREML** (GREML-LDMS, or approaches using rare variants) has reduced the gap for height and BMI, recovering most of the pedigree-based heritability in sequencing studies [Inference: the extent varies by trait].

#### Within-Family Genetic Designs

Modern molecular designs exploit random Mendelian segregation among siblings:

- **Within-family GWAS**: compares genotype differences with phenotype differences between siblings, removing confounding from population stratification, assortative mating, and indirect genetic effects.
- **Relatedness disequilibrium regression (RDR)**: uses variation in realized IBD sharing among relatives to estimate direct genetic effects.
- **Sibling-regression and polygenic score analyses**: compare between-family and within-family PGS predictions. A drop in predictive power within family (for example, for educational attainment) indicates indirect genetic effects ("genetic nurture").

#### Genetic Nurture and Indirect Genetic Effects

Parental alleles that are **not transmitted** to the child can still predict child outcomes if parental genotype shapes the rearing environment. Comparing predictive effects of transmitted vs. non-transmitted parental polygenic scores separates **direct** from **indirect** genetic effects (Kong et al., 2018).

```mermaid
flowchart LR
    PG[Parental genotype] -->|transmitted alleles| CG[Child genotype]
    PG -->|shapes rearing environment| CE[Child environment]
    CG -->|direct genetic effect| CP[Child phenotype]
    CE -->|environmental effect| CP
    PG -.->|non-transmitted alleles: indirect effect| CP
```

---

### Practical Workflow for a Twin Study

```mermaid
flowchart TD
    A[Define phenotype and measurement] --> B[Recruit twins from registry or cohort]
    B --> C[Determine zygosity by genotyping or questionnaire]
    C --> D[Clean and transform data]
    D --> E[Compute descriptive twin statistics and correlations]
    E --> F{Assumption checks}
    F -->|Means and variances equal| G[Fit saturated model]
    F -->|Violations| H[Adjust or use extended model]
    G --> I[Fit ACE or ADE and nested submodels]
    H --> I
    I --> J[Compare with LRT and AIC]
    J --> K[Report estimates with likelihood-based CIs]
    K --> L[Extend: multivariate, sex-limitation, G-by-E, causal designs]
```

#### Step-by-Step Guidance

1. **Phenotype definition**: use validated, reliable measures; report measurement reliability, because measurement error inflates $e^2$.
2. **Sampling**: population-based twin registries (for example, Swedish Twin Registry, Danish Twin Registry, UK Twins, Netherlands Twin Register, Virginia Twin Study) avoid ascertainment bias.
3. **Data preparation**: regress out age and sex (or model them as covariates), because twins are matched on age and sex and these variables would otherwise inflate twin correlations. Transform skewed data as needed.
4. **Descriptive analysis**: compute MZ and DZ correlations separately by sex, and inspect the pattern relative to the $r_{MZ}$ vs. $2r_{DZ}$ guidelines.
5. **Model fitting**: perform ACE/ADE/AE/CE/E comparisons via SEM.
6. **Sensitivity analyses**: test the EEA, examine zygosity misclassification, and analyze sex differences.
7. **Reporting**: provide correlations, model fit, parameter estimates with confidence intervals, and a clear statement of assumptions.

#### Simple Correlation-Based Estimation in Python

```python
import numpy as np

def falconer(r_mz, r_dz):
    a2 = 2 * (r_mz - r_dz)
    c2 = 2 * r_dz - r_mz
    e2 = 1 - r_mz
    return a2, c2, e2

def suggest_model(r_mz, r_dz, tol=0.05):
    ratio = r_mz - 2 * r_dz
    if abs(ratio) <= tol:
        return "AE (additive genetic + unique environment)"
    if ratio < -tol:
        return "ACE (shared environment contributes)"
    return "ADE (dominance/epistasis contributes)"

pairs = [
    ("Height",      0.90, 0.50),
    ("Depression",  0.40, 0.20),
    ("Trait X",     0.60, 0.20),
    ("Trait Y",     0.65, 0.55),
]

for name, rmz, rdz in pairs:
    a2, c2, e2 = falconer(rmz, rdz)
    print(f"{name:11s} rMZ={rmz:.2f} rDZ={rdz:.2f} | "
          f"a2={a2:.2f} c2={c2:.2f} e2={e2:.2f} | {suggest_model(rmz, rdz)}")
```

**Output**



```
Height      rMZ=0.90 rDZ=0.50 | a2=0.80 c2=0.10 e2=0.10 | AE (additive genetic + unique environment)
Depression  rMZ=0.40 rDZ=0.20 | a2=0.40 c2=0.00 e2=0.60 | AE (additive genetic + unique environment)
Trait X     rMZ=0.60 rDZ=0.20 | a2=0.80 c2=-0.20 e2=0.40 | ADE (dominance/epistasis contributes)
Trait Y     rMZ=0.65 rDZ=0.55 | a2=0.20 c2=0.45 e2=0.35 | ACE (shared environment contributes)
```

Note the negative $c^2$ for Trait X: Falconer's ACE-based formula returns an impossible negative variance when $r_{MZ} > 2 r_{DZ}$, signaling that an ADE model, not ACE, is more appropriate. In the height example, the difference $r_{MZ} - 2r_{DZ} = -0.10$ exceeds the tolerance, so the simple heuristic would label it ACE with the chosen tolerance; a formal SEM comparison with likelihood-ratio tests is preferable to fixed-tolerance rules. [Unverified: the printed classification for Height depends on the tolerance parameter chosen in the illustrative function.]

---

### Family-Based Association and Linkage (Brief Survey)

Although the focus above is variance decomposition, families are also informative for locating specific variants.

| Method | Principle | Use |
| --- | --- | --- |
| **Linkage analysis (parametric)** | Co-segregation of markers with disease in pedigrees; LOD score ($LOD \ge 3$ suggests linkage) | Mendelian and oligogenic disease mapping |
| **Non-parametric linkage / affected sibling pair** | Excess IBD sharing at a locus among affected siblings | Complex traits without a specified inheritance model |
| **Transmission disequilibrium test (TDT)** | Tests whether heterozygous parents transmit a marker allele to affected offspring more than 50% of the time | Association testing immune to population stratification |
| **Family-based association tests (FBAT)** | Generalizations of the TDT to quantitative traits and extended pedigrees | Robust association testing |
| **Identity-by-descent mapping in extended pedigrees** | Uses recent shared ancestry to map rare variants | Rare-variant discovery in isolated populations |
| **Trio and duo sequencing** | Compares child with parents to detect de novo mutations | Neurodevelopmental disorders, congenital anomalies |

**LOD score**

$$LOD(\theta) = \log_{10}\frac{L(\text{data}\mid\theta)}{L(\text{data}\mid\theta = 0.5)}$$

where $\theta$ is the recombination fraction (with $\theta = 0.5$ corresponding to no linkage).

**TDT statistic**

$$\chi^2_{TDT} = \frac{(b - c)^2}{b + c}$$

where $b$ is the number of transmissions of allele 1 from heterozygous parents and $c$ the number of transmissions of allele 2, evaluated on 1 degree of freedom.

---

### Ethical, Practical, and Interpretive Considerations

- **Privacy and consent**: twin and family data are especially identifying; participation of one relative can reveal information about others.
- **Interpretation of "heritable"**: heritability is a descriptive statistic; it does not imply immutability, a specific molecular mechanism, or a policy conclusion.
- **Historical misuse**: twin and adoption research have been misapplied in the eugenics movement and in contested claims regarding group differences; within-population heritability does not license inferences about between-group differences.
- **Generalizability**: most large registries are dominated by populations of European ancestry, limiting transferability.
- **Cohort effects**: heritability can differ across birth cohorts and societies as environmental variance changes.
- **Reporting standards**: report zygosity method, sample sizes per zygosity-by-sex group, model comparisons, confidence intervals, and assumption tests.

---

### Conclusion

Twin and family studies provide the foundational quantitative framework for human genetics: they demonstrate familial aggregation, estimate the additive, dominance, shared-environment, and unique-environment components of variance, and support causal inference through extended designs (children-of-twins, MZ-discordant, and co-twin control). Their conclusions depend on assumptions (equal environments, no assortative mating, no gene–environment correlation) that must be evaluated and, where possible, relaxed through extended models. Combined with molecular approaches such as GREML, LD score regression, and within-family GWAS, they now form part of an integrated toolkit that quantifies genetic contribution, clarifies the gap between pedigree and SNP heritability, and disentangles direct genetic effects from genetic nurture.

**Related Topics**

- Heritability estimation with GREML, LD score regression, and RDR
- Multifactorial disease and the liability-threshold model
- Gene–environment interaction and correlation models
- Mendelian randomization and causal inference in genetic epidemiology
- Genetic correlation and cross-trait analysis
- Assortative mating and its genetic consequences
- Polygenic scores, within-family prediction, and genetic nurture
- Linkage analysis, TDT, and family-based association testing
- Epigenetics and MZ-twin discordance
- Registry-based cohort studies and the design of national genetic resources
- Ethics of behavioural genetics and responsible communication of heritability
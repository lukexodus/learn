## Genotype by Environment Interaction

### Overview

Genotype-by-environment interaction ($G \times E$) occurs when the relative performance or expression of different genotypes changes depending on the environment in which they are measured. It represents a breakdown of the simple additive model $V_P = V_G + V_E$, requiring an explicit interaction term, and is fundamental to understanding why a genotype's phenotypic effect cannot always be predicted independently of context.

**Key Points**

- $G \times E$ means genotype rankings are not constant across environments
- $G \times E$ is distinct from simple environmental sensitivity that affects all genotypes equally
- $G \times E$ has major practical consequences for plant/animal breeding, personalized medicine, and evolutionary biology

### Extended Variance Model

Incorporating $G \times E$ into the phenotypic variance decomposition:

$$V_P = V_G + V_E + V_{GxE}$$

Where $V_{GxE}$ is the variance component attributable specifically to genotype-environment interaction, distinct from the main effects of genotype ($V_G$) and environment ($V_E$) alone. This is separate from **gene-environment correlation** ($V_{GE}$ or $Cov_{GE}$), which describes non-random association between genotypes and the environments they experience, not interaction in the statistical sense.

### Statistical Definition (ANOVA Framework)

In a two-way ANOVA model with genotypes and environments as factors:

$$P_{ijk} = \mu + G_i + E_j + (GE)_{ij} + \epsilon_{ijk}$$

Where:

- $P_{ijk}$ = phenotype of the $k$-th replicate of genotype $i$ in environment $j$
- $\mu$ = grand mean
- $G_i$ = main effect of genotype $i$
- $E_j$ = main effect of environment $j$
- $(GE)_{ij}$ = interaction effect specific to the genotype-environment combination
- $\epsilon_{ijk}$ = residual error

A statistically significant $(GE)_{ij}$ term (tested via F-test in the ANOVA) indicates the presence of $G \times E$.

### Reaction Norms

A **reaction norm** is the graphical/functional representation of how a genotype's phenotype changes across an environmental gradient. Plotting reaction norms for multiple genotypes simultaneously is the standard way to visualize $G \times E$:

- **Parallel lines** (same slope, different intercepts) → no $G \times E$; genotypes differ but respond identically to environment
- **Non-parallel, non-crossing lines** → $G \times E$ present, but genotype ranking is preserved across environments (differences in magnitude of response)
- **Crossing lines** → strong ("crossover" or "rank-changing") $G \times E$; the best-performing genotype in one environment is not the best in another

```mermaid
flowchart TD
    subgraph NoGxE["No G x E (svg_diagram): Parallel Reaction Norms"]
    A1["Genotype A: Env1 -> Env2 (slope m)"]
    B1["Genotype B: Env1 -> Env2 (same slope m)"]
    end
    subgraph CrossoverGxE["Crossover G x E: Rank Reversal"]
    A2["Genotype A: high in Env1, low in Env2"]
    B2["Genotype B: low in Env1, high in Env2"]
    end
```

### Types of G×E Interaction

1. **Scale (non-crossover) interaction** — genotype differences change in magnitude but not direction across environments; the best genotype remains best everywhere, but the size of its advantage varies
2. **Rank-change (crossover) interaction** — the relative ordering of genotypes reverses between environments; this type has the greatest practical impact, since a single genotype cannot be recommended as universally superior

[Inference] Crossover interactions are generally considered more biologically and agriculturally consequential than scale interactions, because they prevent identification of a single universally optimal genotype and necessitate environment-specific recommendations.

### Quantifying G×E: Stability Statistics

In plant breeding multi-environment trials (METs), several statistics quantify genotype stability across environments:

**Finlay-Wilkinson regression** regresses each genotype's phenotype on an environmental index (mean performance of all genotypes in that environment):

$$P_{ij} = \mu_i + \beta_i E_j + \delta_{ij}$$

Where $\beta_i$ (the regression slope for genotype $i$) indicates sensitivity to environmental quality:

- $\beta_i = 1$: average responsiveness
- $\beta_i > 1$: above-average responsiveness (performs disproportionately better in favorable environments)
- $\beta_i < 1$: below-average responsiveness (relatively stable, but may underperform in favorable environments)

**Additive Main Effects and Multiplicative Interaction (AMMI)** models combine ANOVA (for additive genotype and environment main effects) with principal component analysis (for the multiplicative interaction structure), commonly visualized via **biplots** that jointly display genotype and environment scores.

### Example

Consider two wheat varieties tested across three sites differing in rainfall:

| Genotype | Low Rainfall | Medium Rainfall | High Rainfall |
| --- | --- | --- | --- |
| Variety A | 3.5 t/ha | 4.5 t/ha | 5.0 t/ha |
| Variety B | 2.0 t/ha | 4.5 t/ha | 6.5 t/ha |

Variety A outperforms Variety B under low rainfall, but Variety B overtakes Variety A under high rainfall — a crossover interaction. Variety A would be recommended for drought-prone regions, while Variety B would be recommended for irrigated or high-rainfall regions. This directly informs **genotype recommendation zones** in cultivar deployment.

**Output**

Rank reversal between low-rainfall and high-rainfall environments confirms significant crossover $G \times E$ for yield in this trial.

### Biological Mechanisms Underlying G×E

- **Differential gene expression/regulation** across environmental conditions (e.g., temperature-sensitive promoters, environmentally responsive transcription factors)
- **Enzyme kinetics with environment-dependent optima** — different allelic variants of an enzyme may have different optimal temperature or pH ranges
- **Phenotypic plasticity differences** — some genotypes have canalized (buffered) phenotypes robust to environmental variation, while others are highly plastic
- **Threshold and epistatic architecture** — some genetic architectures only manifest phenotypic effects above/below certain environmental thresholds (e.g., temperature-dependent sex determination in some reptiles)

### G×E in Human Genetics and Medicine

$G \times E$ is central to precision medicine and psychiatric/behavioral genetics:

- **Drug metabolism**: CYP450 enzyme genetic variants interact with diet, co-administered drugs, and other environmental exposures to determine drug efficacy/toxicity (pharmacogenomics)
- **Phenylketonuria (PKU)**: genotype at the *PAH* locus interacts with dietary phenylalanine intake — the same genotype produces severe intellectual disability on a normal diet but near-normal development on a phenylalanine-restricted diet, a textbook case of environmentally-modifiable gene expression
- [Speculation] Historically proposed gene-by-environment interactions in psychiatric genetics (e.g., certain serotonin transporter polymorphisms interacting with childhood adversity to predict depression risk) have faced significant replication difficulties in larger, better-powered cohorts, and should be treated cautiously pending robust replication

### Implications for Heritability Estimates

$G \times E$ complicates heritability interpretation:

- Heritability estimated in one environment does not necessarily generalize to other environments
- If $V_{GxE}$ is large relative to $V_G$, a single heritability estimate is a poor summary of genetic architecture across the full range of environments experienced
- Multi-environment designs (e.g., METs, twin studies across diverse settings) are needed to properly separate $V_G$, $V_E$, and $V_{GxE}$

### Practical Applications

**Next Steps**

- **Plant/animal breeding**: multi-environment trials (METs) and genotype-by-environment (G×E) analysis inform cultivar zoning and targeted breeding for specific agroecological regions
- **Conservation biology**: predicting how genotypes/populations will respond to novel environments (e.g., climate change) requires understanding existing $G \times E$ structure
- **Evolutionary biology**: $G \times E$ is a proposed mechanism for maintaining genetic variation in natural populations, since a genotype disadvantaged in one environment may be favored in another (spatially/temporally varying selection)

### Common Misinterpretations

- **"G×E means the environment overrides genetics."** $G \times E$ describes how genetic effects are *modulated by* environment, not that genetics becomes irrelevant.
- **"A genotype identified as 'best' in one trial will be best everywhere."** Only valid in the absence of significant crossover interaction; this assumption underlies many failed technology transfers in agriculture when varieties are moved across dissimilar environments without local testing.
- **"Any variability in phenotype across environments is G×E."** Simple environmental main effects (all genotypes shifting equally) are not $G \times E$; interaction requires *differential* genotype response.

### Related Topics

- Heritability estimation (environment-specific vs. broad estimates)
- Phenotypic plasticity and canalization
- Multi-environment trials (MET) design and AMMI/GGE biplot analysis
- Pharmacogenomics and precision medicine
- Norms of reaction in evolutionary developmental biology
- Genetic correlation across environments as a special case of G×E
- Epistasis vs. G×E as sources of non-additive variance
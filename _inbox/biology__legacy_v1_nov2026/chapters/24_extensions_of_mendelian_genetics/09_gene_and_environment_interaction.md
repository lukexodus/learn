## Gene and Environment Interaction


### Overview

A phenotype is not determined by genotype alone. **Gene–environment interaction ($G\times E$)** describes cases where the effect of a genotype on a phenotype depends on the environment, or equivalently where the effect of an environmental exposure depends on genotype. This extends Mendelian genetics because the same genotype can yield different phenotypes in different environments, and different genotypes can respond differently to the same environmental change.

"Environment" is defined broadly: temperature, light, nutrition, toxins, drugs, pathogens, the microbiome, population density, social context, and even the maternal intrauterine environment.

**Key Points**

- Genes specify a **range of potential phenotypes** (a norm of reaction), and the environment determines where within that range an individual falls.
- $G\times E$ is a statistical and biological property: genotypes differ in their sensitivity to environmental change.
- $G\times E$ explains many departures from Mendelian ratios, including incomplete penetrance, variable expressivity, phenocopies, and conditional lethality.
- Heritability describes variation within a particular population and environment. It does not measure how fixed a trait is.
- Biological examples vary with species, strain, allele, and experimental conditions, and the specific values quoted below are representative rather than universal.

### Foundational Concepts

Each term below is defined briefly so the section stands alone.

| Concept | Definition |
| --- | --- |
| Genotype | The set of alleles an individual carries at one or more loci |
| Phenotype | Any observable or measurable trait, resulting from genotype, environment, and their interplay |
| Norm of reaction | The set of phenotypes a single genotype produces across a range of environments |
| Phenotypic plasticity | The ability of one genotype to produce different phenotypes in different environments |
| Penetrance | The proportion of individuals with a given genotype who show the associated phenotype |
| Expressivity | The degree or severity with which a genotype is expressed in affected individuals |
| Phenocopy | An environmentally induced phenotype that mimics the phenotype of a specific genotype |
| Canalization | The tendency of development to produce a consistent phenotype despite genetic or environmental perturbation |
| Conditional allele | An allele whose phenotypic effect (for example lethality) appears only under certain conditions |
| Polyphenism | Plasticity that yields discrete alternative phenotypes, such as castes or seasonal forms |

### Conceptual Map

```mermaid
flowchart TD
    A["Gene and environment relationships"] --> B["Environmental modification of expression"]
    A --> C["G x E interaction"]
    A --> D["G-E correlation"]
    A --> E["Epigenetic mediation"]

    B --> B1["Phenotypic plasticity"]
    B --> B2["Penetrance and expressivity shifts"]
    B --> B3["Phenocopies"]
    B --> B4["Conditional alleles"]

    C --> C1["Genotypes differ in environmental sensitivity"]
    C --> C2["Scale effect: magnitude differs"]
    C --> C3["Crossover effect: rank order changes"]

    D --> D1["Passive: parents supply genes and environment"]
    D --> D2["Evocative: genotype elicits responses"]
    D --> D3["Active: genotype drives niche choice"]

    E --> E1["DNA methylation"]
    E --> E2["Histone modification"]
    E --> E3["Small RNAs"]
```

### Norm of Reaction

A **norm of reaction** is plotted with the environment on the x-axis and the phenotype on the y-axis, with one line per genotype. The pattern of the lines shows the type of interaction.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 320" width="640" height="320" role="img">
<title>Norm of Reaction Patterns (svg_diagram)</title>
<rect width="640" height="320" fill="#ffffff" />
<text x="320" y="24" text-anchor="middle" font-family="Arial, sans-serif" font-size="15" font-weight="bold" fill="#111111">Norm of Reaction Patterns (svg_diagram)</text>

<text x="160" y="50" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="`#111111`">A. Additive G + E (parallel lines)</text>

<line x1="50" y1="240" x2="270" y2="240" stroke="`#333333`" stroke-width="2" />

<line x1="50" y1="70" x2="50" y2="240" stroke="`#333333`" stroke-width="2" />

<line x1="80" y1="190" x2="240" y2="140" stroke="`#1f77b4`" stroke-width="3" />

<line x1="80" y1="150" x2="240" y2="100" stroke="`#e8710a`" stroke-width="3" />

<circle cx="80" cy="190" r="4" fill="`#1f77b4`" />

<circle cx="240" cy="140" r="4" fill="`#1f77b4`" />

<circle cx="80" cy="150" r="4" fill="`#e8710a`" />

<circle cx="240" cy="100" r="4" fill="`#e8710a`" />

<text x="80" y="258" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="`#333333`">Env 1</text>

<text x="240" y="258" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="`#333333`">Env 2</text>

<text x="160" y="280" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="`#333333`">Environment</text>

<text x="22" y="160" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="`#333333`" transform="rotate(-90 22 160)">Phenotype</text>

<text x="250" y="96" text-anchor="end" font-family="Arial, sans-serif" font-size="12" fill="`#e8710a`">Genotype 2</text>

<text x="250" y="160" text-anchor="end" font-family="Arial, sans-serif" font-size="12" fill="`#1f77b4`">Genotype 1</text>

<text x="480" y="50" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="`#111111`">B. Crossing G x E (rank change)</text>

<line x1="370" y1="240" x2="590" y2="240" stroke="`#333333`" stroke-width="2" />

<line x1="370" y1="70" x2="370" y2="240" stroke="`#333333`" stroke-width="2" />

<line x1="400" y1="200" x2="560" y2="100" stroke="`#1f77b4`" stroke-width="3" />

<line x1="400" y1="110" x2="560" y2="180" stroke="`#e8710a`" stroke-width="3" />

<circle cx="400" cy="200" r="4" fill="`#1f77b4`" />

<circle cx="560" cy="100" r="4" fill="`#1f77b4`" />

<circle cx="400" cy="110" r="4" fill="`#e8710a`" />

<circle cx="560" cy="180" r="4" fill="`#e8710a`" />

<text x="400" y="258" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="`#333333`">Env 1</text>

<text x="560" y="258" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="`#333333`">Env 2</text>

<text x="480" y="280" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="`#333333`">Environment</text>

<text x="342" y="160" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="`#333333`" transform="rotate(-90 342 160)">Phenotype</text>

<text x="520" y="84" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="`#1f77b4`">Genotype 1</text>

<text x="520" y="200" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="`#e8710a`">Genotype 2</text>

</svg>

| Pattern | Appearance | Interpretation |
| --- | --- | --- |
| Flat, parallel lines | Lines separated, no slope | Genetic differences only; environment has no effect |
| Sloped, parallel lines | Equal slopes, different intercepts | Additive genetic and environmental effects, no $G\times E$ |
| Sloped, non-parallel lines (no crossing) | Different slopes, same rank order | $G\times E$ of the scale type: the same genotype is always best, but the gap changes |
| Crossing lines | Rank order reverses between environments | $G\times E$ of the crossover type: the best genotype depends on the environment |

### Quantitative Framework

#### Phenotype Model

A standard decomposition of an individual's phenotypic value is:

$$P = \mu + G + E + (G\times E) + \varepsilon$$

where $\mu$ is the population mean, $G$ is the genotypic effect, $E$ is the environmental effect, $G\times E$ is the interaction effect, and $\varepsilon$ is residual error.

#### Variance Partitioning

Across a population, the phenotypic variance is:

$$V_P = V_G + V_E + V_{G\times E} + 2\,\mathrm{Cov}(G,E) + V_\varepsilon$$

- $V_G$ is the genetic variance and $V_E$ is the environmental variance.
- $V_{G\times E}$ is the variance due to genotype-specific responses.
- $\mathrm{Cov}(G,E)$ is non-zero when genotypes are non-randomly distributed across environments (gene–environment correlation).

**Broad-sense heritability** is defined as:

$$H^2 = \frac{V_G}{V_P}$$

**Narrow-sense heritability**, which uses only additive genetic variance $V_A$, is:

$$h^2 = \frac{V_A}{V_P}$$

**Interpretive cautions**

- Heritability is a property of a population in a particular range of environments. It is not a property of a trait in isolation.
- High heritability does not imply that a trait cannot be changed. Phenylketonuria is fully genetic in origin, and a dietary intervention largely prevents its consequences.
- Partitioning $V_G$ and $V_E$ cleanly is not possible when $G\times E$ is substantial, because the genetic effect depends on the environment.

#### Regression Model for Interaction

A common statistical test uses a linear model with an interaction term:

$$y_i = \beta_0 + \beta_1 G_i + \beta_2 E_i + \beta_3 (G_i \cdot E_i) + \varepsilon_i$$

A statistically significant $\beta_3$ indicates that the genotype effect varies with the environment on the chosen scale.

#### Scale Dependence

Whether an interaction exists can depend on how the phenotype is measured. A multiplicative effect looks like an interaction on the raw scale but disappears after a log transformation. Epidemiologists therefore distinguish:

- **Multiplicative interaction**: the joint relative risk differs from the product of the individual relative risks.
- **Additive interaction**: the joint risk differs from the sum of the individual excess risks.

The **relative excess risk due to interaction** is:

$$\mathrm{RERI} = RR_{11} - RR_{10} - RR_{01} + 1$$

where $RR_{11}$ is the relative risk with both the risk genotype and the exposure, $RR_{10}$ with the genotype only, and $RR_{01}$ with the exposure only.

**Example (hypothetical numbers):** with $RR_{11} = 10$, $RR_{10} = 2$, and $RR_{01} = 4$:

$$\mathrm{RERI} = 10 - 2 - 4 + 1 = 5$$

Because $\mathrm{RERI} > 0$, the joint effect exceeds additivity. The multiplicative expectation would be $2 \times 4 = 8$, which is also lower than the observed $10$.

### Effects on Mendelian Ratios

Environmental conditions alter the penetrance of genotypes, so observed ratios can deviate from Mendelian expectations without any change in segregation.

#### Environment-Dependent Penetrance

For a cross of two heterozygotes ($Aa \times Aa$) where $A$ is completely dominant but has penetrance $p$, the proportion affected is:

$$\text{Affected} = \frac{3}{4} \times p$$

| Environment | Penetrance $p$ | Affected | Unaffected |
| --- | --- | --- | --- |
| Environment 1 | 0.9 | 0.675 | 0.325 |
| Environment 2 | 0.8 | 0.600 | 0.400 |
| Environment 3 | 0.4 | 0.300 | 0.700 |

In Environment 2, the observed ratio is $0.6 : 0.4 = 3 : 2$ instead of $3 : 1$. The underlying genotypic ratio is still $1 AA : 2 Aa : 1 aa$.

#### Conditional Lethal Alleles

A temperature-sensitive allele $t$ encodes a protein that works at a permissive temperature but fails at a restrictive temperature.

- At the **permissive** temperature, $t/t$ individuals are viable and the cross $Tt \times Tt$ gives the usual $3:1$ or $1:2:1$ results.
- At the **restrictive** temperature, $t/t$ individuals die, so survivors are $T/T$ and $T/t$ in a $1:2$ ratio.

Conditional lethals let researchers maintain stocks with mutations in essential genes and then inactivate the gene on demand.

#### Phenocopies

A phenocopy is an environmentally induced phenotype resembling a genetic one. For example, a drug exposure during development can produce limb defects that mimic a genetic limb syndrome. Phenocopies cause pedigree analysis to show apparent "affected" individuals who do not carry the allele, so they can mislead a genetic interpretation.

### Classic Examples in Model Systems

#### Himalayan Rabbits and Siamese Cats

- The Himalayan allele ($c^h$ in rabbits) encodes a temperature-sensitive tyrosinase (gene *TYR*). The enzyme is active in the cooler extremities (ears, nose, paws, tail) and inactive at the warmer core body temperature, so only the extremities are pigmented.
- Experiments in rabbits showed that fur plucked from a body region and kept cool grew back dark, while the extremities kept warm grew back lighter.
- Siamese cats show the same pattern through a temperature-sensitive *TYR* variant.

**Example**

| Condition | Result |
| --- | --- |
| Normal rearing | Dark ears, nose, paws, and tail; pale body |
| Body region kept cool during regrowth | Dark fur on the cooled region |
| Extremity kept warm during regrowth | Lighter fur on the warmed region |

#### Primrose Flower Color

In *Primula sinensis*, certain genotypes produce red flowers when grown at about 20 °C and white flowers at about 30–35 °C [approximate, depends on the strain]. This is a classic demonstration that a single genotype can yield alternative phenotypes in different temperatures.

#### Hydrangea Sepal Color

In *Hydrangea macrophylla*, sepal color depends on the availability of aluminum ions in the soil. Acidic soils make aluminum available and produce blue sepals, while neutral to alkaline soils limit aluminum availability and produce pink sepals. Genotype sets the capacity for color, and the soil determines which color appears.

#### Vernalization in *Arabidopsis*

- Winter-annual accessions of *Arabidopsis thaliana* carry active alleles of the repressor gene *FLC* (*FLOWERING LOCUS C*), which delays flowering.
- Prolonged cold progressively silences *FLC* through chromatin modification involving Polycomb repressive complexes, and the silenced state is maintained mitotically after the cold ends.
- Flowering therefore depends on a genotype (functional *FLC* and its activator *FRIGIDA*) interacting with an environmental cue (cold duration). Rapid-cycling accessions with weak or non-functional alleles flower without vernalization.

#### Clonal Reaction Norms in *Achillea*

Clausen, Keck, and Hiesey divided individual yarrow plants (*Achillea millefolium* complex) into clonal cuttings and grew them at low, mid, and high elevation gardens. Different genotypes performed best at different elevations, and rank order changed between sites. This is a classic demonstration of crossover $G\times E$ in plants.

#### *Drosophila* Temperature Effects

- The number of facets in the Bar eye mutant changes with rearing temperature, with fewer facets at higher temperatures.
- Temperature-sensitive mutants, such as *shibire*^ts1^, cause paralysis at a restrictive temperature and recover at a permissive one, which is useful for controlled inactivation.
- Waddington's work on heat-shocked pupae showed that an environmentally induced phenotype (the *crossveinless* wing) could, after repeated selection, become heritable even without the heat shock. This is called **genetic assimilation**.

#### Predator-Induced Defenses in *Daphnia*

Chemical cues (kairomones) released by predators, such as larvae of the phantom midge *Chaoborus*, induce some *Daphnia* clones to develop helmets or neckteeth. Clones differ in how strongly they respond, showing genetic variation for plasticity itself.

#### Temperature-Dependent Sex Determination

In many reptiles, the incubation temperature of eggs determines offspring sex. In the red-eared slider turtle, cooler incubation temperatures produce males and warmer ones produce females. In many crocodilians, intermediate temperatures favor one sex and extremes favor the other. The thermal threshold is genetically variable, and the temperature is the trigger.

#### Seasonal Polyphenism in *Bicyclus anynana*

This butterfly has distinct wet-season and dry-season forms. Larval-stage temperature influences ecdysone hormone titers during pupation, which shape the size of wing eyespots. Large eyespots appear in the wet-season form and small ones in the dry-season form.

#### Honeybee Caste Determination

Female honeybee larvae are genetically similar, but larvae fed royal jelly throughout development become queens, while others become workers. Experiments that reduced the DNA methyltransferase *Dnmt3* in larvae shifted development toward queen-like phenotypes [reported in one study; interpretation is debated].

#### Viable Yellow Agouti (*A*^vy^) Mice

- The *A*^vy^ allele results from an insertion of a retrotransposon upstream of the *Agouti* gene. Its methylation state varies among genetically identical individuals.
- Low methylation leads to ectopic *Agouti* expression, yellow coat, and obesity. High methylation silences it, giving a wild-type-like (pseudoagouti) coat.
- Dietary methyl-donor supplementation of pregnant dams has been reported to shift offspring toward more methylation and darker coats, and other exposures such as bisphenol A have been reported to shift it in the opposite direction [reported in specific studies; effect sizes depend on strain and diet design].

### Human Examples

| Trait or Condition | Gene or Genotype | Environmental Factor | Outcome |
| --- | --- | --- | --- |
| Phenylketonuria | *PAH* deficiency (autosomal recessive) | Dietary phenylalanine | Untreated, phenylalanine accumulates and impairs brain development. Early dietary restriction largely prevents this |
| Galactosemia | *GALT* deficiency | Dietary galactose and lactose | Galactose exposure causes acute illness. Restriction prevents acute effects, though some long-term complications can persist |
| G6PD deficiency | *G6PD* (X-linked) | Fava beans, certain drugs such as primaquine | Hemolytic anemia is triggered by exposure |
| Alpha-1 antitrypsin deficiency | *SERPINA1* (Z allele) | Cigarette smoking | Smoking greatly accelerates emphysema in affected individuals |
| Celiac disease | *HLA-DQ2*/*DQ8* risk haplotypes | Dietary gluten | Disease requires gluten exposure in genetically susceptible individuals |
| Malignant hyperthermia | *RYR1* | Volatile anesthetics, succinylcholine | Life-threatening hypermetabolic crisis on exposure |
| Lactase non-persistence | *LCT*/*MCM6* regulatory variants | Dairy lactose intake | Symptoms occur only when lactose is consumed. Persistence variants are common in some dairying populations |
| Alcohol flushing | *ALDH2*2* (rs671) | Alcohol intake | Acetaldehyde accumulates, causing flushing, and with alcohol use is associated with higher esophageal cancer risk |
| Sickle-cell trait | *HBB* HbS allele | *Plasmodium falciparum* malaria | Heterozygotes show protection against severe malaria, while homozygotes develop sickle-cell disease |
| Obesity risk | *FTO* variants | Physical activity | Meta-analytic evidence suggests physical activity attenuates the association between risk alleles and obesity [effect magnitude approximate] |
| Warfarin dose | *VKORC1*, *CYP2C9* | Drug exposure, vitamin K intake | Genotype influences the dose needed to reach target anticoagulation |
| Depression risk | *5-HTTLPR* in *SLC6A4* | Stressful life events | A highly cited interaction, but replication results have been mixed [contested] |

**Note:** Candidate-gene interaction studies in complex behavioral traits have had inconsistent replication, whereas the Mendelian examples above (such as PKU or G6PD deficiency) are well established. Clinical outcomes vary with treatment, mutation, and individual circumstances.

### Molecular Mechanisms

| Mechanism | How the Environment Acts | Example |
| --- | --- | --- |
| Temperature-sensitive protein function | Temperature changes folding or enzyme activity | Himalayan tyrosinase, *Drosophila* *shibire*^ts1^ |
| Substrate or metabolite availability | A diet-derived compound reaches harmful levels or a required compound is missing | PKU, galactosemia, G6PD deficiency |
| Metabolite-controlled gene regulation | A small molecule changes repressor or activator binding | The *E. coli* *lac* operon, where allolactose releases the LacI repressor and glucose limits activation by the cAMP–CAP complex |
| Hormone and signaling switches | Environmental cues alter hormone levels | Ecdysone in *Bicyclus*, juvenile hormone in insect polyphenism |
| Photoperiod and light sensing | Photoreceptors transduce day length into a developmental response | Photoperiodic flowering via CONSTANS and FT in plants |
| Stress-response transcription factors | Stress activates specific regulators | Heat shock factors, hypoxia-inducible factors (HIF) |
| Chromatin and epigenetic states | Exposures change DNA methylation or histone marks | *FLC* silencing, *A*^vy^ methylation |
| Xenobiotic metabolism | Enzyme variants alter how drugs and toxins are processed | *CYP* enzymes and warfarin response |
| Host–microbe interaction | Microbiota alter metabolism and immunity | Microbiome-dependent variation in nutrient processing [genotype-specific effects an active research area] |

### Epigenetic Mediation

Epigenetic marks can carry environmental information into gene expression, sometimes persisting across cell divisions and occasionally across generations.

- **DNA methylation**: addition of methyl groups to cytosines, usually in CpG contexts, typically reducing transcription when located at promoters.
- **Histone modification**: acetylation, methylation, and other modifications that open or compact chromatin.
- **Small RNAs**: noncoding RNAs that guide silencing, especially in plants and invertebrates.

**Examples**

- Prenatal exposure to famine during the Dutch Hunger Winter has been associated with later metabolic outcomes and with methylation differences at loci such as *IGF2* in some studies [association; causal interpretation is limited].
- In rats, differences in maternal licking and grooming have been associated with methylation changes at the glucocorticoid receptor promoter and with stress responses in offspring [reported in specific studies; the details are debated].

Transgenerational epigenetic inheritance in mammals is much less firmly established than in plants and some invertebrates [Inference: results depend on the model and on whether germline resetting is bypassed].

### Gene–Environment Correlation

Gene–environment correlation ($r_{GE}$) occurs when genotypes are not randomly distributed across environments. It contributes the $2\,\mathrm{Cov}(G,E)$ term in the variance equation and can mimic or mask $G\times E$.

| Type | Mechanism | Example |
| --- | --- | --- |
| Passive | Parents provide both genes and the rearing environment | Parents with a genetic predisposition to reading also provide a book-rich home |
| Evocative (reactive) | The genotype elicits particular responses from others | A child with a genetically influenced temperament receives different parental reactions |
| Active (niche-picking) | The individual selects or builds environments consistent with the genotype | Seeking out particular peers, diets, or activities |

**Why it matters:** a measured "environmental" effect may partly reflect genetic influence on exposure, which complicates causal inference about the environment.

### Evolutionary Perspectives

- **Adaptive plasticity.** Plasticity is favored when environments vary and cues are reliable. Seasonal polyphenism and predator-induced defenses are standard examples.
- **Genetic variation in plasticity.** Differences in slopes among genotypes provide variation on which selection can act, so plasticity itself can evolve.
- **Canalization and cryptic variation.** Buffering systems such as the chaperone Hsp90 can hide genetic variation under normal conditions. Stress can reveal it [reported in *Drosophila* and *Arabidopsis*; extent in other systems varies].
- **Genetic assimilation.** A trait first induced by environmental stress can become genetically fixed after selection, as in Waddington's experiments.
- **Environment-dependent selection.** The same allele can be beneficial in one environment and harmful in another. HbS is favored in heterozygotes where malaria is common and is only deleterious where malaria is absent.

### Study Designs for Detecting $G\times E$

| Design | Principle | Strengths | Limitations |
| --- | --- | --- | --- |
| Clonal or inbred-line replication | Replicate identical genotypes across environments | Direct reaction norms; strong control | Mainly feasible in plants, microbes, and model animals |
| Common garden / reciprocal transplant | Grow populations or genotypes in each other's native sites | Tests local adaptation | Logistically demanding |
| Twin studies | Compare monozygotic and dizygotic twins across environmental strata | Estimate genetic variance in different environments | Assumptions such as equal environments are debated |
| Adoption studies | Separate biological and rearing influences | Disentangle genes and environment | Selective placement can bias results |
| Randomized exposure with genotype stratification | Randomize the exposure and analyze effects by genotype | Strongest causal inference for the exposure | Requires large sample sizes for the genotype subgroups |
| Candidate-gene $\times$ environment | Test a specific variant with a measured exposure | Hypothesis-driven | Historically poor replication in complex traits |
| Genome-wide interaction studies | Scan genome for variants whose effects depend on an exposure | Discovery without a prior candidate | Demands very large samples and careful modeling |
| Polygenic score $\times$ environment | Test whether an exposure modifies the effect of a polygenic score | Aggregates many small effects | Scores may transfer poorly across populations |

**Power note:** detecting an interaction typically requires a considerably larger sample than detecting a main effect of the same size, often several-fold [approximate rule of thumb].

### Analysis Workflow

```mermaid
flowchart TD
    A["Observe variation that may depend on environment"] --> B["Define phenotype, genotype classes, and environments"]
    B --> C["Replicate genotypes across environments"]
    C --> D["Measure phenotype and plot reaction norms"]
    D --> E["Fit a model with a G x E term"]
    E --> F{"Interaction significant?"}
    F -->|"Yes"| G["Check scale, transformation, and crossover versus scale effect"]
    F -->|"No"| H["Report additive model, check power"]
    G --> I["Investigate mechanism"]
    I --> J["Expression, chromatin, metabolite, or hormone assays"]
    I --> K["Validate with mutants or rescue"]
    H --> L["Consider unmeasured environments or gene-environment correlation"]
```

#### Computing Interaction Effects from Cell Means

The following code decomposes a $2\times2$ table of mean phenotypes (rows are genotypes, columns are environments) into genotype, environment, and interaction effects for a balanced design.

**Code Example**

```python
import numpy as np

# Mean phenotype: rows = genotypes (G1, G2), columns = environments (E1, E2)
means = np.array([[10.0, 14.0],
                  [10.0, 20.0]])

grand = means.mean()
g_eff = means.mean(axis=1) - grand               # genotype main effects
e_eff = means.mean(axis=0) - grand               # environment main effects
gxe = means - grand - g_eff[:, None] - e_eff[None, :]  # interaction effects

# Variance contributions (mean squared effect across the four cells)
var_g = np.mean(np.broadcast_to(g_eff[:, None], means.shape) ** 2)
var_e = np.mean(np.broadcast_to(e_eff[None, :], means.shape) ** 2)
var_gxe = np.mean(gxe ** 2)
total = var_g + var_e + var_gxe

# Difference of differences (interaction contrast)
contrast = (means[1, 1] - means[1, 0]) - (means[0, 1] - means[0, 0])

print(f"Grand mean: {grand:.2f}")
print("Genotype effects:", g_eff)
print("Environment effects:", e_eff)
print("Interaction effects:")
print(gxe)
print(f"Variance share -> G: {100*var_g/total:.1f}%, "
      f"E: {100*var_e/total:.1f}%, GxE: {100*var_gxe/total:.1f}%")
print(f"Interaction contrast (difference of differences): {contrast:.1f}")
```

**Output**



```
Grand mean: 13.50
Genotype effects: [-1.5  1.5]
Environment effects: [-3.5  3.5]
Interaction effects:
[[ 1.5 -1.5]
 [-1.5  1.5]]
Variance share -> G: 13.4%, E: 73.1%, GxE: 13.4%
Interaction contrast (difference of differences): 6.0
```

**Interpretation:** the two genotypes have the same mean in Environment 1 (10 and 10) but differ in Environment 2 (14 and 20). The non-zero interaction effects and the contrast of $6.0$ show that the genotype difference depends on the environment. Printed formatting may vary slightly with the numerical library version.

#### Fitting an Interaction Model on Raw Data

In a typical analysis of individual-level data with columns `phenotype`, `genotype`, and `environment`, the interaction is tested by including the product term.

```python
import statsmodels.formula.api as smf

# df is a DataFrame with columns: phenotype, genotype, environment
model = smf.ols("phenotype ~ C(genotype) * C(environment)", data=df).fit()
print(model.summary())
```

The `*` operator in the formula expands to both main effects and their interaction. The reliability of the p-values depends on the model assumptions (such as approximately normal residuals and equal variance), and output details vary by software version.

### Common Pitfalls

- **Treating heritability as fixed.** A heritability estimate applies to a specific population and range of environments.
- **Ignoring scale.** An interaction on the raw scale may vanish under a log transformation, and the reverse can also occur.
- **Confusing $G\times E$ with $G$–$E$ correlation.** The two have different causes and different statistical signatures.
- **Underpowered interaction tests.** Small samples yield false negatives and, among significant results, inflated effect sizes.
- **Candidate-gene overinterpretation.** Early single-variant interaction findings for complex behavioral traits often failed to replicate.
- **Overlooking phenocopies and incomplete penetrance.** These can mimic genetic effects or hide them.
- **Assuming the environment is uniform.** Unmeasured microenvironments (such as position in a greenhouse or cage) can create apparent genetic differences or mask real ones.
- **Equating plasticity with absence of genetic control.** The capacity to respond to the environment is itself genetically specified.

**Key Points**

- The reaction norm describes how one genotype maps to phenotypes across environments, and its slope and shape reveal $G\times E$.
- Environment-dependent penetrance modifies Mendelian ratios, for example giving $3:2$ instead of $3:1$ when penetrance is $0.8$ in a heterozygote cross.
- Conditional alleles such as temperature-sensitive mutants are lethal or defective only under restrictive conditions.
- Mendelian cases of $G\times E$ (PKU, G6PD deficiency, alpha-1 antitrypsin deficiency) are well established, whereas many complex-trait candidate-gene interactions have been difficult to replicate.
- Mechanisms include temperature-dependent protein function, metabolite availability, hormone signaling, and epigenetic regulation.
- Heritability, $V_{G\times E}$, and $\mathrm{Cov}(G,E)$ must be interpreted within a specific population and environmental range.

**Conclusion**

Gene–environment interaction shows that genotype determines a range of possible phenotypes rather than a single fixed outcome. The environment selects among these possibilities through molecular routes such as temperature-sensitive proteins, metabolic substrates, hormone signaling, and chromatin states. Understanding reaction norms, penetrance, and the statistical structure of interaction is essential for interpreting deviations from Mendelian ratios, designing genetic and clinical studies, and evaluating how heritable traits can be modified by environmental intervention.

**Related Topics**

- Penetrance and variable expressivity
- Phenocopies and conditional lethal alleles
- Epigenetics, genomic imprinting, and transgenerational inheritance
- Phenotypic plasticity, canalization, and genetic assimilation
- Quantitative genetics: heritability, QTL mapping, and polygenic scores
- Twin and adoption study design
- Pharmacogenomics and precision medicine
- Gene regulation by environmental signals (lac operon, hormone receptors, stress responses)
- Genetic load, balancing selection, and local adaptation
- Genome-wide interaction studies and context-specific eQTLs
## Genotype and Phenotype

### Overview

Genotype and phenotype represent two fundamental, complementary concepts in genetics that describe an organism at different levels: the genetic level (the DNA sequence/allele composition) and the observable level (the physical, biochemical, or behavioral traits that result). Understanding the relationship, and the distinction, between these two concepts is central to nearly all of Mendelian genetics and modern molecular biology.

### Basic Definitions

- **Genotype:** The specific combination of alleles an individual possesses for one or more genes. It is the underlying genetic constitution, often represented symbolically (e.g., $Aa$, $BB$, $ttYy$).
- **Phenotype:** The observable expression of the genotype — the physical appearance, biochemical properties, or behavioral characteristics of an organism, as well as the product of the interaction between genotype and environment.

$$\text{Genotype} + \text{Environment} \rightarrow \text{Phenotype}$$

### Genotype Terminology

| Term | Definition | Example |
| --- | --- | --- |
| Homozygous | Two identical alleles for a gene | $AA$ or $aa$ |
| Heterozygous | Two different alleles for a gene | $Aa$ |
| Homozygous dominant | Two copies of the dominant allele | $AA$ |
| Homozygous recessive | Two copies of the recessive allele | $aa$ |
| Hemizygous | Only one allele present (common for X-linked genes in males, who have only one X chromosome) | $X^AY$ |
| Wild-type | The most common naturally occurring allele/genotype in a population | Often denoted $+$ |
| Mutant | An allele that differs from the wild-type due to mutation | Varies by gene |

### Genotype-Phenotype Correspondence

The relationship between genotype and phenotype is not always one-to-one. Several patterns govern how genotype translates into observable phenotype:

**1. Simple Mendelian correspondence (complete dominance):**

| Genotype | Phenotype |
| --- | --- |
| $AA$ | Dominant phenotype |
| $Aa$ | Dominant phenotype |
| $aa$ | Recessive phenotype |

Here, two distinct genotypic classes ($AA$ and $Aa$) both produce the *same* phenotype, illustrating that phenotype alone cannot always distinguish genotype without additional information (e.g., a test cross).

**2. Incomplete dominance / codominance correspondence:**

In these cases, each genotype produces a distinguishable phenotype, so genotype and phenotype ratios match exactly (as covered in detail under Dominance and Recessiveness).

**3. Many-genotype-to-one-phenotype (genetic heterogeneity):**

Different genotypes, even involving entirely different genes, can sometimes produce a similar or identical phenotype. [Inference] This is a well-documented phenomenon in human genetics, where disorders such as deafness or retinitis pigmentosa can result from mutations in any of dozens of different genes, and distinguishing the exact genotype often requires molecular testing rather than phenotypic observation alone.

### Determining Genotype from Phenotype: The Test Cross

Because a dominant phenotype can arise from either a homozygous dominant or heterozygous genotype, a **test cross** is used to determine the unknown genotype experimentally. The individual of unknown genotype is crossed with a homozygous recessive individual.

**Test Cross Logic:**

AA \times aa \rightarrow \text{100% } Aa \text{ (all dominant phenotype)}
Aa \times aa \rightarrow \text{50% } Aa \text{, 50% } aa \text{ (1:1 dominant : recessive phenotype)}

If all offspring display the dominant phenotype, the unknown parent is most likely homozygous dominant ($AA$). If approximately half the offspring display the recessive phenotype, the unknown parent is heterozygous ($Aa$).

```mermaid
flowchart TD
    A["Individual with dominant phenotype<br/>(genotype unknown: AA or Aa?)"] --> B["Cross with known<br/>homozygous recessive (aa)"]
    B --> C{Observe offspring phenotypes}
    C -->|All offspring show dominant phenotype| D["Unknown parent genotype = AA"]
    C -->|~50% offspring show recessive phenotype| E["Unknown parent genotype = Aa"]
```

### Norm of Reaction (Genotype-Environment Interaction)

The **norm of reaction** describes the range of phenotypes that a single genotype can produce across different environmental conditions. This illustrates that phenotype is not solely determined by genotype.

**Example:** In *Himalayan* rabbits and Siamese cats, a temperature-sensitive allele produces an enzyme that is only active at cooler temperatures. The genotype is uniform across the body, but the phenotype (dark fur) appears only on cooler extremities (ears, nose, paws, tail), while warmer body regions remain light-colored, despite identical genotype throughout the organism.

**Example:** Hydrangea flower color is influenced by soil pH: the same genotype can produce blue flowers in acidic soil and pink flowers in alkaline soil, due to differential aluminum ion uptake.

**Example:** [Inference] Human height is a widely cited example of genotype-environment interaction in introductory genetics contexts, where genetic potential (genotype) interacts with nutritional and health factors during development (environment) to determine final adult height (phenotype).

### Penetrance and Expressivity

These two concepts further refine the genotype-phenotype relationship, particularly for dominant traits:

- **Penetrance:** The proportion of individuals with a given genotype who actually express the associated phenotype at all. Complete penetrance means 100% of individuals with the genotype show the phenotype; incomplete/reduced penetrance means some individuals carry the genotype without expressing the phenotype.
- **Expressivity:** The degree or severity to which a phenotype is expressed among individuals who do show it. Variable expressivity means the same genotype produces a range of phenotypic severity among different affected individuals.

**Example:** Polydactyly (extra digits) in humans is caused by a dominant allele with incomplete penetrance — some individuals carrying the allele do not develop extra digits at all, and among those who do, the number and location of extra digits varies (variable expressivity).

### Genotype-Phenotype Distinction Table

| Aspect | Genotype | Phenotype |
| --- | --- | --- |
| Definition | Genetic makeup (allele composition) | Observable trait/characteristic |
| Determined by | DNA sequence inherited from parents | Genotype + environmental factors + gene interactions |
| Visibility | Not directly observable without molecular testing | Directly observable |
| Notation example | $Bb$ | Brown eyes |
| Can be identical despite different phenotypes? | Yes, under environmental variation (norm of reaction) | N/A |
| Can be different despite identical phenotype? | Yes (e.g., $AA$ vs. $Aa$ under complete dominance) | N/A |

### Worked Example

A pea plant is tall (dominant phenotype, $T\_$). To determine whether its genotype is $TT$ or $Tt$, a test cross is performed against a known short plant ($tt$).

Results: Of 40 offspring, 21 are tall and 19 are short.

**Analysis:** The approximately 1:1 ratio of tall to short offspring indicates the parent plant's genotype is heterozygous ($Tt$), since a homozygous dominant ($TT$) parent would be expected to produce 100% tall offspring (40 tall : 0 short) with no short offspring appearing at all.

### Related Topics

- Dominance and Recessiveness
- Probability Rules in Genetics
- Pedigree Analysis
- Test Crosses and Genotype Determination
- Penetrance and Expressivity
- Gene-Environment Interaction and Norm of Reaction
- Punnett Squares and Predicting Genetic Crosses
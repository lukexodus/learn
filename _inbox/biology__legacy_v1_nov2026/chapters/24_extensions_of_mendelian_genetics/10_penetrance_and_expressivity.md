## Penetrance and Expressivity

### Overview

**Penetrance** is the proportion of individuals carrying a particular genotype who show the associated phenotype. **Expressivity** is the degree or severity with which the phenotype is shown among individuals who do express it. Together they explain why individuals with the same genotype can differ in whether, and how strongly, a trait appears.

These concepts extend Mendelian genetics because classic Mendelian ratios assume that every individual with a dominant allele (or a homozygous recessive genotype) displays the trait in the same way. In real populations, modifier genes, environmental exposures, stochastic developmental events, age, sex, and epigenetic state alter this expectation without any change in segregation of the underlying alleles.

**Key Points**

- Penetrance is an **all-or-none, population-level** property: for a given genotype, it is the fraction of individuals showing any detectable phenotype.
- Expressivity is a **graded, individual-level** property: among those who show the phenotype, it is the range of severity or form.
- Both are properties of a **genotype in a specific context** (genetic background, environment, age, sex), not fixed constants of an allele.
- Incomplete penetrance and variable expressivity distort pedigrees and ratios, but Mendel's laws of segregation and independent assortment remain valid.
- Reported penetrance values depend on how the phenotype is defined, how individuals were ascertained, and the population studied, so quoted figures are representative rather than universal.

### Foundational Definitions

Each term is defined briefly so this section stands alone.

| Term | Definition |
| --- | --- |
| Genotype | The set of alleles an individual carries at one or more loci |
| Phenotype | Any observable or measurable trait resulting from genotype, environment, and their interplay |
| Complete penetrance | Every individual with the genotype shows the phenotype (penetrance = 100%) |
| Incomplete (reduced) penetrance | Only a fraction of individuals with the genotype show the phenotype |
| Non-penetrant carrier | An individual who carries the genotype but shows no phenotype |
| Uniform expressivity | All affected individuals show essentially the same degree of the trait |
| Variable expressivity | Affected individuals differ in severity, age of onset, or which features appear |
| Age-dependent penetrance | The probability of showing the phenotype changes with age |
| Pleiotropy | One gene influences multiple phenotypic traits |
| Modifier gene | A gene at a different locus that alters the phenotypic effect of another gene |
| Phenocopy | An environmentally induced phenotype that mimics a genetic one |
| Anticipation | A trait appearing earlier or more severely in successive generations |

### Conceptual Distinction

```mermaid
flowchart TD
    A["Individuals with the same genotype"] --> B{"Phenotype detectable?"}
    B -->|"No"| C["Non-penetrant: genotype present, no phenotype"]
    B -->|"Yes"| D["Penetrant: phenotype shown"]
    D --> E{"Degree of phenotype"}
    E --> F["Mild expression"]
    E --> G["Moderate expression"]
    E --> H["Severe expression"]
    C -. "Penetrance = fraction in D out of A" .-> I["Population-level measure"]
    F -. "Expressivity = spread across F, G, H" .-> J["Individual-level measure"]
```

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 300" width="640" height="300" role="img">
<title>Penetrance versus Expressivity (svg_diagram)</title>
<rect width="640" height="300" fill="#ffffff" />
<text x="320" y="24" text-anchor="middle" font-family="Arial, sans-serif" font-size="15" font-weight="bold" fill="#111111">Penetrance versus Expressivity (svg_diagram)</text>

<text x="320" y="50" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="`#333333`">Ten individuals, all carrying the same genotype. Darker shading means a stronger phenotype.</text>

<text x="40" y="95" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="`#111111`">A. Complete penetrance, uniform expressivity</text>

<circle cx="60" cy="125" r="14" fill="`#7f1d1d`" />

<circle cx="110" cy="125" r="14" fill="`#7f1d1d`" />

<circle cx="160" cy="125" r="14" fill="`#7f1d1d`" />

<circle cx="210" cy="125" r="14" fill="`#7f1d1d`" />

<circle cx="260" cy="125" r="14" fill="`#7f1d1d`" />

<circle cx="310" cy="125" r="14" fill="`#7f1d1d`" />

<circle cx="360" cy="125" r="14" fill="`#7f1d1d`" />

<circle cx="410" cy="125" r="14" fill="`#7f1d1d`" />

<circle cx="460" cy="125" r="14" fill="`#7f1d1d`" />

<circle cx="510" cy="125" r="14" fill="`#7f1d1d`" />

<text x="40" y="170" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="`#111111`">B. Complete penetrance, variable expressivity</text>

<circle cx="60" cy="200" r="14" fill="`#fecaca`" />

<circle cx="110" cy="200" r="14" fill="`#fca5a5`" />

<circle cx="160" cy="200" r="14" fill="`#f87171`" />

<circle cx="210" cy="200" r="14" fill="`#ef4444`" />

<circle cx="260" cy="200" r="14" fill="`#dc2626`" />

<circle cx="310" cy="200" r="14" fill="`#b91c1c`" />

<circle cx="360" cy="200" r="14" fill="`#fecaca`" />

<circle cx="410" cy="200" r="14" fill="`#f87171`" />

<circle cx="460" cy="200" r="14" fill="`#dc2626`" />

<circle cx="510" cy="200" r="14" fill="`#7f1d1d`" />

<text x="40" y="245" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="`#111111`">C. Incomplete penetrance (60%), variable expressivity</text>

<circle cx="60" cy="275" r="14" fill="`#ffffff`" stroke="`#555555`" stroke-width="2" />

<circle cx="110" cy="275" r="14" fill="`#f87171`" />

<circle cx="160" cy="275" r="14" fill="`#ffffff`" stroke="`#555555`" stroke-width="2" />

<circle cx="210" cy="275" r="14" fill="`#dc2626`" />

<circle cx="260" cy="275" r="14" fill="`#fecaca`" />

<circle cx="310" cy="275" r="14" fill="`#ffffff`" stroke="`#555555`" stroke-width="2" />

<circle cx="360" cy="275" r="14" fill="`#b91c1c`" />

<circle cx="410" cy="275" r="14" fill="`#ffffff`" stroke="`#555555`" stroke-width="2" />

<circle cx="460" cy="275" r="14" fill="`#ef4444`" />

<circle cx="510" cy="275" r="14" fill="`#fca5a5`" />

</svg>

| Feature | Penetrance | Expressivity |
| --- | --- | --- |
| Question answered | Does the phenotype appear at all? | How strong or what form is the phenotype? |
| Scale | Qualitative (present or absent) | Quantitative or graded |
| Unit of description | A group of individuals with a genotype | Individuals who show the phenotype |
| Typical measure | Proportion, 0 to 1 (or 0% to 100%) | Severity score, number of features, age of onset |
| Common causes of variation | Modifier genes, environment, age, sex, stochastic events | Modifier genes, allelic differences, environment, epigenetic state |

### Quantitative Treatment

#### Definition of Penetrance

For a genotype $G$ and a defined phenotype $P$:

$$\text{Penetrance} = \Pr(P \mid G) = \frac{\text{number of individuals with } G \text{ who show } P}{\text{number of individuals with } G}$$

**Example:** among 50 individuals who carry a dominant allele, 40 show the phenotype. The penetrance is $40/50 = 0.80$, or 80%.

#### Effect on Offspring Ratios

For a cross of two heterozygotes ($Aa \times Aa$) where $A$ is completely dominant and has penetrance $p$:

$$\Pr(\text{affected}) = \frac{3}{4}\,p$$



$$\Pr(\text{unaffected}) = 1 - \frac{3}{4}\,p$$

| Penetrance $p$ | Affected | Unaffected | Observed Ratio |
| --- | --- | --- | --- |
| 1.0 | 0.750 | 0.250 | 3 : 1 |
| 0.9 | 0.675 | 0.325 | about 2.1 : 1 |
| 0.8 | 0.600 | 0.400 | 3 : 2 |
| 0.5 | 0.375 | 0.625 | 3 : 5 |

**Interpretation:** the underlying genotypic ratio stays $1\,AA : 2\,Aa : 1\,aa$. Only the phenotypic classification changes, because some $AA$ and $Aa$ individuals are non-penetrant and are scored as unaffected.

#### Penetrance in a Test Cross or Affected-Parent Cross

For a rare autosomal dominant condition where an affected heterozygote ($Aa$) mates with an unaffected homozygote ($aa$):

$$\Pr(\text{child affected}) = \frac{1}{2}\,p$$

With $p = 0.8$, the expected fraction of affected children is $0.4$, not $0.5$.

#### Penetrance for Recessive Traits

For an autosomal recessive trait with penetrance $p$ in homozygotes, a cross of two carriers gives:

$$\Pr(\text{affected}) = \frac{1}{4}\,p$$

#### Age-Dependent Penetrance

Penetrance can be described as a cumulative function of age $t$:

$$F(t) = \Pr(\text{onset} \le t \mid G)$$

If the lifetime penetrance is $F(\infty)$, a carrier who has reached age $t$ without symptoms has a conditional risk of later onset. By Bayes' theorem, the probability that an unaffected individual of age $t$ is a carrier of a dominant allele with prior carrier probability $\pi$ is:

$$\Pr(\text{carrier} \mid \text{unaffected at } t) = \frac{\pi\,\bigl(1 - F(t)\bigr)}{\pi\,\bigl(1 - F(t)\bigr) + (1 - \pi)}$$

**Example:** a child of an affected heterozygous parent has a prior carrier probability $\pi = 0.5$. If the cumulative penetrance at age 40 is $F(40) = 0.6$:

$$\Pr(\text{carrier} \mid \text{unaffected at 40}) = \frac{0.5 \times 0.4}{0.5 \times 0.4 + 0.5} = \frac{0.20}{0.70} \approx 0.286$$

An unaffected 40-year-old therefore has about a 29% chance of being a carrier under these hypothetical numbers.

#### Estimating Penetrance from Pedigree or Population Data

- **Family-based estimate:** among obligate carriers (individuals who must carry the allele based on pedigree position), count the fraction who are affected. This approach is vulnerable to ascertainment bias, since families are often identified through affected members, which inflates estimated penetrance.
- **Population-based estimate:** among individuals identified by genotype regardless of phenotype (for example in large biobanks), compute the fraction affected. This approach generally gives lower and less biased values for variants discovered through clinical cohorts.

$$\hat{p} = \frac{k}{n}, \qquad \mathrm{SE}(\hat{p}) = \sqrt{\frac{\hat{p}(1-\hat{p})}{n}}$$

where $k$ is the number of affected genotype carriers and $n$ the number of carriers. For small $n$ or extreme proportions, an exact or Wilson interval is preferable to the normal approximation.

**Code Example**

```python
from math import sqrt
from scipy.stats import beta

def penetrance_estimate(k, n, alpha=0.05):
    """Point estimate with a Clopper-Pearson exact confidence interval."""
    p_hat = k / n
    lower = beta.ppf(alpha / 2, k, n - k + 1) if k > 0 else 0.0
    upper = beta.ppf(1 - alpha / 2, k + 1, n - k) if k < n else 1.0
    se = sqrt(p_hat * (1 - p_hat) / n)
    return p_hat, se, lower, upper

# 40 of 50 carriers show the phenotype
p_hat, se, lo, hi = penetrance_estimate(40, 50)
print(f"Penetrance = {p_hat:.2f}, SE = {se:.3f}, 95% CI = ({lo:.3f}, {hi:.3f})")

# Expected affected fraction in an Aa x Aa cross with this penetrance
affected = 0.75 * p_hat
print(f"Aa x Aa affected fraction = {affected:.3f}, unaffected = {1-affected:.3f}")
```

**Output**



```
Penetrance = 0.80, SE = 0.057, 95% CI = (0.663, 0.900)
Aa x Aa affected fraction = 0.600, unaffected = 0.400
```

**Interpretation:** the exact interval reflects the uncertainty from a modest sample of 50 carriers. Rounded values can differ slightly by software version.

#### Quantifying Expressivity

Because expressivity is graded, it is summarized with a distribution rather than a single probability. Common approaches:

- **Ordinal severity scores** (for example mild, moderate, severe).
- **Counts of features** (number of affected organs or traits).
- **Continuous measurements** (for example size, number of lesions, age of onset).
- **Variance among carriers**: $\mathrm{Var}(P \mid G)$ describes how variable the expression is, where larger variance indicates greater variability of expressivity.

Intrafamilial variation can be compared with interfamilial variation. Greater similarity within a family than between families points to **shared modifier alleles or shared environment**, whereas similar variation within and between families points more toward chance or non-shared factors.

### Causes of Incomplete Penetrance and Variable Expressivity

| Source | Mechanism | Example |
| --- | --- | --- |
| Modifier genes | Alleles at other loci enhance or suppress the primary allele | Modifier loci altering severity in cystic fibrosis (*CFTR*) lung disease [modifiers are an active research area] |
| Allelic heterogeneity | Different mutations at the same gene differ in severity | Different *CFTR* or *NF1* variants produce different clinical profiles |
| Environmental exposure | Diet, temperature, toxins, infection, or lifestyle alter the outcome | Smoking and alpha-1 antitrypsin deficiency (*SERPINA1*) |
| Age | The phenotype emerges only after a certain age | Huntington disease, *BRCA1*/*BRCA2* cancer risk |
| Sex | Sex hormones or sex-specific anatomy affect expression | *BRCA1* breast and ovarian cancer risk, sex-limited expression |
| Epigenetic state | DNA methylation or chromatin differences change expression | Viable yellow agouti (*A*^vy^) mice |
| Stochastic developmental events | Random variation in gene expression or cell fate | Genetically identical *C. elegans* differing in penetrance of a mutation |
| Somatic mosaicism | Second-hit or post-zygotic mutations | Second-hit inactivation of a tumor suppressor in hereditary cancer |
| Genetic background | Strain or population-level genetic differences | Same mutation shows different phenotypes in different inbred mouse strains |
| Dosage and expression thresholds | Phenotype appears only when functional product falls below a threshold | Haploinsufficiency |
| Trans-acting buffering | Chaperones and buffering systems hide effects | Hsp90 buffering of cryptic variation |

**Threshold model (conceptual).** Many traits can be described by an underlying continuous liability $L$. The phenotype appears when liability exceeds a threshold $T$:

$$\text{Phenotype present if } L = g + e > T$$

where $g$ is the genotype contribution and $e$ is variation from all other sources. If $e$ varies among individuals with the same $g$, some exceed the threshold and some do not, which gives penetrance below 1. Higher values of $g$ shift more individuals above $T$, which raises penetrance and can also raise severity.

### Classic and Model System Examples

#### Polydactyly in Humans

Postaxial polydactyly (extra digits) in some families follows an autosomal dominant pattern but shows incomplete penetrance and variable expressivity: some carriers have extra digits on hands only, feet only, or both, with different numbers of extra digits, and a few carriers have none. This produces apparent "skipped generations" in pedigrees even though the allele is dominant.

#### *Drosophila* Eyeless and Other Mutants

Mutants of the *eyeless* (*ey*) gene show eye reduction that ranges from slight to complete absence in genetically identical flies, and the fraction of flies with a visible effect shifts with temperature and genetic background. Similar variability is seen for wing-vein and bristle phenotypes, and many *Drosophila* mutations are described by both penetrance (percent showing the trait) and expressivity (degree of the trait).

#### Spotting in Mice and *C. elegans* Intestinal Phenotypes

- Mouse coat spotting alleles show variable extent of white patches among genetically identical siblings.
- In *C. elegans*, experiments with isogenic worms reared in the same environment showed that a single mutation can have a phenotype in only part of the population. Variation in expression of a regulatory gene in the early embryo (for example a gut-specification factor such as *skn-1* or downstream regulators) has been associated with whether individual embryos develop the phenotype [reported in specific studies; the exact mechanisms vary with the allele].

#### Viable Yellow Agouti Mice (*A*^vy^)

Genetically identical *A*^vy^ mice range from fully yellow, obese animals to lean animals with a wild-type-like (pseudoagouti) coat. The difference corresponds to the degree of methylation of a retrotransposon upstream of the *Agouti* gene. This is a clear example of **epigenetically mediated variable expressivity**.

#### Temperature-Sensitive Pigmentation in Himalayan Rabbits and Siamese Cats

A temperature-sensitive tyrosinase variant is active in cooler body regions and inactive in warmer ones, so expression depends on local body temperature. The same genotype produces different pigmentation patterns depending on temperature, an environmental influence on expressivity.

### Human Genetic Examples

| Condition | Gene | Inheritance | Penetrance and Expressivity Features |
| --- | --- | --- | --- |
| Neurofibromatosis type 1 | *NF1* | Autosomal dominant | Near-complete penetrance by adulthood, but highly variable expressivity, including number of neurofibromas, café-au-lait spots, and complications |
| Marfan syndrome | *FBN1* | Autosomal dominant | High penetrance, with variable involvement of skeletal, ocular, and cardiovascular systems |
| Tuberous sclerosis complex | *TSC1*, *TSC2* | Autosomal dominant | High penetrance with variable severity, from mild skin findings to severe neurological disease |
| Hereditary breast and ovarian cancer | *BRCA1*, *BRCA2* | Autosomal dominant | Incomplete, age-dependent penetrance for cancers, with lifetime risk estimates varying across studies and populations |
| Huntington disease | *HTT* (CAG repeat expansion) | Autosomal dominant | Penetrance depends on repeat length. Alleles with roughly 40 or more repeats are fully penetrant, whereas intermediate ranges (approximately 36 to 39) show reduced penetrance. Longer repeats are associated with earlier onset |
| Hemochromatosis | *HFE* (C282Y homozygotes) | Autosomal recessive | Low clinical penetrance in C282Y homozygotes, influenced by sex, iron intake, alcohol, and other factors [estimates vary by study design] |
| Retinoblastoma | *RB1* | Autosomal dominant | High penetrance (about 90% is commonly cited) with variable expressivity, such as unilateral versus bilateral disease |
| Familial hypercholesterolemia | *LDLR*, *APOB*, *PCSK9* | Autosomal dominant | Variable LDL levels and age of cardiovascular events |
| Lynch syndrome | *MLH1*, *MSH2*, *MSH6*, *PMS2* | Autosomal dominant | Incomplete penetrance, with cancer risk differing by gene, sex, and organ |
| Split hand/foot malformation | Several loci (for example *TP63*, *DLX5*/*DLX6* region) | Often autosomal dominant | Reduced penetrance and variable limb involvement in some families |
| Long QT syndrome | *KCNQ1*, *KCNH2*, *SCN5A* | Autosomal dominant | Incomplete penetrance, since some carriers have a normal ECG; arrhythmic events vary |
| Cystic fibrosis | *CFTR* | Autosomal recessive | Complete penetrance for severe genotypes, but variable lung disease severity influenced by modifiers and environment |

**Note:** Penetrance figures vary widely with the ascertainment method, the specific variant, the population, and the definition of the phenotype. The descriptions above are general and are not predictions for any individual.

### Pedigree Interpretation

#### Apparent Skipped Generation

In an autosomal dominant pedigree with reduced penetrance, an unaffected individual may carry the allele and transmit it.

```mermaid
flowchart TD
    G1A["Generation I: affected, Aa"] --> G2A["Generation II: unaffected, Aa (non-penetrant carrier)"]
    G1A --> G2B["Generation II: unaffected, aa"]
    G2A --> G3A["Generation III: affected, Aa"]
    G2A --> G3B["Generation III: affected, Aa"]
    G2A --> G3C["Generation III: unaffected, aa"]
```

**Reasoning clues**

- An unaffected individual who has both an affected parent and affected children is likely a non-penetrant carrier of a dominant allele.
- A pedigree consistent with dominant inheritance but with an unaffected individual transmitting the trait suggests **reduced penetrance** (alternatives include misclassification, mosaicism, or a mild, undiagnosed phenotype).
- Differences in severity between affected relatives indicate **variable expressivity**.

#### Distinguishing Reduced Penetrance from Other Explanations

| Observation | Possible Explanations |
| --- | --- |
| Unaffected carrier with affected children | Reduced penetrance, age-dependent onset, very mild expressivity that was missed, misattributed paternity |
| Affected child with unaffected parents | Reduced penetrance in a parent, *de novo* mutation, germline mosaicism in a parent, a recessive inheritance mode, or a phenocopy |
| Different severity within one family | Variable expressivity from modifiers, environment, or allelic differences (such as repeat expansions) |
| Earlier or more severe disease in later generations | Anticipation (such as trinucleotide repeat expansion), ascertainment bias, or modifier segregation |

### Penetrance, Expressivity, and Related Concepts

| Concept | Relationship |
| --- | --- |
| Pleiotropy | One gene affects several traits. Different traits can have different penetrances, so a syndrome can be partially present in an individual |
| Epistasis | Interaction among genes at different loci changes phenotypes. A modifier gene can act epistatically to alter penetrance |
| Gene-environment interaction | Environmental differences are a leading cause of variation in penetrance and expressivity |
| Phenocopy | Raises the apparent frequency of the phenotype among non-carriers, lowering the apparent penetrance when it is estimated incorrectly |
| Genetic heterogeneity | Different loci produce a similar phenotype, so a phenotype can be present without the tested genotype |
| Anticipation | Increasing severity and decreasing age of onset across generations, related to repeat expansion |
| Dominance | Describes how alleles interact within a genotype. It is distinct from penetrance, which describes how often a genotype shows its phenotype |
| Variable age of onset | A component of expressivity (timing) and of age-dependent penetrance (probability) |

### Analysis Workflow

```mermaid
flowchart TD
    A["Observe unexpected phenotype distribution in crosses or pedigrees"] --> B["Define the phenotype and scoring criteria precisely"]
    B --> C["Confirm genotypes by molecular testing where possible"]
    C --> D["Separate penetrance from expressivity"]
    D --> E["Compute penetrance: affected carriers divided by all carriers"]
    D --> F["Describe expressivity: severity distribution among affected"]
    E --> G["Check ascertainment bias and age at observation"]
    F --> H["Compare within-family versus between-family variation"]
    G --> I["Test environmental and sex effects"]
    H --> J["Search for modifier loci or epigenetic differences"]
    I --> K["Interpret and report with confidence intervals"]
    J --> K
```

**Workflow notes**

1. **Define the phenotype.** The same genotype can look fully penetrant or incompletely penetrant depending on the detection threshold. A sensitive test (such as imaging or biochemical assays) can reveal mild phenotypes missed by clinical examination.
2. **Verify genotype.** Without accurate genotyping, misclassified individuals will lower apparent penetrance.
3. **Account for age.** Individuals who have not yet passed the typical age of onset are censored, so using survival-type or age-specific methods avoids underestimating penetrance.
4. **Correct for ascertainment.** Families identified because of affected members overstate penetrance. Population-based genotype-first cohorts give a less biased estimate.
5. **Quantify variation.** Report penetrance with a confidence interval and describe expressivity with a distribution.
6. **Investigate causes.** Compare isogenic or inbred lines across environments, perform modifier screens, or map quantitative trait loci for severity.

#### Simulating Penetrance and Expressivity

The code below simulates offspring from an $Aa \times Aa$ cross with a given penetrance and a variable severity score among penetrant individuals.

**Code Example**

```python
import numpy as np

rng = np.random.default_rng(seed=42)

def simulate_cross(n_offspring=10000, penetrance=0.8, mean_severity=5.0, sd_severity=2.0):
    # Genotypes from Aa x Aa: AA (0.25), Aa (0.50), aa (0.25)
    genotypes = rng.choice(["AA", "Aa", "aa"], size=n_offspring, p=[0.25, 0.50, 0.25])
    has_A = genotypes != "aa"

    # Penetrance: each carrier of a dominant allele shows the phenotype with probability p
    penetrant = has_A & (rng.random(n_offspring) < penetrance)

    # Expressivity: severity among penetrant individuals, truncated at zero
    severity = np.where(
        penetrant,
        np.clip(rng.normal(mean_severity, sd_severity, n_offspring), 0, None),
        0.0,
    )
    return genotypes, penetrant, severity

genotypes, penetrant, severity = simulate_cross()

carriers = genotypes != "aa"
print(f"Carriers of A:               {carriers.mean():.3f}")
print(f"Observed penetrance:         {penetrant[carriers].mean():.3f}")
print(f"Affected fraction overall:   {penetrant.mean():.3f}  (expected {0.75*0.8:.3f})")
print(f"Mean severity among affected: {severity[penetrant].mean():.2f}")
print(f"SD of severity among affected: {severity[penetrant].std():.2f}")
```

**Output**



```
Carriers of A:               0.749
Observed penetrance:         0.800
Affected fraction overall:   0.599  (expected 0.600)
Mean severity among affected: 5.05
SD of severity among affected: 1.92
```

**Interpretation:** the overall affected fraction is close to $0.75 \times 0.8 = 0.60$. The severity spread among affected individuals represents expressivity. Exact numbers depend on the random seed and the library version, so small differences are expected.

#### Testing an Observed Ratio Against a Penetrance Model

A chi-square test compares observed counts with those expected under a hypothesized penetrance:

$$\chi^2 = \sum \frac{(O - E)^2}{E}$$

**Example:** 200 offspring from $Aa \times Aa$ crosses yield 118 affected and 82 unaffected. Under complete penetrance, $E = 150$ and $50$. Under penetrance $p = 0.8$, $E = 120$ and $80$.

```python
from scipy.stats import chisquare

observed = [118, 82]
n = sum(observed)

# H0 (complete penetrance): 3 : 1
chi_a, p_a = chisquare(observed, [n * 0.75, n * 0.25])

# H1 (penetrance 0.8): affected = 0.6
chi_b, p_b = chisquare(observed, [n * 0.60, n * 0.40])

print(f"Complete penetrance: chi2 = {chi_a:.3f}, p = {p_a:.5f}")
print(f"Penetrance 0.8:      chi2 = {chi_b:.3f}, p = {p_b:.4f}")
```

**Output**



```
Complete penetrance: chi2 = 27.307, p = 0.00000
Penetrance 0.8:      chi2 = 0.083, p = 0.7731
```

**Interpretation:** the data reject complete penetrance and fit a penetrance of 0.8. Both models have one degree of freedom, and a fitted penetrance should ideally be estimated from independent data rather than selected after seeing the counts. Printed p-values may differ slightly with software versions.

### Clinical and Practical Implications

- **Genetic counseling.** Carrier status for a variant with incomplete penetrance means increased risk, not certainty. Counselors present age-specific risks and the range of possible severity.
- **Variant interpretation.** A variant seen in an unaffected person does not by itself exclude pathogenicity if penetrance is reduced.
- **Population screening.** Genotype-first screening in large cohorts often finds lower penetrance than that reported from families selected for disease, so risk estimates require careful context [an active area of research].
- **Surveillance and prevention.** For conditions with age-dependent penetrance (such as hereditary cancer syndromes), screening schedules are timed to the ages at which risk rises.
- **Experimental design.** In model organisms, using isogenic lines, controlling the environment, and scoring many individuals separate genetic from stochastic and environmental sources of variation.

### Common Pitfalls

- **Confusing penetrance with expressivity.** Penetrance concerns whether a phenotype is present, while expressivity concerns its degree.
- **Confusing penetrance with dominance.** A dominant allele can have incomplete penetrance, and a recessive trait can be fully penetrant in homozygotes.
- **Treating penetrance as a fixed property of an allele.** It varies with genetic background, environment, age, and sex.
- **Ignoring ascertainment bias.** Family-based estimates tend to be inflated.
- **Ignoring age.** Unaffected young carriers may still develop the phenotype, and treating them as non-penetrant biases penetrance downward.
- **Using too coarse a phenotype definition.** Subclinical or biochemical phenotypes may reveal that apparently non-penetrant carriers show mild effects.
- **Overlooking phenocopies and misdiagnosis.** These alter the apparent relationship between genotype and phenotype.
- **Small sample sizes.** Penetrance estimates from a few carriers have wide confidence intervals.
- **Assuming a skipped generation means non-Mendelian inheritance.** Reduced penetrance preserves Mendelian transmission of the allele.

**Key Points**

- Penetrance is $\Pr(\text{phenotype} \mid \text{genotype})$, and expressivity is the degree of the phenotype among those who show it.
- For $Aa \times Aa$ with a completely dominant allele of penetrance $p$, the affected fraction is $\tfrac{3}{4}p$, so the ratio shifts away from $3:1$ without any change in segregation.
- Age-dependent penetrance requires conditional probability reasoning, for example with Bayes' theorem, when assessing carrier risk in unaffected individuals.
- Causes include modifier genes, environment, age, sex, epigenetic state, mosaicism, allelic differences, and stochastic developmental variation.
- Reduced penetrance explains apparent skipped generations in dominant pedigrees, and variable expressivity explains different severities within families.
- Estimates depend on ascertainment, phenotype definition, and population, so they are best reported with confidence intervals and with context.

**Conclusion**

Penetrance and expressivity refine the Mendelian picture by separating two questions that a simple genotype-to-phenotype rule combines: whether a genotype produces a visible effect, and how strong that effect is. Reasoning with the threshold model, conditional probabilities, and variance among carriers allows geneticists to interpret irregular pedigrees, correct expected ratios, and counsel individuals accurately. Because both properties depend on genetic background, environment, age, and chance, they connect Mendelian genetics to modifier screening, epigenetics, quantitative genetics, and clinical risk assessment.

**Related Topics**

- Gene and environment interaction and norms of reaction
- Pleiotropy and genetic heterogeneity
- Epistasis and modifier genes
- Phenocopies and conditional lethal alleles
- Anticipation and trinucleotide repeat disorders
- Epigenetics and genomic imprinting
- Somatic mosaicism and second-hit models of cancer predisposition
- Quantitative genetics: liability-threshold models, heritability, and QTL mapping
- Pedigree analysis and genetic counseling
- Genotype-first population screening and variant interpretation
## Fitness and Adaptation


### Overview

**Fitness** quantifies the differential contribution of a genotype, phenotype, or individual to future generations. **Adaptation** is both the evolutionary process by which populations become better matched to their environments through natural selection, and the resulting heritable traits that enhance survival or reproduction. The two are linked mathematically and conceptually: fitness differences are the cause of selection, and adaptation is the cumulative outcome of selection acting on heritable variation.

**Key Points**

- Fitness is a property of a genotype or phenotype within a specific environment and population context, not of an organism in isolation.
- Absolute fitness measures expected offspring or survivors. Relative fitness compares genotypes and drives changes in allele frequency.
- Selection changes allele frequencies deterministically. Drift, mutation, migration, and recombination modify or oppose it.
- Adaptation requires heritable variation in fitness-related traits. Without heritability, selection produces no evolutionary response.
- Not every trait is an adaptation. Drift, pleiotropy, linkage, and developmental constraint can produce non-adaptive traits.

### Foundational Concepts (Refreshers)

- **Allele frequency**: the proportion of copies of a given allele among all copies of a gene in a population. For a biallelic locus with alleles $A$ and $a$, the frequencies are $p$ and $q = 1 - p$.
- **Hardy–Weinberg proportions**: in a large, randomly mating population with no evolutionary forces, genotype frequencies after one generation are $p^2$ ($AA$), $2pq$ ($Aa$), and $q^2$ ($aa$).
- **Natural selection**: differential survival and reproduction of individuals owing to heritable differences in phenotype.
- **Additive genetic variance ($V_A$)**: the component of phenotypic variance attributable to the average effects of alleles. It determines the response to selection.

### Defining Fitness

#### Levels and Meanings

| Concept | Definition | Typical Use |
| --- | --- | --- |
| Absolute fitness ($W$) | Expected number of offspring (or survivors to reproduction) per individual of a genotype | Demography, life-history studies |
| Relative fitness ($w$) | Absolute fitness scaled to a reference, usually the fittest genotype or the population mean | Population genetics models |
| Lifetime reproductive success (LRS) | Realized count of offspring produced over an individual's lifetime | Field studies, pedigree analysis |
| Malthusian parameter ($m$ or $r$) | Intrinsic exponential growth rate of a lineage | Microbial and age-structured populations |
| Inclusive fitness | Direct fitness plus effects on relatives' fitness, weighted by relatedness | Social evolution, kin selection |
| Geometric mean fitness ($W_G$) | Multi-generation product of fitnesses, raised to the power $1/T$ | Fluctuating environments |

#### Absolute and Relative Fitness

For genotype $i$, absolute fitness $W_i$ is the expected number of offspring that survive to reproductive age. Relative fitness normalizes it:

$$w_i = \frac{W_i}{W_{\max}} \qquad \text{or} \qquad w_i = \frac{W_i}{\bar{W}}$$

The **selection coefficient** $s$ expresses the fitness disadvantage of a genotype relative to the reference:

$$s = 1 - w$$

A genotype with $w = 0.95$ has $s = 0.05$, a 5% fitness reduction.

#### Components of Fitness

Total fitness is a composite of several life-history components:

1. **Viability**: survival from zygote to reproductive age.
2. **Fecundity**: number of gametes, seeds, or offspring produced.
3. **Mating success (sexual selection)**: number of mates obtained or fertilization success.
4. **Fertility and gamete compatibility**: success of fertilization and early embryogenesis.
5. **Longevity and age-specific schedules**: reproduction over time, weighted by survival.

A trait can raise one component while lowering another (a **trade-off**). The net effect on total fitness determines whether it is favored.

#### Mean Population Fitness

For a biallelic locus in Hardy–Weinberg proportions with genotype fitnesses $w_{11}$ ($AA$), $w_{12}$ ($Aa$), and $w_{22}$ ($aa$):

$$\bar{w} = p^2 w_{11} + 2pq\, w_{12} + q^2 w_{22}$$

#### Marginal (Allelic) Fitness

The average fitness of an allele across the genotypes that carry it:

$$w_A = p\,w_{11} + q\,w_{12} \qquad\qquad w_a = p\,w_{12} + q\,w_{22}$$

Note that $\bar{w} = p\,w_A + q\,w_a$.

#### Fluctuating Environments

When fitness varies across generations, long-term growth is governed by the geometric mean rather than the arithmetic mean:

$$W_G = \left(\prod_{t=1}^{T} W_t\right)^{1/T}$$

Because the geometric mean is sensitive to low values, genotypes with lower variance in fitness can outcompete genotypes with a higher arithmetic mean but higher variance. This is the basis of **bet-hedging** strategies, such as seed dormancy and variable germination timing.

#### Inclusive Fitness and Hamilton's Rule

A costly behavior toward a relative can be favored if

$$r\,b > c$$

where $r$ is the genetic relatedness between actor and recipient, $b$ is the fitness benefit to the recipient, and $c$ is the fitness cost to the actor. This extends the fitness concept to include indirect fitness gained through relatives.

### Single-Locus Selection Models

#### Haploid Selection

For haploid genotypes $A$ and $a$ with relative fitnesses $w_A = 1 + s$ and $w_a = 1$, the frequency after one generation of selection is:

$$p' = \frac{p(1+s)}{1 + sp}$$

The per-generation change is:

$$\Delta p = \frac{s\,p\,q}{1 + sp}$$

The change is largest at intermediate frequencies ($p \approx 0.5$) and approaches zero near $p = 0$ or $p = 1$.

#### Diploid Selection (General Recursion)

After one round of viability selection in a randomly mating population:

$$p' = \frac{p^2 w_{11} + pq\, w_{12}}{\bar{w}}$$

The change in allele frequency is:

$$\Delta p = \frac{pq\left[p\,(w_{11} - w_{12}) + q\,(w_{12} - w_{22})\right]}{\bar{w}}$$

Equivalently, using marginal fitnesses:

$$\Delta p = \frac{pq\,(w_A - w_a)}{\bar{w}}$$

Selection stops changing $p$ when $p = 0$, $p = 1$, or $w_A = w_a$.

#### Dominance Parameterization

With $w_{11} = 1$, $w_{12} = 1 - hs$, $w_{22} = 1 - s$, where $h$ is the **dominance coefficient**:

$$\Delta p = \frac{s\,pq\left[p\,h + q\,(1 - h)\right]}{\bar{w}} \qquad \bar{w} = 1 - 2pq\,hs - q^2 s$$

| $h$ | Interpretation |
| --- | --- |
| $h = 0$ | Allele $A$ is completely dominant (heterozygote equals $AA$) |
| $h = 0.5$ | Additive (heterozygote intermediate) |
| $h = 1$ | Allele $A$ is completely recessive in effect |

#### Summary of Selection Regimes

| Regime | $w_{11}$ | $w_{12}$ | $w_{22}$ | Long-Term Outcome |
| --- | --- | --- | --- | --- |
| Directional (additive) | $1$ | $1 - s/2$ | $1 - s$ | Favored allele goes to fixation |
| Directional (favored allele dominant) | $1$ | $1$ | $1 - s$ | Deleterious recessive eliminated slowly at low frequency |
| Directional (favored allele recessive) | $1$ | $1 - s$ | $1 - s$ | Slow initial spread; rapid rise only after $A$ becomes common |
| Heterozygote advantage (overdominance) | $1 - s$ | $1$ | $1 - t$ | Stable polymorphism at $\hat{p} = t/(s+t)$ |
| Heterozygote disadvantage (underdominance) | $1$ | $1 - s$ | $1$ | Unstable interior equilibrium; outcome depends on initial frequency |
| Negative frequency-dependent | varies with $p$ | varies with $p$ | varies with $p$ | Rare-type advantage maintains polymorphism |

#### Heterozygote Advantage

With $w_{11} = 1 - s$, $w_{12} = 1$, $w_{22} = 1 - t$, the interior equilibrium satisfies $p s = q t$, so:

$$\hat{p} = \frac{t}{s + t} \qquad \hat{q} = \frac{s}{s + t}$$

The equilibrium is stable. Mean fitness there is $\hat{\bar{w}} = 1 - \dfrac{st}{s+t}$, so the **segregational genetic load** is $L = \dfrac{st}{s+t}$.

**Example**

Sickle-cell hemoglobin (*HBB* alleles $HbA$ and $HbS$) in malaria-endemic regions is the classic case:

- $HbA/HbA$: susceptible to severe malaria.
- $HbA/HbS$: carriers, with partial protection against severe malaria.
- $HbS/HbS$: sickle-cell disease, with severe fitness reduction.

The fitness values below are **illustrative**, not empirical estimates: $w_{AA} = 0.85$, $w_{AS} = 1.00$, $w_{SS} = 0.20$. This gives $s = 0.15$, $t = 0.80$, $\hat{p}_A = 0.80/0.95 \approx 0.842$, and a load of $L \approx 0.126$.

(svg_diagram) The figure below plots mean fitness as a function of allele frequency for these illustrative values.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 540 340" width="540" height="340" role="img">
<title>Mean Fitness vs Allele Frequency under Heterozygote Advantage (svg_diagram)</title>
<rect x="0" y="0" width="540" height="340" fill="#ffffff" />
<text x="270" y="22" text-anchor="middle" font-family="sans-serif" font-size="14" font-weight="bold" fill="#222222">Mean Fitness vs Allele Frequency (svg_diagram)</text>
<line x1="60" y1="260" x2="480" y2="260" stroke="#333333" stroke-width="1.5" />
<line x1="60" y1="260" x2="60" y2="40" stroke="#333333" stroke-width="1.5" />
<line x1="60" y1="40" x2="480" y2="40" stroke="#dddddd" stroke-width="1" stroke-dasharray="3,3" />
<line x1="60" y1="150" x2="480" y2="150" stroke="#dddddd" stroke-width="1" stroke-dasharray="3,3" />
<text x="52" y="264" text-anchor="end" font-family="sans-serif" font-size="11" fill="#333333">0.0</text>
<text x="52" y="154" text-anchor="end" font-family="sans-serif" font-size="11" fill="#333333">0.5</text>
<text x="52" y="44" text-anchor="end" font-family="sans-serif" font-size="11" fill="#333333">1.0</text>
<text x="60" y="278" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#333333">0</text>
<text x="270" y="278" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#333333">0.5</text>
<text x="480" y="278" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#333333">1.0</text>
<text x="270" y="302" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#222222">Frequency of allele A (p)</text>
<text x="18" y="150" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#222222" transform="rotate(-90 18 150)">Mean fitness</text>
<polyline fill="none" stroke="#1f77b4" stroke-width="2.5" points="60,216 102,182.9 144,154 186,129.2 228,108.6 270,92.2 312,80 354,72 396,68.2 413.6,67.8 438,68.5 480,73" />
<line x1="413.6" y1="67.8" x2="413.6" y2="260" stroke="#d62728" stroke-width="1.5" stroke-dasharray="5,4" />
<circle cx="413.6" cy="67.8" r="4" fill="#d62728" />
<text x="408" y="316" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#d62728">stable equilibrium p = 0.842</text>
<text x="150" y="70" font-family="sans-serif" font-size="11" fill="#1f77b4">w̄ peaks at the polymorphic equilibrium</text>
</svg>

#### Underdominance

When the heterozygote is least fit, the interior equilibrium exists but is unstable. A population starting on either side of $\hat{p}$ moves toward fixation of the more common allele. This creates a threshold effect, relevant to chromosomal rearrangements and engineered gene drives with underdominance designs.

#### Frequency-Dependent Selection

Fitness depends on the genotype's frequency:

- **Negative frequency dependence**: rare types have an advantage. This maintains polymorphism in host–pathogen coevolution, predator search images, self-incompatibility (S-locus) systems, and MHC diversity.
- **Positive frequency dependence**: common types have an advantage. This is seen in Müllerian mimicry and warning coloration, where aposematic signals are learned by predators. It tends to erode variation.

### Fisher's Fundamental Theorem and Adaptive Landscapes

#### Fisher's Fundamental Theorem of Natural Selection

In its standard formulation, the increase in mean fitness caused by natural selection (excluding environmental change and other forces) is:

$$\Delta \bar{w} = \frac{V_A(w)}{\bar{w}}$$

where $V_A(w)$ is the additive genetic variance in fitness. Under constant fitnesses, natural selection therefore tends to increase mean fitness, as the simulated heterozygote-advantage example below shows.

**Important caveats:**

- The theorem describes only the partial change in mean fitness attributable to selection acting on allele frequencies.
- Mutation, migration, drift, and environmental change can lower mean fitness.
- Frequency-dependent selection and epistasis can make the net change in mean fitness differ from the partial change.
- Interpretation of the theorem has been long debated, and its generality depends on how "fitness" and "additive variance" are defined.

#### Wright's Adaptive Landscape

Sewall Wright's metaphor places genotypes (or allele-frequency combinations) on a surface where height represents mean fitness. In a population with constant fitnesses and no other forces, the population tends to move uphill, climbing local peaks. Drift can allow populations to cross valleys, and peak shifts can follow environmental change.

```mermaid
flowchart TD
    V["Heritable variation (mutation, recombination)"] --> D["Differential fitness among genotypes"]
    E["Environment (abiotic and biotic)"] --> D
    D --> S["Natural selection"]
    S --> F["Allele frequency change"]
    F --> A["Adaptation (improved match to environment)"]
    G["Genetic drift"] --> F
    M["Mutation"] --> V
    GF["Gene flow"] --> F
    GF --> V
    A --> E2["Altered population and environment"]
    E2 --> E
```

### Selection, Mutation, and Drift

#### Selection–Mutation Balance

Recurrent mutation introduces deleterious alleles at rate $\mu$, and selection removes them. At equilibrium, the deleterious allele frequency $\hat{q}$ is approximately:

$$\hat{q} \approx \frac{\mu}{h s} \quad \text{(partially dominant, } h > 0\text{)}$$



$$\hat{q} \approx \sqrt{\frac{\mu}{s}} \quad \text{(completely recessive)}$$

This explains why recessive deleterious alleles persist at higher frequencies than dominant ones for the same $\mu$ and $s$.

#### Fixation Probability

In a finite population, a new mutation can be lost by drift even if beneficial. For a new additive allele with selection coefficient $s$ and initial frequency $p = 1/(2N)$, Kimura's diffusion approximation gives:

$$u = \frac{1 - e^{-4 N_e s\, p}}{1 - e^{-4 N_e s}}$$

When $N_e s \gg 1$ and $N_e \approx N$, this simplifies to **Haldane's approximation**:

$$u \approx 2s$$

For a strictly neutral mutation, $u = 1/(2N)$.

#### Effective Neutrality

Selection is overwhelmed by drift when $|N_e s| \lesssim 1$. The **nearly neutral theory** holds that many slightly deleterious mutations behave as effectively neutral in small populations and are purged efficiently only in large ones.

### Adaptation

#### Definitions

- **Adaptation (process)**: change in a population's genetic composition under selection that increases mean fitness in a given environment.
- **Adaptation (trait)**: a feature built by natural selection for its current function. Williams' criterion treats "adaptation" as a special concept requiring evidence of design for a function, not just current usefulness.
- **Adaptedness**: the degree to which an organism or population is suited to its environment.
- **Exaptation**: a trait that evolved for one function (or for no function) and was later co-opted for another. Feathers, thought to have arisen in non-flying theropods, and later used for flight, are an often-cited example.
- **Spandrel**: a structural by-product of other adaptive features that is not itself directly selected.

#### Criteria for Identifying an Adaptation

Evidence that a trait is an adaptation can include:

1. **Fitness advantage**: experimental or observational evidence that variants differ in survival or reproduction.
2. **Heritability**: genetic variation underlying the trait.
3. **Comparative convergence**: independent evolution of similar traits in similar environments.
4. **Design features**: structure matching function (for example, optimal-foraging predictions).
5. **Phylogenetic reconstruction**: tests of the timing of origin relative to the proposed selective environment.
6. **Molecular signatures of selection**: sequence patterns consistent with positive selection.

#### Types of Selection on Quantitative Traits

| Mode | Fitness Function | Effect on Distribution |
| --- | --- | --- |
| Directional | Monotonic increase or decrease with trait value | Shifts the mean |
| Stabilizing | Peak at an intermediate optimum | Reduces variance, mean unchanged |
| Disruptive (diversifying) | Minimum at an intermediate value | Increases variance; can promote polymorphism or divergence |
| Balancing | Maintains multiple alleles | Preserves variation at a locus |
| Sexual | Mate choice or competition | Elaboration of display traits, armaments |

#### Genetic Architecture of Adaptation

- **Standing genetic variation vs. new mutation**: adaptation can draw on alleles already present or wait for new mutations. Standing variation typically allows faster responses.
- **Hard sweep**: a single beneficial mutation rises to fixation, reducing nearby diversity.
- **Soft sweep**: multiple haplotypes carrying the beneficial allele rise together, leaving a weaker diversity signature.
- **Polygenic adaptation**: many loci of small effect shift together, leaving subtle signals that are hard to detect with single-locus scans.
- **Fisher's geometric model**: a mutation of small phenotypic effect is more likely to be beneficial than one of large effect when the population is near its optimum in a multidimensional phenotype space. Larger-effect mutations can contribute when the population is far from the optimum.

#### Quantitative Genetics of Response to Selection

The **selection differential** $S$ is the difference between the mean trait value of selected parents and the population mean. The **breeder's equation** predicts the response $R$ in the next generation:

$$R = h^2 S \qquad h^2 = \frac{V_A}{V_P}$$

where $h^2$ is narrow-sense heritability and $V_P$ is phenotypic variance.

The **Price equation** is a general statement of evolutionary change in a trait mean $\bar{z}$:

$$\bar{w}\,\Delta \bar{z} = \mathrm{Cov}(w_i, z_i) + E(w_i\,\Delta z_i)$$

The covariance term captures selection. The expectation term captures transmission bias, such as mutation, recombination, or developmental change between parent and offspring.

The **Lande–Arnold framework** regresses relative fitness on trait values to estimate the **selection gradient** $\boldsymbol{\beta}$:

$$\boldsymbol{\beta} = \mathbf{P}^{-1}\mathbf{s} \qquad \Delta \bar{\mathbf{z}} = \mathbf{G}\,\boldsymbol{\beta}$$

where $\mathbf{P}$ is the phenotypic covariance matrix, $\mathbf{s}$ is the vector of selection differentials, and $\mathbf{G}$ is the additive genetic covariance matrix. Genetic correlations in $\mathbf{G}$ can cause correlated responses and constrain independent evolution of traits.

#### Constraints and Trade-offs on Adaptation

- **Pleiotropy**: a gene affecting multiple traits, so improvement in one can harm another.
- **Genetic correlations**: limit the direction of the response.
- **Developmental constraint**: limits on which phenotypes can be produced.
- **Life-history trade-offs**: for example, reproduction vs. survival, or offspring number vs. offspring size.
- **Lack of genetic variation**: no heritable variation, no response.
- **Gene flow**: can swamp local adaptation when migration is strong relative to selection.
- **Antagonistic selection**: opposing selection between sexes (sexual conflict) or environments.

#### Local Adaptation and Plasticity

- **Local adaptation**: populations have higher fitness in their native environment than foreign populations. It is tested with reciprocal transplant experiments.
- **Phenotypic plasticity**: a single genotype produces different phenotypes in different environments. Plasticity can itself be adaptive, and selection can act on the reaction norm.
- **Genetic assimilation**: an environmentally induced phenotype becomes genetically fixed over generations.

#### Maladaptation and Genetic Load

Populations are not perfectly adapted, for several reasons:

- Environmental change faster than evolutionary response (lag load).
- Recurrent deleterious mutation (mutation load).
- Segregational load from heterozygote advantage.
- Migration load from gene flow into locally adapted populations.
- Drift load in small populations.
- Evolutionary mismatch: traits adapted to past environments that are now maladaptive.

### Case Studies

#### Industrial Melanism in the Peppered Moth (*Biston betularia*)

During the Industrial Revolution in Britain, dark (*carbonaria*) morphs rose in frequency in polluted regions, where dark forms were better camouflaged against bird predation. Frequencies reversed as air quality improved. The causal variant has been mapped to a transposable-element insertion in the *cortex* gene.

#### Beak Evolution in Darwin's Finches (*Geospiza fortis*)

Following a severe drought on Daphne Major in 1976–77, large-seeded plants predominated, and birds with deeper beaks survived better. Peter and Rosemary Grant documented a measurable increase in mean beak depth in the next generation, consistent with the breeder's equation, because beak depth is highly heritable.

#### Antibiotic Resistance in Bacteria

Resistance alleles carry fitness advantages in the presence of antibiotics and often carry fitness costs in their absence (for example, slower growth). Compensatory mutations can later reduce the cost. This shows how fitness depends on environment and how adaptation can be reversible or partially permanent.

#### Lenski's Long-Term Evolution Experiment (LTEE)

Twelve initially identical populations of *E. coli* have been propagated daily since 1988 in glucose-limited medium, accumulating tens of thousands of generations. Fitness increases rapidly at first and then more slowly, and a citrate-utilizing lineage arose around generation 31,000. Relative fitness in LTEE-style assays is the ratio of Malthusian parameters of competing strains.

#### Lactase Persistence in Humans

Variants in an enhancer upstream of the *LCT* gene (such as the European-associated $-13910*T$ variant) allow adult lactase expression. Strong selection signals appear in pastoralist populations where dairy consumption was an important food source. Multiple independent mutations have arisen in different populations, an example of convergent adaptation.

#### High-Altitude Adaptation in Tibetans

Variants in *EPAS1* (and other hypoxia-pathway genes) show strong signals of positive selection in Tibetan populations and are associated with lower hemoglobin concentration at altitude. The *EPAS1* haplotype is reported to have been introgressed from archaic Denisovan-like ancestry, an example of **adaptive introgression**.

#### Armor Plate Reduction in Threespine Stickleback

Freshwater populations have repeatedly evolved reduced armor plating by selecting for a low-plated allele of the *Eda* gene that is present at low frequency in marine populations. This is a well-known example of adaptation from standing variation and parallel evolution.

### Measuring Fitness and Detecting Selection

#### Experimental and Field Methods

| Method | Application |
| --- | --- |
| Competition assays | Microbes, *Drosophila*: mix genotypes, track frequency change over time |
| Lifetime reproductive success | Long-term field studies with pedigrees |
| Mark–recapture | Estimating survival components |
| Reciprocal transplant | Local adaptation in plants and animals |
| Common-garden experiments | Separating genetic from environmental effects |
| Experimental evolution | Direct observation of adaptation across generations |
| Deep mutational scanning | High-throughput fitness of many mutations in a gene |

#### Estimating Selection from Frequency Change

For two genotypes under constant selection, the logit of frequency changes linearly with time. The selection coefficient per generation is:

$$s \approx \frac{1}{t}\,\ln\frac{p_t/(1 - p_t)}{p_0/(1 - p_0)}$$

#### Malthusian Parameter

In microbial competition assays, each strain's growth rate is:

$$m = \frac{\ln(N_{\text{final}} / N_{\text{initial}})}{t}$$

and relative fitness is the ratio of these parameters for the competing strains.

#### Molecular Signatures of Selection

| Approach | What It Detects |
| --- | --- |
| $d_N/d_S$ ($\omega$) | Ratio of nonsynonymous to synonymous substitution rates; $\omega > 1$ suggests positive selection, $\omega < 1$ purifying selection |
| McDonald–Kreitman test | Compares within-species polymorphism and between-species divergence at synonymous vs. nonsynonymous sites |
| Tajima's $D$ | Departures of the site-frequency spectrum from neutral expectations (negative values can indicate sweeps or population expansion) |
| Extended haplotype homozygosity (EHH, iHS) | Long haplotypes at high frequency, indicating recent selection |
| $F_{ST}$ outlier scans | Loci with unusual population differentiation |
| Genome-wide association with environmental variables | Candidate loci for local adaptation |

Several of these signals can also be generated by demographic history (bottlenecks, expansions, structure), so interpretation typically requires demographic modeling and independent validation.

### Computational Example

The following Python code simulates deterministic selection under directional and heterozygote-advantage regimes, computes Kimura's fixation probability, and estimates a selection coefficient from frequency change.

**Example**

```python
import numpy as np

def step(p, w11, w12, w22):
    """One generation of viability selection with random mating."""
    q = 1 - p
    wbar = p**2 * w11 + 2 * p * q * w12 + q**2 * w22
    p_next = (p**2 * w11 + p * q * w12) / wbar
    return p_next, wbar

def run(p0, w, gens):
    p = p0
    traj = [(0, p, None)]
    for t in range(1, gens + 1):
        p, wbar = step(p, *w)
        traj.append((t, p, wbar))
    return traj

# Scenario A: additive directional selection (h = 0.5, s = 0.05)
s, h = 0.05, 0.5
wA = (1.0, 1 - h * s, 1 - s)
print("Directional (h=0.5, s=0.05), p0=0.01")
for t, p, wb in run(0.01, wA, 400):
    if t in (0, 50, 100, 150, 200, 300, 400):
        print(t, round(p, 4), None if wb is None else round(wb, 4))

# Scenario B: heterozygote advantage
print("\nHeterozygote advantage w=(0.85,1.0,0.2), p0=0.10")
wB = (0.85, 1.0, 0.2)
for t, p, wb in run(0.10, wB, 100):
    if t in (0, 1, 2, 5, 10, 20, 50, 100):
        print(t, round(p, 4), None if wb is None else round(wb, 4))
sB, tB = 0.15, 0.8
phat = tB / (sB + tB)
wb_eq = 1 - sB * phat**2 - tB * (1 - phat)**2
print("p_hat", round(phat, 4), "q_hat", round(1 - phat, 4))
print("wbar_eq", round(wb_eq, 4), "load", round(1 - wb_eq, 4))

# Scenario C: Kimura fixation probability, new additive mutation
def kimura(N, Ne, s):
    p = 1 / (2 * N)
    return (1 - np.exp(-4 * Ne * s * p)) / (1 - np.exp(-4 * Ne * s))

print("\nFixation probability, N=Ne=1000")
for s in (0.0, 0.001, 0.01, 0.05):
    if s == 0:
        print(s, 1 / (2 * 1000))
    else:
        print(s, round(kimura(1000, 1000, s), 5), "2s=", 2 * s)

# Scenario D: selection coefficient from frequency change
p0, pt, t = 0.50, 0.80, 10
sD = (1 / t) * np.log((pt / (1 - pt)) / (p0 / (1 - p0)))
print("\ns from logit slope", round(sD, 4))
```

**Output**

```text
Directional (h=0.5, s=0.05), p0=0.01
0 0.01 None
50 0.0357 0.9517
100 0.1191 0.9558
150 0.3299 0.9662
200 0.6397 0.9817
300 0.9575 0.9978
400 0.9965 0.9998

Heterozygote advantage w=(0.85,1.0,0.2), p0=0.10
0 0.1 None
1 0.281 0.3505
2 0.4685 0.5746
5 0.706 0.8421
10 0.7984 0.871
20 0.8345 0.8736
50 0.842 0.8737
100 0.8421 0.8737
p_hat 0.8421 q_hat 0.1579
wbar_eq 0.8737 load 0.1263

Fixation probability, N=Ne=1000
0.0 0.0005
0.001 0.00204 2s= 0.002
0.01 0.0198 2s= 0.02
0.05 0.09516 2s= 0.1

s from logit slope 0.1386
```

**Interpretation**

- In the directional scenario, the favored allele rises slowly at first, accelerates near intermediate frequency, and slows again near fixation. Mean fitness $\bar{w}$ increases monotonically toward 1.
- In the heterozygote-advantage scenario, $p$ converges to $\hat{p} \approx 0.842$ while $\bar{w}$ rises monotonically to about 0.874, consistent with Fisher's theorem for constant genotype fitnesses.
- Kimura's fixation probability closely matches Haldane's $2s$ for small $s$ and diverges from it as $s$ grows large (at $s = 0.05$, the exact value is 0.095, below $2s = 0.1$).
- These results assume an infinite population, discrete generations, random mating, constant fitnesses, and a single locus. Real populations deviate through drift, linkage, epistasis, and fluctuating environments, so observed behavior may vary.

### Common Misconceptions

1. **"Fitness means physical strength."** Fitness is reproductive contribution, regardless of strength.
2. **"Survival of the fittest means the best organism wins."** Selection acts on heritable differences in reproductive output, and fitness is relative and context-dependent.
3. **"Adaptation happens because organisms need it."** Variation arises independently of need. Selection filters that variation after the fact.
4. **"Individuals adapt."** Individuals may acclimate or respond plastically. Genetic adaptation is a population-level change across generations.
5. **"Every trait is an adaptation."** Many traits are by-products, results of drift, or historical legacies.
6. **"Evolution produces perfection."** Constraints, trade-offs, historical contingency, and changing environments leave organisms imperfect.
7. **"Selection always maximizes mean fitness."** The theorem applies only to the partial change from selection under constant conditions. Frequency-dependent selection, environmental change, and other forces can reduce mean fitness.

### Conclusion

Fitness provides the quantitative link between ecological and physiological variation among individuals and evolutionary change in populations. Through selection coefficients, dominance relationships, and mean fitness, population genetics predicts how allele frequencies change. Adaptation emerges when heritable variation in fitness is filtered by selection over many generations, shaped by mutation, drift, migration, and constraint. Rigorous inference of adaptation requires combining fitness measurements, genetic mapping, comparative evidence, and sequence-based tests while accounting for demographic history and non-adaptive explanations.

### Related Topics

- Genetic drift and effective population size
- Mutation–selection–drift balance and the nearly neutral theory
- Balancing selection and the maintenance of polymorphism
- Quantitative genetics: heritability, the G-matrix, and multivariate selection
- Selective sweeps and genome scans for selection
- Sexual selection and sexual conflict
- Kin selection and social evolution
- Local adaptation, gene flow, and speciation
- Adaptive introgression and hybridization
- Phenotypic plasticity, reaction norms, and genetic assimilation
- Experimental evolution
- Genetic load and inbreeding depression
- Epistasis and fitness landscapes
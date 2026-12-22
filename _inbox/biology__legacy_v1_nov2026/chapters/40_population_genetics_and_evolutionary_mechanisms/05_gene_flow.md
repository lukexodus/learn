## Gene Flow


### Overview

**Gene flow** (also called **migration**) is the transfer of alleles from one population to another through the movement of individuals or gametes (for example, pollen or spores) followed by successful reproduction. It is one of the five principal evolutionary mechanisms, alongside mutation, natural selection, genetic drift, and nonrandom mating. Gene flow changes allele frequencies within populations, introduces variation that may be new to the recipient population, and counteracts the divergence caused by drift and local selection.

**Refresher (allele frequency)**: An allele frequency is the proportion of all gene copies at a locus in a population's gene pool that are a given allele. For a biallelic locus with alleles $A$ and $a$, the frequencies are $p$ and $q = 1 - p$.

**Refresher (genetic drift)**: Genetic drift is the random change in allele frequencies caused by chance sampling in a finite population. The variance of the per-generation change is $pq/(2N_e)$, where $N_e$ is the effective population size.

**Key Points**

- Gene flow requires both movement (dispersal) and successful reproduction in the new population. Movement without breeding does not produce gene flow.
- Gene flow makes populations more genetically similar to one another, whereas drift and local selection make them more different.
- The effect on a recipient population depends on the migration rate and on the difference in allele frequency between the donor and recipient populations.
- Gene flow can introduce new alleles faster than mutation, and it can spread beneficial alleles across a species.
- Gene flow can also swamp local adaptation, introduce maladaptive alleles, and (in hybridization) transfer genetic material between species.
- In a single generation, the effect is typically small unless the migration rate is high, but the cumulative effect over many generations is large.

### Mechanisms of Gene Flow

| Organism group | Vehicle of gene flow | Examples |
| --- | --- | --- |
| Animals | Dispersal of juveniles or adults, seasonal movement followed by breeding | Natal dispersal in mammals, birds, and fish; larval dispersal in marine invertebrates |
| Seed plants | Pollen dispersal and seed dispersal | Wind, insect, bird, or bat pollination; seeds dispersed by wind, water, or animals |
| Fungi and microbes | Spores, cell migration | Wind-borne spores; transfer of cells between habitats |
| Bacteria and archaea | Horizontal gene transfer (HGT) | Conjugation, transformation, and transduction, which move DNA between lineages that do not reproduce in the usual vertical sense |
| Humans | Migration and intermarriage among populations | Historical admixture among continental and regional groups |
| Between species | Hybridization and introgression | Neanderthal and Denisovan alleles in modern non-African human populations; gene exchange among *Heliconius* butterfly species |

**Refresher (horizontal gene transfer)**: Horizontal gene transfer is the movement of genetic material between organisms by means other than parent-to-offspring inheritance. It is a major source of variation in prokaryotes and is sometimes treated as a separate topic from gene flow among sexually reproducing populations.

**Refresher (introgression)**: Introgression is the incorporation of alleles from one species into the gene pool of another through hybridization followed by repeated backcrossing to one parental species.

### Visualizing Gene Flow

The diagram below is a schematic of allele movement between two populations. It is an illustration, not data.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 680 300" width="680" height="300" role="img">
<title>Gene Flow Between Two Populations (svg_diagram)</title>
<rect x="0" y="0" width="680" height="300" fill="#ffffff" stroke="#cccccc" />
<text x="20" y="26" font-family="sans-serif" font-size="16" font-weight="bold" fill="#222222">Gene Flow Between Two Populations (svg_diagram)</text>
<ellipse cx="150" cy="150" rx="110" ry="80" fill="#ebf4ff" stroke="#2b6cb0" stroke-width="2" />
<ellipse cx="530" cy="150" rx="110" ry="80" fill="#fffaf0" stroke="#dd6b20" stroke-width="2" />
<text x="150" y="70" font-family="sans-serif" font-size="13" fill="#222222" text-anchor="middle">Population 1: p1 = 0.80</text>
<text x="530" y="70" font-family="sans-serif" font-size="13" fill="#222222" text-anchor="middle">Population 2: p2 = 0.20</text>
<g>
<circle cx="100" cy="130" r="9" fill="#2b6cb0" /><circle cx="135" cy="125" r="9" fill="#2b6cb0" /><circle cx="170" cy="135" r="9" fill="#2b6cb0" /><circle cx="205" cy="130" r="9" fill="#2b6cb0" />
<circle cx="110" cy="165" r="9" fill="#2b6cb0" /><circle cx="145" cy="170" r="9" fill="#2b6cb0" /><circle cx="180" cy="165" r="9" fill="#2b6cb0" /><circle cx="215" cy="170" r="9" fill="#dd6b20" />
<circle cx="480" cy="130" r="9" fill="#dd6b20" /><circle cx="515" cy="125" r="9" fill="#dd6b20" /><circle cx="550" cy="135" r="9" fill="#dd6b20" /><circle cx="585" cy="130" r="9" fill="#2b6cb0" />
<circle cx="490" cy="165" r="9" fill="#dd6b20" /><circle cx="525" cy="170" r="9" fill="#dd6b20" /><circle cx="560" cy="165" r="9" fill="#dd6b20" /><circle cx="595" cy="170" r="9" fill="#dd6b20" />
</g>
<line x1="270" y1="130" x2="410" y2="130" stroke="#2b6cb0" stroke-width="3" />
<polygon points="410,122 428,130 410,138" fill="#2b6cb0" />
<line x1="410" y1="175" x2="270" y2="175" stroke="#dd6b20" stroke-width="3" />
<polygon points="270,167 252,175 270,183" fill="#dd6b20" />
<text x="340" y="115" font-family="sans-serif" font-size="12" fill="#222222" text-anchor="middle">migrants carry A</text>
<text x="340" y="198" font-family="sans-serif" font-size="12" fill="#222222" text-anchor="middle">migrants carry a</text>
<text x="340" y="262" font-family="sans-serif" font-size="12" fill="#444444" text-anchor="middle">Schematic only. Blue = allele A, orange = allele a. Exchange moves both populations toward a shared frequency.</text>
</svg>

### Quantitative Models

#### One-way migration (continent–island model)

Consider a recipient population (the island) that receives a fraction $m$ of its gene pool from migrants each generation. The migrants come from a large source population (the continent) with allele frequency $p_m$. Let $p_t$ be the island frequency in generation $t$.

$$p_{t+1} = (1 - m)\,p_t + m\,p_m$$

The change per generation is proportional to the difference between the source and recipient frequencies:

$$\Delta p = p_{t+1} - p_t = m\,(p_m - p_t)$$

Iterating the recursion gives the frequency after $t$ generations:

$$p_t = p_m + (p_0 - p_m)(1 - m)^{t}$$

The island frequency converges geometrically to $p_m$. The time for the difference $\lvert p_t - p_m \rvert$ to be halved is:

$$t_{1/2} = \frac{\ln 2}{-\ln(1 - m)} \approx \frac{0.693}{m} \quad (\text{small } m)$$

**Example**

An island population has $p_0 = 0.10$ for an allele, and the continent has $p_m = 0.60$. Each generation, $m = 0.05$ of the island gene pool is replaced by migrants.

| Generation $t$ | $p_t = 0.60 - 0.50(0.95)^t$ |
| --- | --- |
| 0 | 0.100 |
| 1 | 0.125 |
| 5 | 0.187 |
| 10 | 0.285 |
| 20 | 0.422 |
| 50 | 0.562 |

**Conclusion**: After 50 generations the island frequency is within about 0.04 of the continental value. The half-life of the initial difference is $\ln 2 / (-\ln 0.95) \approx 13.5$ generations.

#### Estimating the migration rate from allele frequencies

When the three frequencies are known (island before, island after, and source), the cumulative migration over $t$ generations can be estimated by rearranging the recursion:

$$(1 - m)^{t} = \frac{p_t - p_m}{p_0 - p_m} \;\Rightarrow\; m = 1 - \left(\frac{p_t - p_m}{p_0 - p_m}\right)^{1/t}$$

For admixed populations, the same logic gives an estimate of the proportion of ancestry contributed by a source population, called the **admixture proportion**.

**Example (admixture proportion)**

Let a hybrid population have frequency $p_H = 0.35$ at a marker with parental frequencies $p_1 = 0.80$ and $p_2 = 0.10$. If the hybrid population is a single-pulse mixture of the two parental groups, the fraction $M$ of ancestry from parental population 1 is:

$$M = \frac{p_H - p_2}{p_1 - p_2} = \frac{0.35 - 0.10}{0.80 - 0.10} \approx 0.357$$

**Conclusion**: About 36% of the hybrid gene pool derives from population 1. Using many markers and averaging reduces the error, and the method assumes the markers differ in frequency between parental groups and that drift and selection since admixture are negligible.

#### Two-way migration (island model)

In Wright's **island model**, a species is divided into many subpopulations of equal effective size $N_e$. Each generation, a fraction $m$ of each subpopulation's gene pool is replaced by migrants drawn from the whole set of subpopulations. At equilibrium between drift (which increases differentiation) and migration (which decreases it), the fixation index is:

$$F_{ST} \approx \frac{1}{1 + 4N_e m}$$

Rearranged, this gives the number of migrants per generation:

$$N_e m \approx \frac{1}{4}\left(\frac{1}{F_{ST}} - 1\right)$$

**Refresher (fixation index $F_{ST}$)**: $F_{ST}$ is the proportion of total genetic variance in a species that is attributable to differences among subpopulations. It ranges from 0 (no differentiation) to 1 (completely differentiated, with each subpopulation fixed for different alleles).

**Example**

Microsatellite data give $F_{ST} = 0.05$ among populations of a fish species.

$$N_e m \approx \frac{1}{4}\left(\frac{1}{0.05} - 1\right) = \frac{1}{4}(19) = 4.75$$

**Conclusion**: Roughly 4.75 effective migrants per generation maintain this level of differentiation, if the model's assumptions hold. Real populations rarely satisfy the island model's assumptions (equal sizes, equal migration among all pairs, equilibrium), so such estimates should be treated as approximate and are often poorly constrained [Inference].

**Key Points**

- The product $N_e m$ is the key quantity. A small subpopulation with a high migration rate and a large subpopulation with a low migration rate can have the same $N_e m$ and therefore similar differentiation.
- When $N_e m > 1$, gene flow is generally enough to prevent strong differentiation by drift alone. When $N_e m < 1$, drift tends to lead to substantial differentiation. The "one migrant per generation" rule of thumb is a heuristic that depends on the island model's assumptions.
- At $N_e m \gg 1$, populations behave nearly as a single panmictic unit.

#### Isolation by distance

When dispersal is limited, gene flow is strongest between nearby populations, so genetic differentiation increases with geographic distance. In Wright's and Malécot's models, the relationship is approximately:

- In one dimension: $\dfrac{F_{ST}}{1 - F_{ST}}$ increases linearly with geographic distance.
- In two dimensions: $\dfrac{F_{ST}}{1 - F_{ST}}$ increases linearly with the logarithm of geographic distance.

The slope is inversely related to the product of population density and the variance of dispersal distance. The **neighborhood size** is defined as:

$$N_b = 4\pi D \sigma^2$$

where $D$ is the effective population density and $\sigma^2$ is the variance of the parent–offspring dispersal distance along one axis (for a two-dimensional habitat). Individuals within a "neighborhood" of this size mate approximately at random.

**Example**: If $D = 5$ individuals per hectare and $\sigma = 20$ m $= 0.2$ hectare-side units, convert to common units first. With $\sigma = 20$ m and $D = 0.0005$ individuals per $\text{m}^2$:

$$N_b = 4\pi(0.0005)(20)^2 = 4\pi(0.0005)(400) = 4\pi(0.2) \approx 2.51$$

**Conclusion**: The neighborhood contains only about 2.5 effective individuals, so local drift and isolation by distance would be strong. [Illustrative values for demonstration, not measurements from a specific species.]

The **Mantel test** is the standard approach for testing the correlation between a genetic distance matrix and a geographic distance matrix. Because pairwise distances are not independent, its p-values rely on permutation, and it has known limitations when spatial autocorrelation or population structure are present.

#### Stepping-stone and other spatial models

| Model | Migration structure | Typical outcome |
| --- | --- | --- |
| Island model | Any subpopulation exchanges migrants with all others equally | Differentiation is the same among all pairs |
| Stepping-stone model | Migrants move only between adjacent subpopulations | Isolation by distance, with greater differentiation among distant populations |
| Continent–island | One-way flow from a large source to a small recipient | Recipient converges to source frequency |
| Source–sink | Source populations produce a surplus of dispersers that sustain sink populations | Sink genetics dominated by source alleles |
| Metapopulation | Subpopulations go extinct and are recolonized | Extinction and colonization generate additional drift (founder effects) among demes |

```mermaid
flowchart TD
    A["Dispersal of individuals or gametes"] --> B{"Successful reproduction in recipient population?"}
    B -->|"No"| C["No gene flow: movement without breeding"]
    B -->|"Yes"| D["Gene flow: migrant alleles enter recipient gene pool"]
    D --> E["Recipient allele frequency shifts toward the source: delta p = m (p_m - p)"]
    E --> F["Differentiation among populations decreases: Fst falls"]
    E --> G["Introduction of new alleles or haplotypes"]
    E --> H["Interaction with local selection"]
    H --> I["Beneficial alleles spread"]
    H --> J["Locally maladaptive alleles introduced, gene swamping"]
```

### Genetic Consequences

#### Homogenization among populations

Gene flow reduces differences in allele frequency among populations. At the extreme of high $N_em$, a collection of populations acts as a single gene pool. At low $N_em$, populations diverge by drift and local selection and can eventually become distinct species.

#### Increase of local variation

Because gene flow brings in alleles from elsewhere, it increases genetic variation *within* a recipient population, especially if it was small or inbred. It can also restore diversity lost during a bottleneck.

**Refresher (population bottleneck)**: A population bottleneck is a sharp, temporary reduction in population size that removes alleles by random sampling and reduces heterozygosity. Lost alleles are not restored by population growth alone.

#### Introduction of new alleles and adaptive introgression

Gene flow can deliver a new allele much faster than mutation. When the introduced allele is beneficial, selection can drive it to high frequency, which is termed **adaptive introgression**. Examples include:

| Example | Description |
| --- | --- |
| Altitude adaptation in Tibetans | A variant of the *EPAS1* gene, linked to hypoxia response, is thought to have been introduced from Denisovan-related ancestry (supported by genomic studies, although details are still researched) |
| Mimicry in *Heliconius* butterflies | Wing-pattern alleles shared among species through hybridization |
| Insecticide resistance in mosquitoes | Resistance alleles in *Anopheles* species spread across species boundaries |
| Herbicide or pesticide resistance in weeds and pests | Resistance alleles move among populations by pollen or dispersal |
| Coat color in snowshoe hares | A winter-brown allele introgressed from a related species supports camouflage in regions with less snow |

#### Gene swamping and local adaptation

When selection favors different alleles in different habitats, immigration from other habitats continually introduces the locally disfavored allele. For a locally deleterious allele maintained by migration against selection, the equilibrium frequency of a deleterious allele $q$ is approximately determined by balancing the influx and removal:

$$m\,(q_m - q) \approx s\,q \quad \text{(for rare, additive-selection-removed alleles, small } q\text{)} \;\Rightarrow\; q_{eq} \approx \frac{m\,q_m}{m + s}$$

where $s$ is the selection coefficient against the allele and $q_m$ is its frequency among migrants. This is a simplified approximation, and the exact result depends on dominance and on the model of selection.

**Example**

Let $m = 0.02$, $q_m = 0.50$, and $s = 0.10$.

$$q_{eq} \approx \frac{0.02 \times 0.50}{0.02 + 0.10} = \frac{0.01}{0.12} \approx 0.083$$

**Conclusion**: Even though selection acts against the allele at a 10% coefficient, migration maintains it at about 8% frequency in the recipient population. When $m$ is much larger than $s$, migration overwhelms selection, and local adaptation is prevented.

**Key Points**

- A rule of thumb for a **migration–selection balance**: local adaptation can be maintained when $s$ is larger than $m$. When $m$ greatly exceeds $s$, the population tends toward the migrant allele frequency (swamping).
- **Clines** (gradual geographic changes in allele frequency) can be maintained by a balance between migration and selection. The width of a cline is approximately $w \approx \sigma/\sqrt{s}$ for a simple model, where $\sigma$ is the root-mean-square dispersal distance per generation and $s$ is the selection coefficient. This is an approximation that depends on the model of selection.

#### Counteraction of drift

Gene flow stabilizes small populations against drift. Even a modest rate of gene flow per generation can limit differentiation and the loss of heterozygosity. This is the genetic basis of **genetic rescue**, where translocating a few unrelated individuals into an inbred population restores variation and raises fitness.

**Example (genetic rescue)**

The Florida panther population was small and inbred. In 1995, eight female Texas pumas were introduced. Subsequent monitoring reported increased heterozygosity, reduced frequency of some inbreeding-associated defects, and improved survival indicators. The outcome is widely cited, though the long-term interpretation involves multiple factors.

#### Outbreeding depression and hybrid incompatibility

When gene flow occurs between populations that are strongly differentiated, or that are adapted to different environments, offspring can have reduced fitness due to:

- disruption of locally adapted gene complexes;
- breakup of coadapted gene combinations (epistasis) across loci;
- chromosomal incompatibilities;
- Dobzhansky–Muller incompatibilities between alleles that evolved separately.

The risk is a consideration in conservation translocations. It generally rises with greater genetic and ecological distance between source and recipient, although the threshold varies by species.

### Gene Flow and Speciation

| Scenario | Effect of gene flow |
| --- | --- |
| Allopatric speciation | Gene flow is absent or low, allowing divergence by drift and selection |
| Parapatric speciation | Gene flow between adjacent populations opposes divergence, so speciation requires strong selection |
| Sympatric speciation | Gene flow is potentially maximal, so strong disruptive selection and assortative mating are needed |
| Reinforcement | When hybrids are unfit, selection favors prezygotic isolation, which reduces gene flow |
| Hybrid zones | Narrow zones where two populations meet and hybridize. Cline analysis infers selection and dispersal |
| Secondary contact | Previously isolated populations come together, which may fuse, form a stable hybrid zone, or complete speciation |

**Refresher (reproductive isolation)**: Reproductive isolation is the set of barriers (prezygotic and postzygotic) that prevent or reduce gene exchange between populations. Gene flow and reproductive isolation are inversely related.

**Key Points**

- Gene flow can slow or prevent divergence, but it does not always prevent speciation. Speciation with gene flow has been documented, for example with divergent selection on a few genomic regions while the remainder of the genome is homogenized.
- Genomic **islands of divergence** are regions of elevated differentiation around loci under selection or involved in incompatibility, surrounded by regions that are freely exchanged. The origin of these patterns is debated and can also involve linked selection, so the interpretation requires caution.

### Human Examples

| Population or case | Gene flow event | Genetic consequence |
| --- | --- | --- |
| Neanderthal introgression | Interbreeding between Neanderthals and ancestors of non-African modern humans, roughly 50,000 to 60,000 years ago (approximate) | Non-African human genomes contain about 1 to 2 percent Neanderthal-derived sequence, and some variants affect immunity, skin, and other traits |
| Denisovan introgression | Interbreeding with Denisovans in parts of Asia and Oceania | Higher Denisovan ancestry in Melanesian and some Asian populations. Some variants have been linked to adaptation, such as at high altitude |
| African American populations | Admixture of West African and European (and smaller Native American) ancestries over recent centuries | Individual ancestry proportions vary widely, with population-average estimates around 70–80% African ancestry in many US cohorts (approximate; varies by region and study) |
| Latin American populations | Admixture of European, Indigenous American, and African ancestries | Variable ancestry proportions across regions and individuals |
| Lactase persistence | Spread of lactase persistence variants with pastoralist populations | Geographic clines reflecting both migration and selection |
| Sickle-cell allele | Spread of $HbS$ by gene flow within and between regions where malaria selection maintained it | Distribution reflects both selection and migration |

Admixture proportions differ from person to person, and the figures above describe population averages with wide variation.

**Refresher (admixture)**: Admixture is the mixing of previously separated populations to form a new, genetically mixed population. Admixed individuals carry chromosome segments inherited from each source population, and the segment lengths shrink over generations as recombination breaks them up.

#### Admixture dating

The length of ancestry tracts decreases with the time since admixture because recombination breaks up chromosome segments. The expected mean tract length in morgans after $t$ generations since a single pulse of admixture is approximately:

$$L \approx \frac{1}{t} \quad \text{(in morgans, for a single pulse, ignoring edge and selection effects)}$$

**Example**: If the mean ancestry tract length is 0.05 Morgan (5 cM), then $t \approx 1/0.05 = 20$ generations. With a generation time of about 25–30 years, this corresponds to roughly 500–600 years. The estimate depends strongly on the admixture model (single pulse versus continuous) and on the assumptions about recombination.

### Non-Human Examples

| Case | Gene flow event | Outcome |
| --- | --- | --- |
| Florida panther | Introduction of Texas pumas (1995) | Genetic rescue with improved heterozygosity and indicators of fitness |
| Isle Royale wolves | Arrival of a mainland wolf in 1997 and later supplementation | A single immigrant had a strong genetic impact on the small population, with later introductions planned for management |
| Greater prairie chicken (Illinois) | Translocation of birds from other states | Improved egg hatchability after introduction |
| Crop-to-wild gene flow | Pollen transfer from cultivated crops to wild relatives | Potential spread of transgenes or cultivated alleles into wild populations, which is a concern in risk assessments |
| Hybridization among Darwin's finches | Occasional interbreeding among species on Galápagos | Introgression has been documented and can shape beak traits |
| Coyote–wolf–dog hybridization in North America | Interbreeding among canids | Eastern coyotes carry wolf-derived ancestry |
| Honeybees | Introduction and spread of Africanized honeybees in the Americas | Gene flow into European-derived populations through drone mating |
| Marine species with larval dispersal | Planktonic larvae carried by currents | High gene flow over large distances in many species, but patterns vary and local retention occurs in some species |

### Measuring and Estimating Gene Flow

| Approach | Principle | Limitations |
| --- | --- | --- |
| Direct methods: mark–recapture, telemetry, tracking, pollen traps, paternity analysis | Observe dispersal or parentage directly | Measures dispersal, not necessarily successful gene flow, and can be limited by the study scale |
| Indirect methods: $F_{ST}$-based estimates of $N_em$ | Use equilibrium relationship between differentiation and migration | Rely on island-model assumptions, such as equilibrium and equal sizes |
| Assignment tests and first-generation migrant detection | Genotype individuals and test which population they most likely derive from | Require sufficiently differentiated source populations |
| Population structure analysis (for example, STRUCTURE, ADMIXTURE, and principal component analysis) | Infer ancestry proportions and clusters from genotypes | Results depend on sampling and on the model of clusters |
| Coalescent-based migration estimation (for example, isolation-with-migration frameworks) | Estimate migration rates and divergence times from sequence data | Computationally intensive and sensitive to model assumptions |
| Tests for introgression (for example, ABBA–BABA, $D$-statistic, and $f$-statistics) | Detect excess allele sharing between non-sister taxa | Cannot by themselves distinguish introgression from ancestral structure without further analysis |
| Cline analysis | Fit allele frequency changes across a hybrid zone | Needs dense transect sampling |
| Local ancestry inference | Assign chromosome segments to source populations | Requires reference panels |

#### The ABBA–BABA test (Patterson's $D$)

**Refresher (ABBA–BABA)**: The ABBA–BABA test uses four taxa, written as ((P1, P2), P3), O, where O is an outgroup. For biallelic sites where the outgroup carries the ancestral allele A, an "ABBA" site has the derived allele B in P2 and P3, and a "BABA" site has the derived allele in P1 and P3. Under incomplete lineage sorting alone, the two patterns are expected in equal numbers.

$$D = \frac{n_{ABBA} - n_{BABA}}{n_{ABBA} + n_{BABA}}$$

A significantly positive $D$ indicates gene flow between P2 and P3, and a significantly negative $D$ indicates gene flow between P1 and P3. Significance is usually assessed by block jackknife or bootstrap, since neighboring sites are not independent.

**Example**

A genome scan finds $n_{ABBA} = 5200$ and $n_{BABA} = 4300$.

$$D = \frac{5200 - 4300}{5200 + 4300} = \frac{900}{9500} \approx 0.095$$

**Conclusion**: The positive $D$ suggests excess allele sharing between P2 and P3, which is consistent with introgression. Statistical significance would need to be established by a block jackknife, and structure in the ancestral population can also create a nonzero $D$.

### Code Implementation

The first script computes one-way migration trajectories, admixture proportion, $N_em$ from $F_{ST}$, the migration–selection balance, and Patterson's $D$. Its output is deterministic.

```python
import math

def one_way_migration(p0, pm, m, t):
    """Frequency after t generations of one-way migration."""
    return pm + (p0 - pm) * (1 - m) ** t

def half_life(m):
    return math.log(2) / -math.log(1 - m)

def admixture_proportion(p_hybrid, p1, p2):
    return (p_hybrid - p2) / (p1 - p2)

def nm_from_fst(fst):
    return 0.25 * (1 / fst - 1)

def q_eq_migration_selection(m, qm, s):
    return m * qm / (m + s)

def patterson_d(n_abba, n_baba):
    return (n_abba - n_baba) / (n_abba + n_baba)

for t in (0, 1, 5, 10, 20, 50):
    print(f"t={t:2d}  p_t = {one_way_migration(0.10, 0.60, 0.05, t):.3f}")
print(f"Half-life of difference (m=0.05) = {half_life(0.05):.1f} generations")
print(f"Admixture proportion             = {admixture_proportion(0.35, 0.80, 0.10):.3f}")
print(f"Nm from Fst=0.05                 = {nm_from_fst(0.05):.2f}")
print(f"q_eq (m=0.02, qm=0.5, s=0.10)    = {q_eq_migration_selection(0.02, 0.5, 0.10):.3f}")
print(f"Patterson's D                    = {patterson_d(5200, 4300):.3f}")
```

**Output**

```text
t= 0  p_t = 0.100
t= 1  p_t = 0.125
t= 5  p_t = 0.187
t=10  p_t = 0.285
t=20  p_t = 0.422
t=50  p_t = 0.562
Half-life of difference (m=0.05) = 13.5 generations
Admixture proportion             = 0.357
Nm from Fst=0.05                 = 4.75
q_eq (m=0.02, qm=0.5, s=0.10)    = 0.083
Patterson's D                    = 0.095
```

The second script simulates two Wright–Fisher populations connected by symmetric migration and reports the resulting differentiation. Results are stochastic, so exact values depend on the seed and the NumPy version.

```python
import numpy as np

def simulate_two_pops(n_diploid, m, generations, replicates, p0=0.5, seed=7):
    rng = np.random.default_rng(seed)
    copies = 2 * n_diploid
    p1 = np.full(replicates, p0)
    p2 = np.full(replicates, p0)
    for _ in range(generations):
        # Symmetric migration, then drift by binomial sampling
        new1 = (1 - m) * p1 + m * p2
        new2 = (1 - m) * p2 + m * p1
        p1 = rng.binomial(copies, new1) / copies
        p2 = rng.binomial(copies, new2) / copies
    p_bar = (p1 + p2) / 2
    ht = 2 * p_bar * (1 - p_bar)
    hs = (2 * p1 * (1 - p1) + 2 * p2 * (1 - p2)) / 2
    valid = ht > 0
    return np.mean((ht[valid] - hs[valid]) / ht[valid])

for m in (0.0, 0.001, 0.01, 0.1):
    fst = simulate_two_pops(n_diploid=50, m=m, generations=200, replicates=2000)
    print(f"m = {m:5.3f}  mean Fst = {fst:.3f}")
```

**Output**

Values are stochastic. Typical qualitative results are that mean $F_{ST}$ is high with no migration, since populations drift apart and often fix different alleles, and falls steadily as $m$ rises. With $m = 0.1$ and $N = 50$, $N_em = 5$ and $F_{ST}$ should be small. Run the script to obtain specific values. Replicates in which both populations are fixed for the same allele are excluded from the average by the code above, which slightly alters the estimate [Inference regarding the size of this effect].

### Gene Flow in Applied Contexts

| Context | Role of gene flow | Considerations |
| --- | --- | --- |
| Conservation | Maintains diversity in fragmented habitats, and enables genetic rescue | Habitat corridors, translocations, and monitoring. Weigh outbreeding depression and local adaptation |
| Agriculture and genetically modified crops | Pollen-mediated transfer to wild relatives or neighboring fields | Isolation distances, buffer zones, and containment strategies |
| Pest and pathogen management | Resistance alleles spread among populations | Resistance management uses refuges to maintain susceptible alleles and reduce resistance spread |
| Gene drives | A gene drive biases inheritance so that an allele spreads rapidly through a population, and it depends on gene flow to spread between populations | Risk assessment concerns include unintended spread across populations and species |
| Forensics and ancestry | Admixture and migration shape population databases | Population-specific allele frequencies and substructure corrections |
| Medicine and public health | Admixture affects disease allele distributions and pharmacogenetic variants | Ancestry-aware risk estimation and attention to population structure in association studies |
| Invasive species | Repeated introductions increase variation in invaders | Multiple introductions can supply adaptive variation and promote establishment |

### Relationship to the Other Evolutionary Mechanisms

| Mechanism | Effect on allele frequency | Interaction with gene flow |
| --- | --- | --- |
| Mutation | Introduces new alleles at a low rate | Gene flow spreads new mutations across populations |
| Natural selection | Changes allele frequency by differential fitness | Migration–selection balance determines whether local adaptation persists |
| Genetic drift | Random change that is stronger in small populations | Gene flow counteracts drift-driven divergence ($F_{ST} \approx 1/(1 + 4N_em)$) |
| Nonrandom mating | Changes genotype frequencies | Assortative mating can reduce effective gene flow |
| Gene flow | Moves alleles between populations | Can be homogenizing, adaptive, or maladaptive depending on context |

### Common Pitfalls and Misconceptions

- **"Dispersal equals gene flow."** Only migrants that successfully reproduce transfer alleles. Dispersal distance and gene flow can differ substantially.
- **"Gene flow always increases fitness."** Gene flow can introduce maladaptive alleles, swamp local adaptation, or cause outbreeding depression, depending on the genetic distance between populations and their environments.
- **"Gene flow always homogenizes populations."** When combined with strong divergent selection, populations can remain differentiated at selected loci despite substantial gene flow, and the rest of the genome is homogenized.
- **"A low $F_{ST}$ proves high current migration."** Low $F_{ST}$ can also reflect recent common ancestry or large population size with insufficient time for divergence. Equilibrium is often not reached, so $F_{ST}$-based migration estimates should be interpreted with care.
- **"One migrant per generation is always sufficient."** This is a heuristic from the island model. Its validity depends on the model's assumptions, and the genetically effective number of migrants can be much lower than the census number.
- **"Introgression and incomplete lineage sorting are interchangeable."** Both produce shared variation among species, but they have different signatures, and tests such as the $D$-statistic aim to distinguish them.
- **"Horizontal gene transfer is just gene flow."** HGT in prokaryotes can occur across very distant lineages and does not follow the same population-genetic models as sexual reproduction among populations.
- **"The migration rate $m$ is the same as the number of migrants."** $m$ is a proportion of the gene pool, whereas the number of migrants equals $mN$. Their effects differ across population sizes.
- **Applying the continent–island model to two-way exchange.** The recursion $p_{t+1} = (1-m)p_t + m p_m$ assumes the source frequency is constant. When both populations change, the two-way equations are needed.
- **Interpreting a Mantel test as proof of isolation by distance.** Spatial autocorrelation, population structure, and sampling design can inflate correlation.

### Practice Problems

1. An island population has an allele frequency of 0.20. The mainland frequency is 0.70, and 8% of the island gene pool is replaced by migrants each generation. What is the island frequency after one generation?

   **Answer**: $p_1 = 0.92(0.20) + 0.08(0.70) = 0.184 + 0.056 = 0.240$.
2. In Problem 1, what is the island frequency after 10 generations?

   **Answer**: $p_{10} = 0.70 + (0.20 - 0.70)(0.92)^{10} = 0.70 - 0.50(0.4344) \approx 0.483$.
3. Estimate the half-life of the frequency difference when $m = 0.02$.

   **Answer**: $t_{1/2} = \ln 2 / (-\ln 0.98) \approx 0.6931/0.02020 \approx 34.3$ generations.
4. A hybrid population has an allele frequency of 0.42 at a marker where parental populations have frequencies of 0.90 and 0.10. What is the admixture proportion contributed by the first parental population?

   **Answer**: $M = (0.42 - 0.10)/(0.90 - 0.10) = 0.32/0.80 = 0.40$.
5. Among subpopulations of a plant species, $F_{ST} = 0.20$. Estimate $N_em$ under the island model.

   **Answer**: $N_em \approx \tfrac{1}{4}(1/0.20 - 1) = \tfrac{1}{4}(4) = 1.0$.
6. A locally deleterious allele has $s = 0.05$ and is present at frequency $q_m = 0.40$ among migrants. If $m = 0.10$, what is the approximate equilibrium frequency in the recipient population?

   **Answer**: $q_{eq} \approx (0.10)(0.40)/(0.10 + 0.05) = 0.04/0.15 \approx 0.267$. Migration is stronger than selection here, so local adaptation is weak.
7. A genome scan gives $n_{ABBA} = 3000$ and $n_{BABA} = 2400$. Compute $D$ and interpret it.

   **Answer**: $D = 600/5400 \approx 0.111$. The positive value suggests excess allele sharing between P2 and P3, consistent with introgression, pending a significance test (for example, block jackknife).
8. Mean ancestry tract length in an admixed population is 0.02 Morgan. Estimate the time since a single pulse of admixture.

   **Answer**: $t \approx 1/0.02 = 50$ generations.
9. Why can two populations with the same migration rate $m$ differ in their genetic differentiation?

   **Answer**: Differentiation depends on $N_em$, not on $m$ alone. A population with a larger effective size has weaker drift, so the same $m$ is more effective at preventing divergence only when $N_e$ is large. Equilibrium $F_{ST} \approx 1/(1 + 4N_em)$ is lower when $N_e$ is larger.
10. A conservation manager wants to rescue a small inbred population. What risks should be weighed when selecting a source population?

    **Answer**: Outbreeding depression from adaptation to different environments or chromosomal differences, introduction of maladaptive alleles, disease transfer, and the possibility that the source is too genetically distant. Closely related, ecologically similar sources minimize these risks.

### Summary

**Key Points**

- Gene flow is the movement of alleles among populations through dispersal and successful reproduction, and it also includes hybridization and, in microbes, horizontal gene transfer.
- Under one-way migration, the recipient frequency changes by $\Delta p = m(p_m - p)$ and converges geometrically to the source frequency, with a half-life of about $0.693/m$ generations.
- In the island model, equilibrium differentiation is $F_{ST} \approx 1/(1 + 4N_em)$, so the product $N_em$ determines whether drift or gene flow dominates.
- Gene flow homogenizes populations, increases local variation, counteracts drift, enables genetic rescue, and can spread beneficial alleles through adaptive introgression.
- Gene flow can also swamp local adaptation, introduce maladaptive alleles, and cause outbreeding depression, and the balance depends on the relative sizes of $m$ and the selection coefficient $s$.
- Isolation by distance, stepping-stone, source–sink, and metapopulation models describe how spatial structure shapes gene flow.
- Gene flow is estimated using direct observation, $F_{ST}$-based approaches, assignment tests, admixture and ancestry inference, coalescent models, and tests of introgression such as Patterson's $D$.
- Human and wildlife examples include Neanderthal and Denisovan introgression, admixed populations, the Florida panther rescue, and crop-to-wild hybridization.

**Related Topics**

- Fixation index ($F_{ST}$, $F_{IS}$, $F_{IT}$) and population structure
- Wahlund effect and hierarchical population structure
- Migration–selection balance and cline theory
- Hybrid zones and reproductive isolation
- Speciation with gene flow and genomic islands of divergence
- Introgression detection ($D$-statistics, $f$-statistics, local ancestry inference)
- Admixture mapping and ancestry-aware genetic association studies
- Genetic rescue, outbreeding depression, and assisted gene flow in conservation
- Horizontal gene transfer in prokaryotes
- Gene drives and their risk assessment
- Landscape genetics and isolation by distance
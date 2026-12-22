## Species Concepts


### Overview

A **species concept** is a theoretical definition of what a species is. The **species problem** is the long-standing disagreement over which definition is best, and whether a single definition can apply across all of life. Different concepts emphasize different properties of lineages: reproductive isolation, phenotypic distinctness, ecological role, shared ancestry, genetic cohesion, or evolutionary independence.

Two ideas help organize the debate:

- **Species concepts versus species criteria (delimitation methods).** A concept says what a species *is*. A criterion or operational method (a morphological gap, a diagnostic DNA sequence, a failed cross) is evidence used to recognize species in practice. De Queiroz (2007) argued that most modern concepts converge on the idea that species are **separately evolving metapopulation lineages**, and that the differences among concepts are largely differences in which criteria they treat as necessary for recognition.
- **Species as categories, individuals, or classes.** Philosophically, species have been treated as natural kinds (classes defined by essential properties), as historical individuals (spatiotemporally bounded entities, Ghiselin 1974; Hull 1978), or as human-made groupings (nominalism). Most evolutionary biologists treat species as lineages (historical individuals), not as essence-defined classes.

**Key distinction:** a species is not the same as a population, a subspecies, a clade, or a taxonomic rank. The Linnaean rank "species" is a nomenclatural convention, whereas the species *concept* addresses the biological reality that the rank is meant to represent.

### Historical Development

| Period | Contribution |
| --- | --- |
| Pre-Darwinian | Species treated as fixed, created types (essentialism); Linnaeus (1735) established binomial naming; Ray (1686) emphasized reproduction as a criterion |
| 1859 | Darwin's *On the Origin of Species* treated species as arbitrary points along a continuum of varieties, challenging fixity; Darwin still used the word as a practical category |
| 1930s-1940s | The Modern Synthesis: Dobzhansky (1937) and Mayr (1942) defined species through reproductive isolation |
| 1940s-1960s | Simpson (1951, 1961) proposed the evolutionary species concept; Sokal and Sneath (1963) developed numerical phenetics |
| 1960s-1980s | Cladistics (Hennig 1966) shaped phylogenetic species concepts; Paterson (1985) proposed the recognition concept; Van Valen (1976) proposed the ecological concept |
| 1990s-present | Cracraft (1983, 1989), Nixon and Wheeler (1990), and Baum and Donoghue (1995) refined phylogenetic concepts; Mallet (1995) proposed the genotypic cluster definition; de Queiroz (1998, 2007) proposed the unified general lineage concept; coalescent-based delimitation developed in the 2000s |

### Conceptual Map

```mermaid
flowchart TD
    A["Species concepts"] --> B["Interbreeding-based"]
    A --> C["Similarity-based"]
    A --> D["Ancestry-based"]
    A --> E["Ecology-based"]
    A --> F["Unifying framework"]
    B --> B1["Biological species concept"]
    B --> B2["Recognition concept"]
    B --> B3["Cohesion concept"]
    C --> C1["Morphological/typological"]
    C --> C2["Phenetic concept"]
    C --> C3["Genotypic cluster"]
    D --> D1["Evolutionary species concept"]
    D --> D2["Phylogenetic: diagnosable"]
    D --> D3["Phylogenetic: monophyly"]
    E --> E1["Ecological species concept"]
    F --> F1["General lineage concept"]
    F --> F2["Integrative taxonomy"]
```

### Major Species Concepts

#### Typological (Morphological) Species Concept

- **Definition:** species are groups of individuals that share a set of diagnostic phenotypic characters, with variation treated as deviation from a type.
- **Strengths:** operationally simple; applicable to fossils, asexual organisms, and museum specimens; the basis for most historical taxonomy.
- **Weaknesses:**
  - Fails with polymorphism (e.g. castes in social insects, sexual dimorphism, discrete color morphs within a species).
  - Fails with **cryptic species** (morphologically similar, reproductively isolated).
  - Fails with plastic phenotypes (environmentally induced variation).
  - Depends on subjective choices of which characters count.
- **Status:** modern morphological taxonomy treats morphology as *evidence* for lineages, not as the definition.

#### Phenetic Species Concept

- **Definition:** species are clusters in multivariate character space based on overall similarity.
- **Method:** numerical taxonomy, principal component analysis (PCA), discriminant analysis, and hierarchical clustering on measured traits.
- **Weaknesses:** the choice of characters and weighting affects clusters, and similarity can reflect convergence or retained ancestral traits rather than common descent.

#### Biological Species Concept (BSC)

- **Definition (Mayr 1942, 1963):** species are groups of actually or potentially interbreeding natural populations that are reproductively isolated from other such groups.
- **Core idea:** species are defined by gene flow within and barriers to gene flow between.
- **Strengths:**
  - Provides a clear mechanistic link to speciation (the evolution of reproductive isolation).
  - Captures the intuition that species are cohesive gene pools.
- **Weaknesses:**
  - **Asexual and obligately selfing organisms:** the concept does not apply, because there is no interbreeding.
  - **Fossils:** reproductive behavior cannot be tested.
  - **Allopatric populations:** "potentially interbreeding" is hard to evaluate for geographically separated populations.
  - **Hybridization:** many well-recognized species hybridize and exchange genes (e.g. many plants, fish, and birds; *Heliconius* butterflies; Darwin's finches), and strict application would merge them.
  - **Ring species:** reproductive isolation may arise at the ends of a chain of interbreeding populations, making species boundaries ambiguous (e.g. *Ensatina* salamanders, greenish warblers).
  - **Operational difficulty:** crossing experiments are rarely performed.
- **Variation:** the **isolation concept** emphasizes reproductive isolating barriers as a defining criterion, and the **cohesion concept** (Templeton 1989) emphasizes the genetic and demographic mechanisms that keep populations cohesive.

Isolating barriers commonly classified as:

| Type | Mechanism | Examples |
| --- | --- | --- |
| Prezygotic, premating | Habitat, temporal, behavioral isolation | Different breeding seasons; distinct courtship signals |
| Prezygotic, postmating | Mechanical, gametic isolation | Incompatible genitalia; sperm-egg recognition proteins |
| Postzygotic | Hybrid inviability, sterility, or breakdown | Mule sterility; F2 hybrid breakdown |

#### Recognition Species Concept

- **Definition (Paterson 1985):** a species is the most inclusive population of individual biparental organisms that share a common fertilization system (a specific mate recognition system, SMRS).
- **Emphasis:** shared mating signals and recognition, rather than the presence of barriers to gene flow.
- **Weaknesses:** it overlaps with the BSC and shares many of its limitations; the status of hybridizing taxa with shared signals is ambiguous.

#### Cohesion Species Concept

- **Definition (Templeton 1989):** the most inclusive population of individuals with the potential for phenotypic cohesion through intrinsic cohesion mechanisms (gene flow, genetic drift, and demographic exchangeability).
- **Strength:** applicable to some asexual systems through ecological and genetic exchangeability.
- **Weakness:** the criteria for demonstrating "cohesion" are operationally difficult.

#### Evolutionary Species Concept (ESC)

- **Definition (Simpson 1961, modified by Wiley 1978):** a species is a single lineage of ancestor-descendant populations that maintains its identity from other such lineages and has its own evolutionary tendencies and historical fate.
- **Strengths:** applies to sexual and asexual organisms and to fossils; captures the idea of an independent evolutionary trajectory.
- **Weaknesses:** "identity" and "tendencies" are difficult to measure; the concept offers no direct operational method.

#### Phylogenetic Species Concepts (PSCs)

Phylogenetic concepts are a family rather than a single definition:

| Version | Definition | Key features |
| --- | --- | --- |
| **Diagnostic PSC** (Cracraft 1983; Nixon and Wheeler 1990) | The smallest diagnosable cluster of individuals within which there is a parental pattern of ancestry and descent | Based on fixed, heritable character differences; no requirement of monophyly |
| **Monophyletic PSC** (Mishler and Theriot 2000; Donoghue 1985) | The least inclusive monophyletic group diagnosable by at least one apomorphy | Requires that species be monophyletic clades |
| **Genealogical PSC** (Baum and Shaw 1995) | Basal exclusive groups with all gene genealogies exclusive (reciprocally monophyletic) | Based on gene-tree concordance; stringent |

**Strengths:**

- Applicable to asexual organisms, fossils, and sexual species.
- Emphasize history and evidence-based diagnosability.
- Operationally straightforward: diagnose lineages by characters or sequences.

**Weaknesses:**

- **Taxonomic inflation:** applied to finely structured populations, diagnostic PSCs can recognize many more species than other concepts (e.g. Isaac et al. 2004; Zachos et al. 2013 discuss the debate). Whether this is a flaw or a more accurate reflection of diversity is itself disputed.
- **Paraphyly and polyphyly of gene trees:** *incomplete lineage sorting* means gene trees may not match species trees, especially in recently diverged species (see coalescent section below).
- **Diagnosability is not the same as evolutionary independence:** populations may be diagnosable simply through geographic isolation and drift while still being capable of merging if contact is restored.
- **Species as clades:** because species can give rise to descendant species (paraphyletic ancestral species), requiring monophyly is incompatible with some views of speciation.

#### Ecological Species Concept

- **Definition (Van Valen 1976):** a species is a lineage (or closely related set of lineages) that occupies an adaptive zone minimally different from that of any other lineage in its range and that evolves separately from all lineages outside its range.
- **Emphasis:** niche differentiation and divergent selection as drivers of species boundaries.
- **Strengths:** useful for asexual and microbial organisms, where ecological differentiation can maintain distinct clusters (periodic selection).
- **Weaknesses:** niches are hard to define; species often share niches (e.g. cryptic species, many co-occurring congeners), and niche overlap does not preclude species status.

#### Genotypic Cluster Concept

- **Definition (Mallet 1995):** species are distinguishable genotypic clusters that retain their distinctiveness in the face of potential or actual gene exchange (a "genotypic cluster definition").
- **Operational feature:** a deficit of intermediate genotypes (hybrids) in sympatry or at contact zones.
- **Strengths:** accommodates limited hybridization and uses measurable genetic data (e.g. STRUCTURE-type clustering, hybrid index and cline analysis).
- **Weaknesses:** the number and thresholds of clusters depend on sampling, markers, and analysis (e.g. choice of $K$).

#### Microbial and Prokaryote Species Concepts

Prokaryotes reproduce asexually but exchange DNA by **horizontal gene transfer (HGT)**, complicating all concepts.

- **Operational standards:** a threshold of roughly 70% DNA-DNA hybridization (DDH) was historically used, and about 97% 16S rRNA similarity was used for species-level groupings. Whole-genome **average nucleotide identity (ANI)** of about 95-96% is now widely used as a practical species boundary (Konstantinidis and Tiedje 2005; Jain et al. 2018).
- **Concepts:** the ecological concept, the cohesion model with recombination (Cohan 2002 "ecotype" model), and population genomics concepts of gene-flow discontinuity have all been proposed.
- **Caveats:** ANI thresholds are conventions, and the presence of a core genome plus a variable accessory genome (the **pangenome**) means that species boundaries are fuzzy. [Inference: thresholds such as 95% ANI apply with varying success across bacterial groups.]
- **Viruses:** species are typically defined in practice by the International Committee on Taxonomy of Viruses (ICTV) as monophyletic groups of viruses whose properties can be distinguished from those of other species by multiple criteria. Rapid reassortment and recombination again complicate boundaries.

#### General Lineage Concept (GLC)

- **Definition (de Queiroz 1998, 2007):** species are separately evolving segments of metapopulation lineages.
- **Idea:** this is the single *primary* species concept. All other concepts correspond to **secondary criteria** (properties that lineages acquire during divergence), such as reproductive isolation, diagnosability, monophyly, ecological divergence, or phenotypic distinctness.
- **Implication:** lineages can be at different points in the **grey zone** of speciation, where only some criteria have been satisfied. Disagreement over species status often reflects disagreement over which criteria to require, rather than disagreement about whether the lineages exist.
- **Strengths:** reconciles many apparently competing concepts and clarifies the difference between concept and evidence.
- **Weaknesses:** it does not by itself provide a threshold for when a lineage is "separate enough", so some operational decision rule remains necessary.

### Comparison of Concepts

| Concept | Core criterion | Applies to asexuals | Applies to fossils | Handles hybridization | Typical operational data |
| --- | --- | --- | --- | --- | --- |
| Typological/morphological | Diagnostic phenotype | Yes | Yes | Poorly | Morphometrics |
| Phenetic | Overall similarity | Yes | Yes | Moderately | Multivariate clustering |
| Biological | Reproductive isolation | No | No | Poorly | Crosses, contact-zone studies |
| Recognition | Shared mate recognition | No | No | Poorly | Signal and preference tests |
| Cohesion | Cohesion mechanisms | Partly | Partly | Moderately | Population genetic data |
| Evolutionary | Independent historical fate | Yes | Yes | Moderately | Multiple lines of evidence |
| Phylogenetic (diagnostic) | Diagnosability | Yes | Yes | Moderately | Fixed character or sequence differences |
| Phylogenetic (monophyly) | Monophyletic clade | Yes | Yes | Poorly | Phylogenetic trees |
| Ecological | Distinct niche | Yes | Partly | Moderately | Niche and resource data |
| Genotypic cluster | Genotypic distinctness with gene exchange | Partly | No | Well | Multilocus genotype data |
| General lineage | Separate lineage (primary); other criteria secondary | Yes | Yes | Well | Integrative |

### Quantitative Perspectives

#### Gene flow and population differentiation

The fixation index $F_{ST}$ measures genetic differentiation among populations:

$$F_{ST}=\frac{H_T-H_S}{H_T}$$

where $H_T$ is the expected heterozygosity of the total population and $H_S$ is the mean expected heterozygosity within subpopulations. Under an island model at equilibrium, $F_{ST}\approx \dfrac{1}{4N_em+1}$, where $N_e$ is the effective population size and $m$ is the migration rate, so $4N_em$ is a measure of the number of migrants per generation scaled by population size. As a rule of thumb, one migrant per generation ($N_em=1$) is often claimed to be enough to prevent strong divergence by drift. This rule is an approximation that depends on model assumptions, and [Inference: it should not be treated as a universal threshold for species status].

$F_{ST}$ is a continuous measure and no value of it marks a species boundary.

#### Genetic distance and coalescent expectations

Divergence between sister species at a neutral locus has two components, the time since population separation and the ancestral polymorphism:

$$d_{xy}=2\mu T+\theta_{anc},\qquad \theta_{anc}=4N_e\mu$$

where $\mu$ is the per-generation mutation rate and $T$ is the divergence time in generations. The ancestral term means that two recently split species can have gene lineages that coalesce *before* the species split, so a single gene tree can disagree with the species tree.

The probability that two gene copies sampled from the same lineage do **not** coalesce within the internal branch of length $t$ (in coalescent units, $t=T/2N_e$ generations) is:

$$P_{\text{no coal}}=e^{-t}$$

For a rooted three-taxon species tree, the probability that a gene tree matches the species tree is $1-\tfrac{2}{3}e^{-t}$, and each of the two discordant topologies has probability $\tfrac{1}{3}e^{-t}$. This shows how incomplete lineage sorting is expected when speciation events are close together relative to $N_e$, and why reciprocal monophyly of a single locus is not a reliable test of species status.

#### Hybrid zone cline model

Hybrid zones are often analyzed with sigmoidal clines. Under a tension-zone model, the cline width $w$ is approximately:

$$w\approx \frac{\sqrt{8}\,\sigma}{\sqrt{s}}\quad\text{(in the simplest form)}$$

where $\sigma$ is the root-mean-square dispersal distance per generation and $s$ is the strength of selection against hybrids or hybrid genotypes. The concordance and coincidence of clines across multiple loci are used as evidence of reproductive isolation. This is a simplified treatment and [Inference: exact formulas vary with the type of selection (endogenous or exogenous) and with assumptions of the model].

### Species Delimitation Methods

Operational species delimitation combines data with a concept.

| Approach | Data | Example methods |
| --- | --- | --- |
| Morphological | Measurements, discrete characters | Morphometrics, PCA, discriminant analysis |
| Reproductive/behavioral | Crosses, playback experiments, mate choice | No-choice and choice trials |
| Population genetic clustering | Multilocus genotypes, SNPs | STRUCTURE, ADMIXTURE, DAPC, PCA |
| Single-locus DNA barcoding | Mitochondrial COI (animals), ITS or rbcL/matK (plants) | Barcode gap analysis, ABGD, GMYC, PTP |
| Multi-locus coalescent | Sequence data from many loci | BPP, *BEAST/StarBEAST, SNAPP, tree-based and likelihood-based methods |
| Genomic | Whole-genome data | ANI for microbes, genome-wide divergence, introgression tests |
| Integrative taxonomy | Several independent lines of evidence | Congruence among morphology, genetics, ecology, behavior |

#### Barcoding and the "barcode gap"

DNA barcoding relies on the idea that intraspecific variation is smaller than interspecific variation (the **barcode gap**). A frequently cited, but only approximate, threshold in animals is roughly 2-3% divergence for COI (Hebert et al. 2003). Limitations include:

- Mitochondrial introgression after hybridization.
- Incomplete lineage sorting.
- Heteroplasmy and nuclear mitochondrial pseudogenes (NUMTs).
- Variation in evolutionary rate among taxa, so a fixed threshold does not transfer across groups.

#### Coalescent-based delimitation

Methods such as the multispecies coalescent (MSC) model estimate whether a set of populations are best described as one lineage or several by comparing models using multi-locus data. A recognized caveat is that MSC-based methods can delimit **population structure** rather than species, so they may over-split when populations are strongly structured but still exchange genes (Sukumaran and Knowles 2017).

#### Integrative taxonomy

Integrative approaches (Dayrat 2005; Padial et al. 2010) look for **congruence among independent data types**. A common workflow:

```mermaid
flowchart TD
    A["Collect specimens, genetic, ecological, behavioral data"] --> B["Generate primary species hypotheses"]
    B --> C["Test with morphology"]
    B --> D["Test with genetic clustering and coalescent models"]
    B --> E["Test with ecology and behavior"]
    C --> F{"Lines of evidence concordant?"}
    D --> F
    E --> F
    F -->|"Yes"| G["Recognize as species"]
    F -->|"Partly"| H["Candidate species or further sampling"]
    F -->|"No"| I["Treat as populations or variants"]
```

### Practical Example: Detecting Genotypic Clusters

**Example**

The following script simulates two weakly diverged populations with a small proportion of admixed individuals and uses principal component analysis plus a Gaussian mixture model to test for discrete clusters.

```python
import numpy as np
from sklearn.decomposition import PCA
from sklearn.mixture import GaussianMixture

rng = np.random.default_rng(42)
n_loci, n_ind = 500, 60

# Allele frequencies for two populations (modest divergence)
p1 = rng.uniform(0.1, 0.9, n_loci)
p2 = np.clip(p1 + rng.normal(0, 0.12, n_loci), 0.02, 0.98)

def sample_genotypes(freqs, n):
    return rng.binomial(2, freqs, size=(n, n_loci))

pop1 = sample_genotypes(p1, n_ind)
pop2 = sample_genotypes(p2, n_ind)

# A few admixed individuals (hybrids): allele frequencies are the average
hyb_freqs = 0.5 * (p1 + p2)
hybrids = sample_genotypes(hyb_freqs, 6)

X = np.vstack([pop1, pop2, hybrids]).astype(float)
X -= X.mean(axis=0)

pcs = PCA(n_components=2).fit_transform(X)

# Compare mixture models with 1 to 4 components by BIC
bics = {}
for k in range(1, 5):
    gm = GaussianMixture(n_components=k, random_state=0, n_init=5).fit(pcs)
    bics[k] = gm.bic(pcs)

best_k = min(bics, key=bics.get)
print("BIC by K:", {k: round(v, 1) for k, v in bics.items()})
print("Best K:", best_k)
```

**Output**

Exact values depend on the random seed and software versions and are not reported here. With the divergence above, the BIC is typically lowest at $K=2$ (two genotypic clusters), with the admixed individuals falling between clusters in PC space. If the allele-frequency differences were reduced toward zero, the BIC would be expected to favor $K=1$. This illustrates that the number of clusters detected depends on the level of divergence, sampling, and the method chosen, so clustering evidence alone does not settle a species-level question.

### Illustration: Speciation Continuum and Species Criteria

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 680 330" width="680" height="330" role="img" aria-label="Speciation continuum showing criteria that are acquired as lineages diverge">
<title>Speciation Continuum and Species Criteria (svg_diagram)</title>
<text x="340" y="24" text-anchor="middle" font-size="15" font-weight="bold" fill="currentColor">Speciation Continuum and Species Criteria (svg_diagram)</text>
<rect x="40" y="48" width="600" height="26" rx="6" fill="url(#gradGrey)" />
<text x="46" y="42" font-size="11" fill="currentColor">Single interbreeding population</text>
<text x="634" y="42" text-anchor="end" font-size="11" fill="currentColor">Distinct species</text>
<text x="340" y="94" text-anchor="middle" font-size="12" font-weight="bold" fill="#b45309">Grey zone of speciation</text>
<rect x="190" y="100" width="300" height="12" rx="3" fill="none" stroke="#b45309" stroke-width="2" stroke-dasharray="5,3" />
<line x1="120" y1="150" x2="640" y2="150" stroke="currentColor" stroke-width="1.5" />
<text x="40" y="154" font-size="11" fill="currentColor">Criteria met:</text>
<line x1="160" y1="140" x2="160" y2="160" stroke="#2563eb" stroke-width="2" />
<text x="160" y="178" text-anchor="middle" font-size="10" fill="currentColor">Diagnosable</text>
<text x="160" y="190" text-anchor="middle" font-size="10" fill="currentColor">characters</text>
<line x1="270" y1="140" x2="270" y2="160" stroke="#2563eb" stroke-width="2" />
<text x="270" y="178" text-anchor="middle" font-size="10" fill="currentColor">Ecological</text>
<text x="270" y="190" text-anchor="middle" font-size="10" fill="currentColor">divergence</text>
<line x1="380" y1="140" x2="380" y2="160" stroke="#2563eb" stroke-width="2" />
<text x="380" y="178" text-anchor="middle" font-size="10" fill="currentColor">Reproductive</text>
<text x="380" y="190" text-anchor="middle" font-size="10" fill="currentColor">isolation</text>
<line x1="490" y1="140" x2="490" y2="160" stroke="#2563eb" stroke-width="2" />
<text x="490" y="178" text-anchor="middle" font-size="10" fill="currentColor">Reciprocal</text>
<text x="490" y="190" text-anchor="middle" font-size="10" fill="currentColor">monophyly</text>
<line x1="600" y1="140" x2="600" y2="160" stroke="#2563eb" stroke-width="2" />
<text x="600" y="178" text-anchor="middle" font-size="10" fill="currentColor">Intrinsic</text>
<text x="600" y="190" text-anchor="middle" font-size="10" fill="currentColor">postzygotic isolation</text>
<text x="340" y="228" text-anchor="middle" font-size="11" fill="currentColor">The order in which criteria are acquired differs among lineages.</text>
<text x="340" y="246" text-anchor="middle" font-size="11" fill="currentColor">Each species concept effectively picks a different point on this continuum as the threshold.</text>
<text x="340" y="278" text-anchor="middle" font-size="12" font-weight="bold" fill="currentColor">General lineage concept: lineage separation is the primary concept;</text>
<text x="340" y="296" text-anchor="middle" font-size="12" font-weight="bold" fill="currentColor">the listed properties are secondary criteria.</text>
</svg>

### Difficult Cases

| Case | Why it is problematic | Concepts affected |
| --- | --- | --- |
| **Ring species** (e.g. *Ensatina eschscholtzii* complex, greenish warbler) | Neighboring populations interbreed, but the end populations do not | BSC (isolation not transitive), PSC (many diagnosable units) |
| **Hybridizing species** (e.g. *Heliconius*, Darwin's finches, many oaks, sunflowers) | Distinct species exchange genes without merging | BSC (strict), monophyly requirements |
| **Cryptic species** | Morphologically indistinguishable but reproductively isolated (e.g. many frogs, bats, and insects) | Typological, phenetic |
| **Asexual lineages** (bdelloid rotifers, many bacteria and fungi) | No interbreeding | BSC, recognition, cohesion |
| **Polyploid speciation** (many plants) | Instant reproductive isolation from diploid parent | PSC, monophyly (ancestor may remain extant) |
| **Allopatric populations** | Isolation cannot be tested directly | BSC |
| **Fossil species** | Only morphology available; chronospecies defined across time | BSC, all except morphological and evolutionary |
| **Chronospecies** (anagenesis) | Continuous lineage changes with no branching, so boundaries are arbitrary | All |
| **Gene flow among distinct taxa** (e.g. Neanderthal-human introgression) | Taxa recognized as distinct yet exchanged genes | BSC (strict versions) |
| **Parthenogenetic complexes** | Clones of hybrid origin (e.g. whiptail lizards) | BSC |

### Hybridization and Introgression

Genomic data show that gene flow among recognized species is common, especially in recently diverged lineages. Rather than invalidating species concepts, this has led to a view of species as **semipermeable** entities: genomes are mosaics with regions that resist introgression (loci underlying isolation or adaptation) and regions that cross freely. Statistical tests for introgression include the ABBA-BABA ($D$) statistic:

$$D=\frac{N_{ABBA}-N_{BABA}}{N_{ABBA}+N_{BABA}}$$

An excess of ABBA or BABA site patterns, relative to the expectation of zero under incomplete lineage sorting alone, is interpreted as evidence of gene flow. Its interpretation depends on assumptions about population structure and mutation. [Inference: significant $D$ values indicate introgression only when alternative explanations such as ancestral structure are considered.]

### Practical Implications

- **Conservation:** species status affects legal protection (e.g. under the Endangered Species Act or CITES) and priority setting. The **taxonomic inflation** debate has direct consequences, since splitting populations into species can increase the number of protected taxa while lumping can reduce it. Related practical units include **evolutionarily significant units (ESUs)** and **management units (MUs)**, which delimit populations with distinct evolutionary histories or demographic independence.
- **Biodiversity estimates:** estimates of global species richness depend strongly on the concept used. Cryptic diversity can increase counts, and PSC-style splitting can inflate them.
- **Medicine and public health:** delimiting pathogen and vector species (e.g. *Anopheles gambiae* complex) guides control strategies, since closely related cryptic species can differ in host preference and transmission.
- **Agriculture and biosecurity:** accurate recognition of pest and pathogen species supports quarantine, resistance management, and biological control.
- **Nomenclature:** the **International Code of Zoological Nomenclature (ICZN)** and the **International Code of Nomenclature for algae, fungi, and plants (ICN)** govern naming but do not mandate a species concept.
- **Comparative biology:** macroevolutionary analyses of speciation and extinction rates depend on how species are counted.

### Philosophical Perspectives

| Position | Core claim |
| --- | --- |
| **Species monism** | A single species concept is correct (e.g. the general lineage concept as primary) |
| **Species pluralism** | Multiple concepts are legitimate for different purposes and taxa (Kitcher 1984; Dupré 1993) |
| **Species realism** | Species are real, objective entities in nature |
| **Species conventionalism or nominalism** | Species are human classifications with no mind-independent reality |
| **Homeostatic property cluster (HPC) kind** (Boyd) | Species are natural kinds defined by clusters of properties maintained by causal mechanisms, with no single essential property |
| **Species as individuals** | Species are historical entities with parts (organisms), not classes with members |

### Common Misconceptions

- **"A species is a group of organisms that can interbreed."** This is an oversimplification of the BSC. Many distinct species can produce viable hybrids, and the BSC concerns *gene flow in nature*, not merely crossing in captivity.
- **"If two groups can produce fertile offspring, they are the same species."** Fertile hybrids occur between many recognized species, and the capacity to hybridize in captivity is not decisive.
- **"There is one correct species concept."** Disagreement persists, and many authors regard the concepts as emphasizing different properties of the same lineage-level phenomenon.
- **"Species are fixed units."** Species are dynamic lineages that diverge, merge, and exchange genes over time.
- **"Morphological similarity means same species."** Cryptic species and polymorphism show that similarity is an unreliable guide on its own.
- **"A DNA barcode gap proves species status."** Barcode divergence is evidence, not a definition, and it varies with taxon and history.
- **"Genetic distance has a universal threshold for species."** No universal threshold exists, and thresholds such as 97% 16S or 95% ANI are conventions for specific groups.
- **"Subspecies are incipient species."** Some are, but many are not on a trajectory to speciation, and some are merely geographic variants.

### Limitations and Open Questions

- **Continuum of divergence:** speciation is gradual, so any boundary on the continuum involves a degree of arbitrariness.
- **Gene flow and introgression:** the ubiquity of gene flow in genomic data challenges concepts that require complete isolation.
- **Microbial species:** the roles of HGT, pangenomes, and ecological differentiation remain unresolved, and the usefulness of "species" in prokaryotes is debated.
- **Over-splitting by methods:** coalescent methods may recognize population structure as species, and unified criteria for distinguishing the two are still being developed.
- **Consequences of taxonomic decisions:** conservation, law, and policy rely on species lists, yet there is no consensus about how to resolve disputes between concepts.
- **Data limitations:** many taxa are known from few specimens or a single locus, limiting evidence-based delimitation.

**Key Points**

- A species concept defines what a species is, whereas delimitation methods provide the evidence used to recognize species in practice.
- Major concepts include the typological, phenetic, biological, recognition, cohesion, evolutionary, phylogenetic (diagnostic, monophyletic, genealogical), ecological, and genotypic cluster concepts.
- The biological species concept centers on reproductive isolation but struggles with asexual organisms, fossils, allopatric populations, and hybridization.
- Phylogenetic concepts emphasize diagnosability or monophyly and can lead to taxonomic inflation.
- The general lineage concept treats species as separately evolving metapopulation lineages, with other concepts as secondary criteria.
- Incomplete lineage sorting means that gene trees can disagree with species trees, with the gene-tree concordance probability under a simple three-taxon model being $1-\tfrac{2}{3}e^{-t}$.
- Integrative taxonomy combines several independent lines of evidence and is considered a robust approach to delimitation.
- No universal numeric threshold (in $F_{ST}$, barcode divergence, or ANI) defines species across all taxa.

**Conclusion**

The species problem arises because evolution produces gradual, heterogeneous divergence, while taxonomy requires discrete categories. The general lineage framework clarifies that most disputes concern which properties of diverging lineages should be treated as sufficient evidence of species status, not whether the lineages exist. In practice, integrating multiple lines of evidence, stating the concept being applied, and recognizing the grey zone of speciation produce more defensible and transparent species hypotheses than reliance on any single criterion.

**Related Topics**

- Mechanisms of speciation (allopatric, parapatric, sympatric, peripatric)
- Reproductive isolating barriers and Dobzhansky-Muller incompatibilities
- Reinforcement and reproductive character displacement
- Hybrid zones and tension zone models
- Polyploidy and hybrid speciation
- Coalescent theory and incomplete lineage sorting
- DNA barcoding and molecular species delimitation
- Integrative taxonomy and cryptic species
- Prokaryote population genomics and the pangenome
- Phylogenetic systematics and cladistics
- Ring species and clinal variation
- Conservation units (ESUs and management units)
- Adaptive radiation and ecological speciation
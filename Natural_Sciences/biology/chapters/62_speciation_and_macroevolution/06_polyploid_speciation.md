## Polyploid Speciation


Polyploid speciation is the origin of a new, reproductively isolated lineage through **whole-genome duplication (WGD)**, in which an organism acquires more than two complete sets of chromosomes. Because a polyploid is typically incompatible with its diploid progenitors from the moment of formation, polyploidy is the clearest example of **instantaneous speciation**: reproductive isolation arises in a single generation, without geographic separation, gradual divergence, or extended selection. It is especially prevalent in plants, occurs in many fungi, fishes, amphibians, and insects, and has left signatures of ancient WGD in the ancestry of nearly all eukaryotic lineages, including vertebrates. This reference covers definitions, cytology, mechanisms of formation, establishment, genomic and epigenetic consequences, ecological effects, model systems, detection methods, quantitative frameworks, and applied significance.

---

### Foundations

#### Core Terminology

| Term | Definition |
| --- | --- |
| Ploidy | Number of complete chromosome sets in a cell, denoted $x$ (basic chromosome number) |
| Diploid | Two sets ($2n = 2x$) |
| Polyploid | Three or more complete sets ($3x$, $4x$, $6x$, etc.) |
| Euploid | Whole-number multiples of the basic set |
| Aneuploid | Gain or loss of individual chromosomes (not whole sets) |
| Autopolyploid | Polyploid arising from duplication within a single species; typically multivalent pairing |
| Allopolyploid | Polyploid arising from hybridization between species followed by (or concurrent with) genome doubling; typically bivalent pairing |
| Neopolyploid | A newly formed polyploid |
| Mesopolyploid / Paleopolyploid | Polyploid that has partially or extensively returned to a diploid-like state through genome restructuring (diploidization) |
| Homologs | Chromosomes from the same parental genome |
| Homeologs | Chromosomes from different ancestral subgenomes that are related by ancestry in an allopolyploid |
| Unreduced gamete (2n gamete) | Gamete with the somatic chromosome number, produced by meiotic failure |
| Triploid bridge | Pathway through a triploid intermediate that leads to tetraploid formation |
| Minority cytotype exclusion | Frequency-dependent disadvantage of a rare cytotype due to mating with the abundant cytotype |
| Diploidization | Post-polyploid processes that restore diploid-like genetic behavior (gene loss, rearrangement, divergence) |
| Subgenome dominance | Unequal retention and expression of genes between subgenomes in an allopolyploid |

#### Chromosome Number Notation

- $n$: gametic (haploid) chromosome number of the organism
- $x$: base number of a single ancestral chromosome set
- Somatic number $2n = m \cdot x$ where $m$ is the ploidy level

**Example:** Bread wheat (*Triticum aestivum*) has $2n = 6x = 42$ with $x = 7$, so $n = 21$ (three subgenomes of 7 chromosomes each).

**Key Points**

- The gametic number $n$ of a polyploid is not necessarily $x$; for a tetraploid, $n = 2x$.
- Ploidy affects cell size, cell cycle timing, gene dosage, and nuclear organization.
- Polyploidy is defined by whole sets; aneuploidy (single chromosome changes) is typically deleterious and is a separate phenomenon.

---

### Prevalence and Phylogenetic Significance

#### Estimates of Polyploid Frequency

- **Flowering plants:** at least 30–35% of extant species are recent polyploids by chromosome-count criteria, and possibly higher (estimates up to ~70% when ancient events are included); all angiosperms show evidence of at least one paleopolyploidy event in their ancestry.
- **Ferns:** a high proportion of species are polyploid (commonly cited estimate ~95% of ferns have some history of polyploidy, and chromosome numbers in some ferns are extremely high, e.g., *Ophioglossum reticulatum* with $2n \approx 1260$ **[Inference: highest chromosome counts are approximate]**).
- **Speciation events:** estimates suggest ~2–4% of speciation events in angiosperms and ~7% in ferns are directly accompanied by polyploidization (Otto & Whitton, 2000; Wood et al., 2009), a small fraction of speciation events overall but a large fraction of extant plant diversity.
- **Animals:** rarer, but documented in fishes (salmonids, sturgeons, cyprinids, catostomids), amphibians (*Xenopus*, *Hyla*, *Odontophrynus*), reptiles (parthenogenetic lizards such as *Aspidoscelis*), insects, and mollusks; asexual polyploids are common in animals.
- **Fungi and protists:** widespread and often associated with hybridization (e.g., *Saccharomyces* hybrids).

#### Ancient Whole-Genome Duplications

Ancient WGDs are inferred from duplicated syntenic blocks, peaks in synonymous divergence ($K_s$) distributions among paralogs, and gene-tree/species-tree reconciliation.

| Lineage | Event | Approximate context |
| --- | --- | --- |
| Vertebrates | 2R hypothesis (two rounds of WGD, "1R and 2R") | Early in vertebrate ancestry (~500 Ma) |
| Teleost fishes | Teleost-specific genome duplication (TGD or 3R) | ~310–350 Ma |
| Salmonids | Salmonid-specific (Ss4R) WGD | ~80–100 Ma |
| Arabidopsis lineage | α, β, and γ WGDs | Multiple events including the ancient hexaploidy γ |
| Angiosperms | ε (epsilon) WGD near angiosperm origin | Debated **[Inference]** |
| Yeast (*Saccharomyces* lineage) | Whole-genome duplication | ~100 Ma |
| *Paramecium tetraurelia* | Three successive WGDs | Ancient |
| Maize / Poaceae | ρ (rho) and later maize-specific tetraploidy | Maize WGD ~5–12 Ma |

**Key Points**

- Because ancient WGD events are followed by extensive gene loss, they leave signatures only in genome-scale comparisons.
- Some analyses correlate WGD events with mass extinction boundaries (e.g., the K–Pg boundary) as a possible survival advantage for polyploids under environmental stress. **[Speculation]** The causal relationship between WGD and macroevolutionary success remains debated.

---

### Types of Polyploids

#### Autopolyploidy

Autopolyploids arise by WGD within a single species (or population), with each chromosome having more than two identical (or nearly identical) homologs.

- **Meiotic behavior:** multivalent pairing (quadrivalents in autotetraploids) is common, causing irregular segregation and reduced fertility unless genes controlling pairing evolve.
- **Inheritance:** polysomic (tetrasomic in autotetraploids), with multiple alleles per locus segregating.
- **Examples:** potato (*Solanum tuberosum*, autotetraploid), alfalfa (*Medicago sativa*), some cultivars of banana (triploid), *Tolmiea menziesii*, *Galax urceolata* (a natural autopolyploid complex), *Heuchera grossulariifolia*, and *Chamerion angustifolium* (fireweed; diploid, tetraploid, and hexaploid cytotypes).

#### Allopolyploidy

Allopolyploids arise from hybridization between distinct species followed by WGD, which restores chromosome pairing by giving each chromosome a homologous partner.

- **Meiotic behavior:** predominantly bivalent pairing between homologs, with homeologs pairing preferentially with themselves ("disomic inheritance").
- **Fixed heterozygosity:** homeologous alleles remain permanently heterozygous across subgenomes, which may contribute to hybrid vigor that is maintained across generations.
- **Examples:** wheat, cotton (*Gossypium hirsutum*, AADD), canola (*Brassica napus*), tobacco (*Nicotiana tabacum*), *Tragopogon mirus* and *T. miscellus*, *Spartina anglica*, *Mimulus peregrinus*, *Senecio cambrensis*, and *Arabidopsis suecica*.

#### Segmental Allopolyploids and Intermediate Types

Allopolyploids derived from species with partially differentiated genomes show mixed pairing behavior (bivalents and some multivalents), producing a continuum between autopolyploid and allopolyploid genetic behavior. Many polyploids are best viewed along this continuum rather than in strict categories **[Inference]**.

| Feature | Autopolyploid | Allopolyploid |
| --- | --- | --- |
| Origin | WGD within a species | Hybridization plus WGD |
| Chromosome pairing | Multivalents, polysomic | Bivalents, disomic |
| Meiotic regularity | Often irregular initially | Often regular |
| Genetic diversity | Multiple alleles per locus; high within-locus diversity | Fixed heterozygosity between homeologs |
| Fertility | Frequently reduced initially | Typically restored by doubling |
| Genomic shock | Milder | Stronger (hybridization + WGD) |
| Examples | Potato, alfalfa | Wheat, cotton, canola |

---

### Mechanisms of Polyploid Formation

```mermaid
flowchart TD
    A[Formation routes] --> B[Somatic doubling]
    A --> C[Unreduced gametes<br/>meiotic nonreduction]
    A --> D[Polyspermy<br/>rare, mostly animals]
    B --> E[Mitotic error in meristem or zygote<br/>colchicine-like effect]
    C --> F[One-step: 2n + 2n gametes gives 4n]
    C --> G[Triploid bridge:<br/>2n + n gives 3n, then further crosses]
    C --> H[Hybrid: 2n gamete from sterile F1<br/>gives allopolyploid]
    E --> I[Autotetraploid or allotetraploid]
    F --> I
    G --> I
    H --> I
```

#### 1. Unreduced (2n) Gametes

The dominant natural route. Meiotic errors produce gametes with the full somatic chromosome complement.

- **First-division restitution (FDR):** failure of the first meiotic division retains heterozygosity for centromere-proximal regions (transmits nearly all parental heterozygosity).
- **Second-division restitution (SDR):** failure of the second division transmits less heterozygosity.
- **Causes:** genetic variants (mutations in genes controlling spindle orientation, cytokinesis, or cell cycle regulators), environmental stress (temperature extremes, drought, herbicides), and hybridization (which disrupts meiosis and elevates 2n gamete frequency).
- **Frequency:** unreduced gamete rates in natural populations average ~0.5% in many angiosperms, with higher rates in hybrids and under cold or heat stress (Ramsey & Schemske, 1998) **[Inference: rates vary widely among species]**.

Probability of forming a tetraploid in one step (two independent unreduced gametes uniting), with unreduced gamete frequency $u$:

$$P(\text{4n zygote}) \approx u^2$$

Probability via the **triploid bridge** (one unreduced and one reduced gamete):

$$P(\text{3n zygote}) \approx 2u(1-u) \approx 2u$$

Because $u^2 \ll 2u$ for small $u$, triploid formation is far more likely than direct tetraploid formation, so the **triploid bridge** is important: triploids, while largely sterile, produce a small number of aneuploid or euploid gametes that can generate tetraploids when backcrossed to diploids or cross-fertilized by unreduced gametes.

Example calculation: with $u = 0.005$ (0.5%),

$$P(\text{4n}) \approx (0.005)^2 = 2.5 \times 10^{-5}, \quad P(\text{3n}) \approx 2(0.005)(0.995) \approx 9.95 \times 10^{-3}$$

so triploids form roughly 400 times more often than tetraploids in this scenario.

#### 2. Somatic Doubling

Chromosome doubling in mitotic cells (e.g., in a meristem or early zygote) generates a polyploid sector or individual.

- Occurs through endoreduplication, failed cytokinesis, or mitotic nondisjunction.
- Artificial induction uses **colchicine**, **oryzalin**, or **trifluralin**, which inhibit microtubule polymerization and prevent chromosome segregation.
- Somatic doubling in the gametophyte or germline can produce fertile polyploid gametes.

#### 3. Polyspermy

Fertilization of one egg by more than one sperm; rare and usually lethal in animals, but implicated in some polyploidization events (particularly in organisms with specialized egg activation).

#### 4. Hybrid Origin

Interspecific hybridization leads to allopolyploidy through:

- **Unreduced gametes from the F1 hybrid** (F1 × F1 or F1 selfing)
- **Somatic doubling of F1 hybrid tissues**
- **Unreduced gametes from either parent contributing to the zygote**

Hybrids often produce unreduced gametes at elevated rates because unpaired homeologs disrupt meiosis, which promotes the transition to allopolyploidy.

#### Recurrent Formation

Many polyploid species have formed multiple independent times from the same or different progenitor populations, so a single named polyploid species can be polyphyletic in genetic terms.

- ***Tragopogon miscellus*:** at least 21 independent origins in the Palouse region of the northwestern United States (Soltis et al., 2004; Symonds et al., 2010).
- ***Tragopogon mirus*:** at least 12 independent origins.
- ***Spartina anglica*:** a single origin from *S. maritima* × *S. alterniflora* (fertile allododecaploid after sterile hybrid *S. × townsendii*).
- ***Glycine dolichocarpa*, *Draba*, *Heuchera*, and *Chamerion angustifolium*** also show multiple origins.

**Key Points**

- Multiple origins contribute genetic diversity to polyploid species and complicate the classical "single instantaneous speciation" picture.
- Gene flow among independently formed polyploid lineages can merge them into a single species over time.

---

### Establishment: Overcoming Minority Cytotype Exclusion

A newly formed polyploid is initially very rare, surrounded by diploids. Matings with diploids produce sterile or inviable triploids, so the polyploid loses gametes ("wasted gametes"). This frequency-dependent disadvantage is **minority cytotype exclusion** (Levin, 1975).

#### Population Model (Fowler & Levin, 1984)

Let $p$ be the frequency of the tetraploid cytotype in a random-mating mixed population with equal fitness aside from the triploid penalty. Assuming all diploid × tetraploid matings yield inviable triploids, the tetraploid population changes by

$$\Delta p \approx -p(1-p)\left(1 - 2p\right)\cdot k$$

**[Inference: schematic form; exact expression depends on assumptions about gamete production, selfing, and triploid fitness]**

The essential result is an **unstable equilibrium** (a threshold frequency $\hat{p}$): if $p < \hat{p}$, the polyploid is eliminated; if $p > \hat{p}$, the polyploid increases toward fixation. With triploid sterility, the threshold is around $\hat{p} = 0.5$ in the simplest symmetric model.

#### Factors Facilitating Establishment

| Factor | Mechanism |
| --- | --- |
| Selfing or asexual reproduction | Polyploids avoid mating with the majority diploid cytotype |
| Perenniality and vegetative propagation | Polyploid persists and spreads clonally, accumulating numbers |
| Spatial or ecological segregation | Polyploid colonizes new habitats or occupies distinct niches (parapatric or allopatric to diploids) |
| Assortative mating | Differences in flowering time, pollinator preference, or gamete competition among cytotypes |
| Recurrent formation | Repeated polyploid origins supply mating partners |
| High unreduced gamete frequency | Sustained polyploid production in mixed populations |
| Increased fitness | Polyploid advantage (heterosis, stress tolerance, larger flowers) |
| Pollen competition | Polyploid pollen may outcompete diploid pollen on polyploid stigmas |
| Triploid bridge fertility | Some triploids produce viable euploid gametes, giving gene flow across ploidy levels |

**Key Points**

- Establishment is the true bottleneck: most newly formed polyploids likely fail, so the observed prevalence of polyploids reflects strong filtering as well as high production.
- Polyploids that establish often occupy different habitats, ranges, or ecological niches from diploids, as documented in many cytotype-mixture studies.

---

### Reproductive Isolation of Polyploids

Polyploids are usually isolated from progenitors through multiple mechanisms.

#### Postzygotic Barriers

- **Triploid block:** in crosses between diploid ($2x$) and tetraploid ($4x$), the triploid ($3x$) offspring are usually sterile or inviable.
  - **Endosperm-based triploid block:** in flowering plants, endosperm normally has a 2 maternal : 1 paternal genome ratio (2m:1p). When the ploidy of parents differs, the ratio departs from 2:1 (for example 2m:2p in $2x \times 4x$, or 4m:1p in $4x \times 2x$), causing abnormal endosperm development, seed failure, and abortion. Paternally expressed imprinted genes (e.g., *ADMETOS*, *PHERES1* in *Arabidopsis*) and the epigenetic regulation of imprinting participate in this "endosperm balance number" (EBN) system (Johnston et al., 1980; Köhler et al., 2010).
- **Sterile triploids:** meiotic pairing in triploids is irregular, generating unbalanced gametes.

Illustration of gamete ploidy in a $3x$ organism: chromosomes cannot pair evenly, so gametes receive variable numbers of chromosomes, and viable gametes occur at roughly $(1/2)^{x-1}$ for basic number $x$ (approximate probability of all chromosomes segregating to yield a balanced gamete):

$$P_{\text{balanced gamete}} \approx 2 \times \left(\frac{1}{2}\right)^{x}$$

For $x = 7$, $P \approx 2 \times (1/128) \approx 0.0156$, so about 1.6% of gametes are euploid ($n$ or $2n$), and the rest are aneuploid. **[Inference: simplified random-segregation assumption; actual values vary with pairing behavior]**

#### Prezygotic Barriers

- Differences in flowering phenology (polyploids often flower later or earlier)
- Altered floral morphology and pollinator attraction (larger flowers, changed scent or color)
- Shifts in mating system (higher selfing in polyploids)
- Gametic and pollen–pistil incompatibility
- Spatial separation through ecological differentiation

```mermaid
flowchart TD
    A[Diploid 2x] --> B[Cross with tetraploid 4x]
    C[Tetraploid 4x] --> B
    B --> D[Triploid 3x zygote]
    D --> E{Barrier type}
    E --> F[Endosperm imbalance<br/>2m:1p ratio disrupted<br/>seed abortion]
    E --> G[Sterile if survives<br/>meiotic irregularity<br/>aneuploid gametes]
    F --> H[Reproductive isolation established]
    G --> H
```

#### Leaky Triploid Block and Gene Flow

The triploid block is often incomplete, allowing occasional triploid or higher-ploidy progeny and some interploidy gene flow (e.g., in *Chamerion*, *Arabidopsis arenosa*, *Solidago*, *Mimulus*). The leaky block permits the **triploid bridge** and unidirectional introgression from diploids into tetraploids, which can maintain genetic diversity and reduce inbreeding depression in the polyploid.

---

### Genomic Consequences

```mermaid
flowchart TD
    A[Neopolyploid genome] --> B[Immediate responses<br/>genomic shock]
    A --> C[Long-term diploidization]
    B --> D[Chromosome rearrangements<br/>homeologous exchanges]
    B --> E[Transposable element activation]
    B --> F[Epigenetic remodeling<br/>DNA methylation, small RNAs]
    B --> G[Altered gene expression<br/>nonadditive, expression-level dominance]
    C --> H[Biased gene loss<br/>fractionation]
    C --> I[Subgenome dominance]
    C --> J[Neofunctionalization and subfunctionalization]
    C --> K[Meiotic stabilization<br/>pairing regulators]
    C --> L[Return to disomic inheritance]
```

#### 1. Immediate Genomic Shock (McClintock, 1984)

Newly formed allopolyploids often show rapid, non-Mendelian changes:

- **Homeologous exchanges (HEs):** reciprocal or nonreciprocal recombination between homeologous chromosomes creating chimeric chromosomes and copy-number changes (well documented in resynthesized *Brassica napus* and *Tragopogon*).
- **Chromosomal rearrangements** and **loss of parental DNA sequences**.
- **Transposable element (TE) activation:** hybridization and genome doubling can release TE silencing, leading to bursts of transposition.
- **Epigenetic remodeling:** changes in DNA methylation and small RNA populations, differences in histone modifications, and gene silencing or activation.

#### 2. Gene Expression Changes

- **Nonadditive expression:** polyploid expression differs from the parental midparent value.
- **Homeolog expression bias:** unequal expression of homeologous copies, sometimes tissue-specific.
- **Expression-level dominance:** total expression of a gene set matches one parental level, a pattern seen in cotton and *Tragopogon*.
- **Rapid transcriptomic changes** may occur in the first generations, followed by stabilization.

#### 3. Diploidization and Fractionation

Over evolutionary time, polyploids return toward diploid genetic behavior:

- **Fractionation:** biased loss of duplicated genes, often preferentially from the "submissive" (recessively expressed) subgenome. Retained genes are enriched for dosage-sensitive functions (transcription factors, signal transduction, ribosomal proteins, and members of multiprotein complexes) as predicted by the **gene balance hypothesis** (Birchler & Veitia).
- **Subgenome dominance:** one subgenome retains more genes and shows higher expression (maize, *Brassica rapa*, *Arabidopsis* ancestors, *Xenopus laevis*).
- **Neofunctionalization and subfunctionalization:** retained duplicates acquire new functions or partition ancestral ones (duplication–degeneration–complementation, DDC model).
- **Chromosome number reduction** through fusions and rearrangements returns the genome to a smaller apparent karyotype.

Fractionation dynamics: the fraction of surviving duplicates $f(t)$ declines over time, roughly

$$f(t) \approx f_0 \, e^{-\lambda t}$$

where $\lambda$ is a per-gene loss rate and $f_0$ the initial duplicated fraction (approximate exponential model; real dynamics are non-uniform because dosage-sensitive genes are retained). **[Inference]**

#### 4. Meiotic Stabilization

Polyploids need mechanisms to ensure regular chromosome segregation.

- **Ph1 locus in wheat (on chromosome 5B):** the *ZIP4* gene copy and a cluster of cyclin-dependent kinase–like genes suppress homeologous pairing, restricting pairing to true homologs (Griffiths et al., 2006; Rey et al., 2017).
- ***Arabidopsis arenosa* tetraploids:** adaptive alleles at meiosis genes (e.g., *ASY1*, *ASY3*, *PRD3*, *SMC3*, *ZYP1a/b*) that stabilize crossover formation and reduce multivalents (Yant et al., 2013; Morgan et al., 2020).
- Reduction in crossover number per chromosome, or shifting the crossover distribution, decreases multivalent formation.

#### 5. Gene Dosage and Cell Biology

- Larger nuclear and cell volumes ("gigas" effect): polyploids often have larger cells, stomata, pollen grains, and organs; nucleotype effects influence cell cycle duration and developmental rate.
- **Gene dosage balance:** WGD preserves stoichiometry among gene products better than small-scale duplications.
- Buffering of deleterious recessive mutations due to redundant gene copies.

**Key Points**

- Allopolyploids undergo more rapid genome remodeling than autopolyploids, but changes are variable among lineages and cross combinations.
- The genome-shock literature shows extensive variation; in several natural young polyploids (*Tragopogon*, *Spartina*), changes were less dramatic than in resynthesized lines **[Inference]**.
- Homeolog exchange is a major source of variation in young polyploids (*Tragopogon*, *Brassica*).

---

### Ecological and Evolutionary Consequences

#### Hypothesized Advantages

| Advantage | Mechanism |
| --- | --- |
| Heterosis maintenance | Fixed heterozygosity across homeologs in allopolyploids |
| Masking of deleterious mutations | Redundant gene copies buffer recessive lethals |
| Increased genetic diversity | More alleles per locus (autopolyploids); multiple origins |
| Novel phenotypes | Gene expression changes, transgressive traits, new metabolic capacities |
| Stress tolerance | Enhanced tolerance to drought, salinity, and cold (e.g., some *Arabidopsis arenosa* populations) |
| Niche expansion | Ecological differentiation from diploid progenitors; colonization of new habitats |
| Reproductive assurance | Increased selfing or apomixis after WGD |
| Adaptive potential | Greater standing genetic variation; slower fixation of deleterious alleles |

#### Hypothesized Disadvantages

- **Minority cytotype exclusion** (see above)
- **Meiotic instability** and reduced fertility initially
- **Slower rate of adaptive substitution at any one copy** when beneficial mutations are recessive **[Inference]**: in a tetraploid, a recessive beneficial allele must be present in multiple copies to be expressed, potentially slowing adaptation. However, dominant and additive alleles can be favored.
- **Larger genome size** (greater nucleotypic cost: increased DNA replication and nutrient demands, particularly for phosphorus and nitrogen)
- **Cellular costs** of increased size and slower cell division

#### Are Polyploids "Evolutionary Dead Ends"?

Stebbins (1950) proposed that polyploids are evolutionary dead ends because of reduced adaptability. Later analyses (Mayrose et al., 2011) showed higher extinction rates or lower net diversification rates for polyploid lineages compared to diploids in several plant groups, although polyploids may persist through niche shifts and recurrent formation. Contrary evidence includes numerous successful polyploid radiations (e.g., in *Brassicaceae*, *Poaceae*, and *Asteraceae*, and in the ancient WGD-associated diversifications). **[Inference]** Whether polyploidy increases or decreases long-term diversification remains taxon-dependent and debated.

```mermaid
flowchart LR
    A[Neopolyploid] --> B{Establishment}
    B -->|Fails: minority cytotype exclusion| C[Loss]
    B -->|Succeeds| D[Ecological divergence from diploids]
    D --> E[Genome stabilization<br/>diploidization]
    E --> F{Long-term fate}
    F --> G[Persistence and radiation]
    F --> H[Elevated extinction<br/>dead-end hypothesis]
    E --> I[Retained genes<br/>neofunctionalization]
    I --> J[Evolutionary innovation<br/>e.g., novel traits after WGD]
```

#### Polyploidy and Evolutionary Innovation

- WGD supplies duplicated genes for neofunctionalization; several innovations correlate with paleopolyploidy (e.g., glucosinolate biosynthesis in Brassicales, flower development gene families after angiosperm WGDs, and vertebrate *Hox* gene clusters).
- Whole-genome duplication increases raw material for evolution, but demonstration of a causal link between WGD and specific adaptive radiations is difficult, and several WGDs coincide with periods of environmental upheaval **[Inference]**.

#### Polyploidy and Environmental Stress

- Higher frequency of polyploids at high latitudes and in disturbed or extreme environments (Arctic flora, invasive species, colonizers of glaciated regions).
- Observations that polyploid formation increases under temperature stress, giving a possible route for rapid response to climate change.
- Higher invasiveness of some polyploid lineages in introduced ranges (e.g., *Spartina*, *Solidago gigantea*, *Centaurea stoebe*, and *Phragmites australis* subspecies).

---

### Model Systems and Case Studies

#### 1. Wheat (*Triticum* and *Aegilops*)

A three-species allopolyploid system with two hybridization events.

- **Event 1 (~0.5 Ma):** *T. urartu* (AA) × an *Aegilops speltoides*-related species (BB) produced wild emmer wheat *T. turgidum* subsp. *dicoccoides* (AABB, tetraploid).
- **Event 2 (~10,000 years ago, in cultivation):** domesticated emmer (AABB) × *Aegilops tauschii* (DD) produced hexaploid bread wheat *T. aestivum* (AABBDD).
- Bread wheat's D genome came from a limited sample of *Ae. tauschii* populations, so hexaploid wheat has low D-genome diversity, which breeders offset through resynthesized hexaploids and wild relative introgression.
- ***Ph1* locus** enforces bivalent pairing and diploid-like inheritance.

```mermaid
flowchart TD
    A[Triticum urartu<br/>AA, 2n = 14] --> C[Hybridization]
    B[Aegilops speltoides-related<br/>BB, 2n = 14] --> C
    C --> D[Wild emmer T. turgidum<br/>AABB, 2n = 28]
    D --> E[Domesticated emmer<br/>AABB]
    F[Aegilops tauschii<br/>DD, 2n = 14] --> G[Hybridization]
    E --> G
    G --> H[Bread wheat T. aestivum<br/>AABBDD, 2n = 42]
```

#### 2. *Tragopogon* (Goat's-Beard): Speciation in Real Time

- Three diploid species (*T. dubius*, *T. porrifolius*, *T. pratensis*) were introduced from Europe to the Palouse region of Washington and Idaho in the early 1900s.
- Two allotetraploids arose within ~100 years: *T. mirus* (*T. dubius* × *T. porrifolius*) and *T. miscellus* (*T. dubius* × *T. pratensis*), first described by Ownbey (1950).
- Genomic studies documented multiple independent origins, homeologous exchanges, and gene expression changes within a few generations, making this among the best natural systems for studying early polyploid evolution (Soltis et al.).

#### 3. Cotton (*Gossypium*)

- Allotetraploid *G. hirsutum* and *G. barbadense* (AADD, $2n = 4x = 52$) formed ~1–2 Ma from an A-genome diploid (Old World, *G. arboreum*/*G. herbaceum*-related) and a D-genome diploid (New World, *G. raimondii*-related).
- The hybridization crossed the Atlantic and Pacific oceans (a transoceanic dispersal), an unusual biogeographic scenario.
- Spinnable fiber evolved in the A-genome lineage, and the polyploid shows fiber-length improvement via D-subgenome regulatory contributions.

#### 4. Canola and the Triangle of U (*Brassica*)

- Three diploid species: *B. rapa* (AA), *B. nigra* (BB), *B. oleracea* (CC).
- Three allotetraploids: *B. juncea* (AABB), *B. napus* (AACC), and *B. carinata* (BBCC).
- Resynthesized *B. napus* lines are used to study rapid genome changes and homeologous exchanges.

#### 5. *Spartina anglica*

- *S. alterniflora* (introduced from North America) hybridized with native *S. maritima* in Southampton Water, England, around 1829, producing sterile *S. × townsendii*; chromosome doubling around 1890 produced fertile *S. anglica* ($2n = 120$–$124$), an allododecaploid.
- *S. anglica* is a successful invader of tidal flats, illustrating polyploid establishment, ecological transgression, and the interplay of hybridization and WGD.

#### 6. *Arabidopsis suecica* and *A. arenosa* / *A. thaliana*

- ***A. suecica*:** allotetraploid from *A. thaliana* × *A. arenosa*, ~12,000–300,000 years old (estimates vary) **[Inference]**; a genomic model for studies of subgenome dominance and epigenetic changes.
- ***A. arenosa*:** natural autotetraploid populations with adaptive meiosis alleles, allowing examination of the evolution of stable autopolyploid meiosis.

#### 7. *Mimulus peregrinus*

- Allohexaploid (2n = 6x = 92) arising in Scotland within the last ~140 years from sterile hybrid *M. × robertsii* (*M. guttatus* × *M. luteus*), an additional documented case of recent, ecologically successful polyploid speciation.

#### 8. Polyploid Animals

- **African clawed frog (*Xenopus laevis*):** allotetraploid ($2n = 36$) formed ~17–18 Ma, whose genome shows subgenome L (long) and S (short), with S more extensively rearranged and its genes more extensively lost. It provides a comparable case of subgenome dominance in animals (Session et al., 2016).
- **Salmonids (trout, salmon):** Ss4R autotetraploid-derived genome duplication ~80–100 Ma with residual tetrasomic inheritance in some chromosome arms; a case of delayed rediploidization.
- **Goldfish and carp (*Carassius*, *Cyprinus*):** additional lineage-specific WGDs.
- **Sturgeons and paddlefish:** multiple independent polyploidization events, with some species at ploidy levels up to $8n$ or higher.
- **Gray tree frog (*Hyla versicolor*):** tetraploid formed from *H. chrysoscelis* (diploid), with multiple independent origins and hybrid-zone gene flow.
- **Parthenogenetic whiptail lizards (*Aspidoscelis*):** triploid clonal lineages from hybrid origin.
- **Mammals:** the red viscacha rat (*Tympanoctomys barrerae*) and the golden viscacha rat (*Pipanacoctomys aureus*) were originally reported as tetraploids based on unusually large genomes, but this interpretation is disputed by later analyses that invoked large-scale repetitive expansion rather than WGD **[Unverified/Disputed]**.

---

### Detecting and Characterizing Polyploidy

```mermaid
flowchart TD
    A[Detecting ploidy] --> B[Cytological]
    A --> C[Flow cytometry]
    A --> D[Molecular and genomic]
    B --> E[Chromosome squashes and counts<br/>karyotyping, FISH, GISH]
    C --> F[DNA content estimation<br/>C-value]
    D --> G[Allele-frequency and heterozygosity<br/>read-depth ratios]
    D --> H[Ks distribution of paralogs]
    D --> I[Synteny analysis<br/>collinear duplicated blocks]
    D --> J[Gene tree reconciliation<br/>WGD placement]
    D --> K[Subgenome phasing<br/>k-mer, HiC, long reads]
```

#### Methods

| Method | What it detects | Notes |
| --- | --- | --- |
| Chromosome counting | Somatic and gametic number | Gold standard for ploidy; laborious |
| Flow cytometry | Nuclear DNA content, inferring ploidy relative to a standard | Fast and high-throughput; confounded by genome size variation and endopolyploidy |
| FISH / GISH | Locating ancestral subgenomes and homeologs | Genomic in situ hybridization distinguishes subgenomes in allopolyploids |
| Allele-frequency spectra / read-depth ratios | Ploidy level from sequencing data (e.g., allelic ratios of 1:1, 1:2, 1:3, etc.) | Tools: nQuire, ploidyNGS, `smudgeplot`, `GenomeScope2` |
| $K_s$ distribution | Peaks of paralog synonymous divergence that mark WGD events | Sensitive to substitution saturation, rate variation, and gene loss |
| Synteny analysis | Retained duplicated blocks | Tools: MCScanX, SynMap, McScanX, `WGDI` |
| Gene tree–species tree reconciliation | WGD placement on a phylogeny | Tools: Notung, GRAMPA, `WHALE`, `PUG` |
| Subgenome phasing | Assigning contigs to subgenomes in allopolyploid assemblies | Uses repeat content, k-mers (SubPhaser), Hi-C, or diploid progenitor references |

#### Key Analytical Concepts

**$K_s$ peak:** a WGD event generates thousands of duplicate pairs with the same age, producing a peak in the distribution of synonymous substitutions per site. The age of the event is estimated from

$$T = \frac{K_s}{2\mu}$$

where $\mu$ is the synonymous substitution rate per site per year. For instance, with peak $K_s = 0.6$ and $\mu = 6.5 \times 10^{-9}$ substitutions/site/year:

$$T = \frac{0.6}{2 \times 6.5 \times 10^{-9}} \approx 4.6 \times 10^{7} \text{ years} \approx 46 \text{ Ma}$$

**[Inference]** Estimates depend on assumed substitution rate and can vary widely between lineages.

**Tetrasomic vs. disomic inheritance test:** in an autotetraploid ($AAAA$ genotype with two alleles $A$ and $a$), random chromosome segregation predicts gamete ratios depending on genotype. For a duplex genotype $AAaa$, gametes are expected in the ratio

$$AA : Aa : aa = 1 : 4 : 1$$

whereas disomic inheritance in an allotetraploid with fixed heterozygosity (each subgenome heterozygous $A/a$ at both homeologs) produces Mendelian-type ratios depending on the subgenome structure.

For a duplex autotetraploid selfed, the frequency of $aaaa$ offspring (double reduction ignored) is

$$P(aaaa) = \left(\frac{1}{6}\right)^2 = \frac{1}{36} \approx 0.0278$$

versus $1/4 = 0.25$ for a diploid $Aa$ selfed to give $aa$, showing that recessive phenotypes are much rarer in autotetraploid selfing progenies and that inbreeding depression is purged more slowly.

---

### Quantitative Worked Examples

#### Example 1: Chromosome Number Arithmetic

Species X has $2n = 2x = 14$ ($x = 7$); species Y has $2n = 2x = 18$ ($x = 9$).

- F1 hybrid (sterile): $2n = 7 + 9 = 16$ (unpaired chromosomes, mostly univalents at meiosis).
- Allotetraploid after genome doubling: $2n = 2(7 + 9) = 32$, with bivalent pairing restored (each chromosome has a homolog).
- Gametic number of the allotetraploid: $n = 16$.

#### Example 2: Gamete Ratios from Autotetraploids

Genotype $AAAa$ (triplex): six possible pairings of the four chromosomes into gametes. Under random chromosome segregation (no double reduction), gamete types:

$$AA : Aa = 1 : 1 \text{ (probabilities } \tfrac{1}{2} \text{ and } \tfrac{1}{2}\text{)}$$

Wait, verifying: pairs from four chromosomes $\{A_1, A_2, A_3, a\}$: total $\binom{4}{2} = 6$ pairs; pairs containing $a$: 3 (giving $Aa$); pairs without $a$: 3 (giving $AA$). Therefore:

$$P(AA) = \frac{3}{6} = 0.5, \quad P(Aa) = \frac{3}{6} = 0.5$$

For duplex $AAaa$: pairs: $AA$ (1), $aa$ (1), $Aa$ (4) out of 6, so $AA : Aa : aa = 1 : 4 : 1$, giving $P(aa) = 1/6 \approx 0.167$.

#### Example 3: Probability of Polyploid Formation via Unreduced Gametes

Given unreduced gamete frequency $u = 0.02$ in diploid parents:

- Triploid formation (one unreduced gamete plus one reduced gamete): $2u(1-u) = 2(0.02)(0.98) = 0.0392$ (3.9%).
- Tetraploid formation (two unreduced gametes): $u^2 = 0.0004$ (0.04%).

Because reproductive success depends on triploid viability, the effective flux into tetraploids via the triploid bridge is

$$\Phi \approx 2u(1-u) \times v \times u'$$

where $v$ is the fraction of triploid gametes that are viable and $u'$ is the rate at which triploids give rise to tetraploids after further crossing; this route can outweigh direct two-step $u^2$ formation when $v$ is not negligible **[Inference: schematic]**.

#### Example 4: Simulating Minority Cytotype Exclusion

```python
import numpy as np

def simulate_cytotype_dynamics(p0=0.05, generations=200, selfing_2x=0.0,
                               selfing_4x=0.0, fitness_4x=1.0, tri_viability=0.0,
                               mu=0.0):
    """
    Simplified two-cytotype model (2x and 4x).
    p: frequency of tetraploids (4x) among reproductive adults.
    Cross outcomes:
      2x x 2x -> 2x (fitness 1)
      4x x 4x -> 4x (fitness fitness_4x)
      2x x 4x (either direction) -> triploid, survives with prob tri_viability
                                    (assumed sterile, so contributes no descendants)
    selfing_2x, selfing_4x: proportion of ovules selfed within each cytotype.
    mu: per-generation rate of de novo 4x formation from 2x.
    """
    p = p0
    traj = [p]
    for _ in range(generations):
        q = 1 - p
        # Ovules produced in proportion to cytotype frequency (relative fitness for 4x)
        ovules_2x = q
        ovules_4x = p * fitness_4x

        # Outcrossing pollen pool composition (pollen frequency ~ cytotype frequency)
        pollen_2x = q
        pollen_4x = p
        total_pollen = pollen_2x + pollen_4x

        # Seeds produced by 2x mothers
        s2_self = ovules_2x * selfing_2x
        s2_out = ovules_2x * (1 - selfing_2x)
        seeds_2x = s2_self + s2_out * (pollen_2x / total_pollen)
        tri_from_2x = s2_out * (pollen_4x / total_pollen)

        # Seeds produced by 4x mothers
        s4_self = ovules_4x * selfing_4x
        s4_out = ovules_4x * (1 - selfing_4x)
        seeds_4x = s4_self + s4_out * (pollen_4x / total_pollen)
        tri_from_4x = s4_out * (pollen_2x / total_pollen)

        # Triploids are assumed sterile (no descendants) and viable only for the
        # generation, so they do not contribute to next-generation parents.
        total_reproductive = seeds_2x + seeds_4x
        p_new = seeds_4x / total_reproductive

        # De novo formation of 4x from 2x
        p = p_new + (1 - p_new) * mu
        traj.append(p)
    return np.array(traj)

# Case 1: rare polyploid, obligate outcrossing, no advantage -> excluded
t1 = simulate_cytotype_dynamics(p0=0.05, selfing_4x=0.0)
# Case 2: polyploid with high selfing -> can establish
t2 = simulate_cytotype_dynamics(p0=0.05, selfing_4x=0.9)
# Case 3: polyploid outcrossing but with fitness advantage
t3 = simulate_cytotype_dynamics(p0=0.05, selfing_4x=0.0, fitness_4x=1.5)

print(f"Outcrossing, no advantage : final p = {t1[-1]:.3f}")
print(f"High selfing (0.9)        : final p = {t2[-1]:.3f}")
print(f"Fitness advantage (1.5)   : final p = {t3[-1]:.3f}")
```

**Output** (illustrative; exact values depend on parameters and the simplified assumptions)



```
Outcrossing, no advantage : final p = ~0.000
High selfing (0.9)        : final p = ~1.000 (or high)
Fitness advantage (1.5)   : final p = ~0.000 to ~1.000 depending on threshold
```

**Interpretation:** A rare, obligately outcrossing tetraploid is eliminated by minority cytotype exclusion because most of its gametes are wasted on diploid mates. High selfing (or clonality) rescues the polyploid, and a sufficiently large fitness advantage can also push $p$ over the unstable threshold. The model ignores triploid bridge fertility, spatial structure, and recurrent formation, all of which can further change outcomes.

---

### Experimental and Applied Polyploidy

#### Artificial Induction

| Agent | Mechanism | Typical use |
| --- | --- | --- |
| Colchicine | Binds tubulin, blocks spindle formation, arrests metaphase | Doubling in plant tissue culture, seedlings, and meristems |
| Oryzalin, trifluralin, amiprophos-methyl | Plant-specific microtubule inhibitors, effective at lower concentrations | Alternative to colchicine with lower toxicity |
| Nitrous oxide gas | Disrupts mitosis in developing zygotes | Polyploid induction in seed-derived material |
| Heat/cold shock, pressure (animals) | Inhibits polar body extrusion or the first mitotic division | Triploid or tetraploid induction in oysters, fish, and shellfish |

#### Agriculture and Breeding

- **Triploid seedless watermelon and banana:** triploids (3x) are sterile, producing seedless fruit (watermelon: 4x × 2x cross).
- **Triploid oysters and salmonids** used in aquaculture to obtain sterile, fast-growing animals.
- **Triticale (× *Triticosecale*):** synthetic allopolyploid of wheat (*Triticum*) and rye (*Secale*) combining wheat yield and rye hardiness.
- **Resynthesized allopolyploids** to widen the genetic base of polyploid crops (bread wheat from *Ae. tauschii* accessions, *Brassica napus* from parental diploids).
- **Ploidy manipulation** enlarges organ size in ornamentals, increases secondary metabolite yield in medicinal plants, and creates "gigas" phenotypes.
- **Doubled haploid technology:** haploid induction followed by chromosome doubling generates fully homozygous lines rapidly.

#### Genome Assembly Challenges

- Homeologous sequences with high identity cause collapsed or chimeric assemblies.
- Long-read (PacBio HiFi, Oxford Nanopore) plus Hi-C scaffolding, and subgenome-aware tools (e.g., `hifiasm`, `SubPhaser`, `HapHiC`, `polyploid-aware` scaffolders) are used to phase subgenomes.
- Autopolyploids require haplotype-resolved assembly (e.g., potato and sugarcane, the latter with $2n$ between about 100 and 130 and high, variable ploidy).

---

### Polyploidy, Speciation, and Species Concepts

- Under the Biological Species Concept, the polyploid is a new species because of immediate reproductive isolation (triploid block, sterility).
- Recurrent origin creates tension with the phylogenetic species concept, since independent origins are not monophyletic in the strict genealogical sense, although many taxonomists recognize such lineages as single species when gene flow or shared ecology unites them.
- Polyploid complexes with diploid, tetraploid, and higher cytotypes (e.g., *Chamerion*, *Solidago*, *Dactylis glomerata*) pose taxonomic challenges: cytotypes may be cryptic species.
- Gene flow between ploidy levels is frequently underestimated; genomic studies show ongoing introgression between diploids and tetraploids (e.g., *Arabidopsis arenosa* and *A. lyrata*).

---

### Common Misconceptions

| Misconception | Correction |
| --- | --- |
| Polyploid speciation is complete in a single generation without exceptions | Isolation is often strong but incomplete; leaky triploid blocks and interploidy gene flow occur |
| Polyploidy is rare | Very common in plants (roughly a third or more of species) and ubiquitous in ancient ancestry of eukaryotes |
| Polyploids are always larger and more vigorous | Effects depend on genotype, environment, and genome stability; some neopolyploids show reduced fertility or vigor |
| Polyploid species have a single origin | Many have formed repeatedly, making them genetically diverse |
| Polyploidy is exclusive to plants | Occurs in animals (fishes, amphibians, insects, reptiles) and fungi, but is less frequent in sexual animals with chromosomal sex determination |
| Allopolyploids simply combine parental genomes additively | Extensive genomic and epigenetic remodeling, homeologous exchange, and expression biases occur |
| Polyploids are evolutionary dead ends | Empirical support is mixed; some analyses show elevated extinction, but many polyploid lineages have diversified extensively |
| All genome duplicates are retained | Most duplicates are lost through fractionation; dosage-sensitive genes are preferentially retained |
| Triploids are always sterile | Triploids are often highly sterile but may produce low frequencies of euploid gametes that provide a bridge to tetraploids |

---

### Study Questions

1. Why is polyploid speciation described as "instantaneous," and what qualifications does the recurrent-origin evidence add?
2. Contrast autopolyploids and allopolyploids in terms of origin, meiotic behavior, inheritance mode, and genomic consequences.
3. Explain minority cytotype exclusion. List at least four factors that allow a newly formed polyploid to establish.
4. Calculate the probability of tetraploid versus triploid formation via unreduced gametes when $u = 0.01$. Why is the triploid bridge important?
5. Describe the endosperm-based triploid block and explain how endosperm balance number (EBN) relates to interploidy crossing barriers.
6. What is subgenome dominance, and which evidence supports it in maize, *Brassica*, or *Xenopus*?
7. How does the gene balance hypothesis explain the differential retention of duplicate genes after WGD?
8. Given a duplex autotetraploid $AAaa$, predict the frequency of $aaaa$ progeny after selfing (ignoring double reduction).
9. Design a genomic workflow to determine whether a newly discovered tetraploid plant is an autotetraploid or allotetraploid.
10. Discuss the evidence for and against the hypothesis that polyploids are evolutionary dead ends.

---

**Conclusion**

Polyploid speciation is a distinctive mode of speciation in which whole-genome duplication creates immediate reproductive isolation, most often through unreduced gametes and frequently in combination with hybridization. Establishment, not formation, is the principal bottleneck, requiring mechanisms such as selfing, clonality, ecological divergence, or recurrent origin to overcome minority cytotype exclusion. Newly formed polyploids undergo genomic shock, homeologous exchange, epigenetic remodeling, and meiotic stabilization, followed by long-term diploidization through biased gene loss and subgenome dominance. Polyploidy shapes crop evolution, plant biodiversity, and ancient eukaryotic genome history, though its influence on long-term diversification remains debated. **[Inference]** Genomic studies of young polyploids such as *Tragopogon*, *Mimulus peregrinus*, and *Spartina anglica*, together with comparative analyses of ancient WGDs, are refining the estimated frequency, tempo, and evolutionary consequences of polyploid speciation.

**Related Topics**

- Hybridization and introgression
- Sympatric speciation and instantaneous isolating mechanisms
- Dobzhansky–Muller incompatibilities and hybrid dysfunction
- Genome evolution: gene duplication, neofunctionalization, and subfunctionalization
- Endosperm development, genomic imprinting, and interploidy barriers
- Meiosis and crossover control
- Transposable elements and genome size evolution
- Domestication genomics and crop evolution
- Macroevolutionary patterns: diversification rates, extinction, and mass extinctions
- Phylogenomic methods for detecting whole-genome duplication
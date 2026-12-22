## Plant Breeding


### Overview

**Plant breeding** is the purposeful genetic improvement of crop plants by selecting, creating, and propagating genotypes with superior heritable traits. It combines genetics, statistics, physiology, pathology, and agronomy to develop **cultivars** (cultivated varieties) with higher yield, better quality, resistance to biotic and abiotic stresses, and adaptation to specific environments and management systems.

Breeding works on a simple principle: phenotypic differences among plants have a heritable (genetic) component, so choosing superior parents and selecting superior progeny shifts the population mean over generations.

**Key Points**

- Breeding requires **genetic variation**, **selection**, and **stabilization and multiplication** of the selected genotype.
- The reproductive biology of a crop (self-pollinated, cross-pollinated, or asexually propagated) determines which breeding method is appropriate.
- Modern breeding integrates conventional crossing and selection with molecular markers, genomic selection, doubled haploids, mutagenesis, transgenic methods, and genome editing.
- Gains are measured by **genetic gain per unit time**, which depends on heritability, selection intensity, genetic variance, and cycle length.

### Objectives of Plant Breeding

| Objective | Examples |
| --- | --- |
| Higher yield and yield stability | High-yielding semi-dwarf wheat and rice; hybrid maize |
| Improved quality | Protein quality (quality protein maize, QPM), oil composition (low-erucic acid canola), grain size and milling quality, fruit shelf life |
| Biotic stress resistance | Rust resistance in wheat, blast resistance in rice, late blight resistance in potato, insect resistance (Bt crops) |
| Abiotic stress tolerance | Drought, heat, salinity, flooding (submergence tolerance via *SUB1A* in rice), cold, aluminum toxicity |
| Adaptation | Photoperiod insensitivity, earliness, lodging resistance |
| Nutritional enhancement (biofortification) | Iron- and zinc-rich beans and pearl millet, provitamin A (orange-fleshed sweet potato, Golden Rice) |
| Agronomic suitability | Mechanical harvestability, determinate growth, reduced shattering, herbicide tolerance |
| Reduced antinutritional factors | Low glucosinolate canola, low-gossypol cottonseed, low-alkaloid lupin |

### Historical Development

| Period | Development |
| --- | --- |
| About 10,000 years ago | **Domestication** of crops through unconscious and conscious selection (for example loss of seed shattering and seed dormancy) |
| Pre-1900 | Landrace selection and farmer-led improvement |
| 1866 / 1900 | Mendel's laws published and rediscovered; basis for hybridization breeding |
| 1908–1909 | Shull and East demonstrated **inbreeding depression and heterosis** in maize, leading to hybrid maize |
| 1920s–1930s | Quantitative genetics (Fisher, Wright, Haldane); double-cross and then single-cross hybrids |
| 1940s–1960s | **Green Revolution**: semi-dwarf wheat (Norman Borlaug and colleagues, using *Rht* genes from Norin 10) and rice (IR8, from IRRI) |
| 1927 onward | Induced mutagenesis (Muller, Stadler) |
| 1970s–1980s | Tissue culture, protoplast fusion, RFLP markers |
| 1983–1996 | Transgenic plants; commercial transgenic crops from 1996 |
| 1990s–2000s | QTL mapping, marker-assisted selection, genome sequencing |
| 2001 | Genomic selection concept (Meuwissen and colleagues) |
| 2012 onward | CRISPR-Cas genome editing applied to crops |

### Genetic Foundations

#### Genetic Variation

Variation for selection comes from:

- **Natural variation:** landraces, wild relatives, and existing cultivars held in gene banks
- **Recombination:** crossing parents and recombining alleles
- **Mutation:** spontaneous or induced
- **Polyploidy and chromosomal changes**
- **Transgenesis and genome editing**

#### Phenotype, Genotype, and Environment

$$P = G + E + (G \times E)$$

where $P$ is phenotype, $G$ the genotypic value, $E$ the environmental effect, and $G \times E$ the genotype-by-environment interaction. The phenotypic variance is:

$$\sigma^2_P = \sigma^2_G + \sigma^2_E + \sigma^2_{GE}$$

Genetic variance can be partitioned further:

$$\sigma^2_G = \sigma^2_A + \sigma^2_D + \sigma^2_I$$

where $\sigma^2_A$ is **additive variance** (average effects of alleles; the part reliably transmitted to offspring), $\sigma^2_D$ is **dominance variance**, and $\sigma^2_I$ is **epistatic (interaction) variance**.

#### Heritability

**Broad-sense heritability** is the proportion of phenotypic variance that is genetic:

$$H^2 = \frac{\sigma^2_G}{\sigma^2_P}$$

**Narrow-sense heritability** is the proportion due to additive effects:

$$h^2 = \frac{\sigma^2_A}{\sigma^2_P}$$

Narrow-sense heritability determines the response to selection in most breeding schemes. Heritability is a property of a trait in a particular population and environment, not a fixed constant of the trait.

#### Response to Selection (Breeder's Equation)

$$R = h^2 \cdot S$$

where $R$ is the response to selection (change in mean in the next generation) and $S$ is the **selection differential** (difference between the mean of selected parents and the population mean). Using selection intensity $i$ and phenotypic standard deviation $\sigma_P$:

$$S = i \cdot \sigma_P \quad \Rightarrow \quad R = i \cdot h^2 \cdot \sigma_P$$

Genetic gain per year divides by the cycle length $L$ (in years):

$$\Delta G = \frac{i \cdot h^2 \cdot \sigma_P}{L}$$

**Worked example:** A wheat population has mean yield 5.0 t/ha. Selected parents average 6.0 t/ha, and $h^2 = 0.4$.

$$S = 6.0 - 5.0 = 1.0 \text{ t/ha}, \qquad R = 0.4 \times 1.0 = 0.4 \text{ t/ha}$$

The next generation mean is expected to be about 5.4 t/ha. The estimate assumes the heritability applies and ignores effects such as inbreeding and environmental differences between generations.

#### Heterosis

**Heterosis (hybrid vigor)** is the superiority of an F1 hybrid over its parents. Two main genetic hypotheses are **dominance** (favorable dominant alleles from each parent mask deleterious recessive alleles) and **overdominance** (heterozygotes outperform both homozygotes at a locus). Pseudo-overdominance and epistasis also contribute. The relative contributions vary by trait and species [Inference].

$$\text{Mid-parent heterosis (\%)} = \frac{F_1 - MP}{MP} \times 100, \qquad MP = \frac{P_1 + P_2}{2}$$



$$\text{Better-parent heterosis (\%)} = \frac{F_1 - BP}{BP} \times 100$$

**Example:** $P_1 = 6$, $P_2 = 8$, $F_1 = 10$ t/ha. $MP = 7$, so mid-parent heterosis $= \frac{10-7}{7} \times 100 \approx 42.9\%$ and better-parent heterosis $= \frac{10-8}{8}\times 100 = 25\%$.

**Inbreeding depression** is the reduction in fitness and yield upon inbreeding of normally outcrossing species, and is the converse of heterosis.

### Breeding Systems by Reproduction Mode

| Feature | Self-pollinated | Cross-pollinated | Asexually propagated |
| --- | --- | --- | --- |
| Typical crops | Wheat, rice, barley, soybean, groundnut, tomato, chickpea | Maize, rye, sunflower, sugar beet, many forage grasses, brassicas | Potato, sugarcane, banana, cassava, sweet potato, grapes, fruit trees |
| Natural outcrossing | Typically under about 5% (varies) | Often high | Not required |
| Genetic structure | Homozygous lines | Heterozygous, random-mating populations | Heterozygous clones |
| Inbreeding depression | Absent or slight | Severe | Not applicable; heterozygosity preserved by cloning |
| Cultivar type | Pure line | Open-pollinated, synthetic, or hybrid | Clone |
| Principal methods | Pure-line selection, pedigree, bulk, SSD, backcross, DH | Mass selection, recurrent selection, hybrids, synthetics | Clonal selection, hybridization followed by clonal propagation |

#### Mode of Pollination and Controlled Crossing

**Controlled crossing** requires:

1. **Emasculation:** removing anthers before dehiscence (manual in wheat, rice, and soybean; hot-water treatment and suction in rice).
2. **Bagging:** covering the flower to prevent contamination.
3. **Pollination:** dusting with pollen from the male parent.
4. **Tagging and recording:** labeling the cross.

Emasculation can be avoided with **male sterility** systems (cytoplasmic male sterility, genic male sterility, chemical hybridizing agents) or **self-incompatibility** (used in *Brassica*).

### Germplasm and Genetic Resources

**Germplasm** is the living genetic material (seeds, tissues, clones) that carries a species' heredity. Sources are organized in the following gene pools (Harlan and de Wet):

| Gene pool | Description | Accessibility |
| --- | --- | --- |
| Primary (GP1) | Cultivated forms and compatible wild or weedy forms | Easy crossing; fully fertile hybrids |
| Secondary (GP2) | Related species that cross with difficulty | Partial sterility; may need bridging or embryo rescue |
| Tertiary (GP3) | Distant relatives and other genera | Requires embryo rescue, chromosome engineering, or biotechnology |

**Conservation approaches:**

- **Ex situ:** seed banks (typically dry at about −18 °C), field gene banks (for vegetatively propagated crops), in vitro collections, and cryopreservation. Examples include the CGIAR gene banks and the Svalbard Global Seed Vault.
- **In situ and on-farm:** conserving populations in natural habitats or farmer fields.

Descriptors (passport, characterization, and evaluation data) allow breeders to find useful accessions. **Core collections** (a small sample capturing most of the diversity) make large collections manageable. Access is governed by frameworks such as the International Treaty on Plant Genetic Resources for Food and Agriculture (ITPGRFA) and the Nagoya Protocol.

### Conventional Breeding Methods

#### Introduction and Acclimatization

Introducing cultivars or lines from other regions can directly provide a variety suitable for local conditions, or provide parental material. Plant quarantine controls pests and diseases carried on introduced material.

#### Selection Methods

**Mass selection.** Individual plants with desirable phenotypes are selected from a heterogeneous population, and their seeds are bulked to form the next generation. It is simple and inexpensive, and works best for highly heritable, easily observed traits. Without pollination control, only the female parent is selected.

**Pure-line selection (self-pollinated crops).** Individual plants are selected from a landrace and progeny-tested separately. This approach, formalized by Johannsen (1903), is effective only in the initial heterogeneous population because within a pure line, further variation is environmental. Once the best line is identified, it is increased and released.

**Clonal selection.** Superior clones are selected from a population of an asexually propagated crop and multiplied. Selected clones can be subject to bud sport selection.

#### Hybridization and Segregation Breeding for Self-Pollinated Crops

```mermaid
flowchart TD
    A["Select parents P1 and P2 with complementary traits"] --> B["Cross P1 x P2 to produce F1"]
    B --> C["Self F1 to produce F2: maximum segregation"]
    C --> D["Select within segregating generations F2 to F5 or F6"]
    D --> E["Progeny rows: F5 to F7 lines nearing homozygosity"]
    E --> F["Preliminary yield trials"]
    F --> G["Advanced and multi-location trials"]
    G --> H["Release as pure-line cultivar and seed multiplication"]
```

| Method | Procedure | Advantages | Disadvantages |
| --- | --- | --- | --- |
| **Pedigree** | Individual plants are selected from F2 onward, and records of ancestry are kept; family selection continues each generation | Early elimination of poor material; precise records; good for high-heritability traits | Labor-intensive; requires extensive record keeping |
| **Bulk** | F2 and later generations are grown as a bulk under natural selection or common conditions; individual plants are selected in late generations (about F5 or F6) | Cheap, simple; natural selection works on adaptation | Little control over selection; some genotypes can be lost |
| **Single-seed descent (SSD)** | One seed from each F2 plant is advanced to F5 or F6 (often in greenhouses with multiple generations per year), then lines are evaluated | Rapid generation advance; preserves variation; maximizes variance among lines | Requires many plants; no selection during advance |
| **Doubled haploid (DH)** | F1 gametes yield haploids that are chromosome-doubled, giving completely homozygous lines in one generation | Fastest route to homozygosity; efficient selection | Needs a DH protocol for the species; some selection of gametes is possible |
| **Backcross** | Hybrid is repeatedly crossed to a recurrent parent to recover its genome | Transfers one or a few traits precisely | Requires donor trait to be simply inherited; linkage drag |

#### Backcross Breeding

Backcross breeding transfers a trait (for example a resistance gene) from a **donor parent** into an elite **recurrent parent**. After each backcross, the expected proportion of the recurrent parent genome rises:

$$\text{RP genome proportion after } n \text{ backcrosses} = 1 - \left(\tfrac{1}{2}\right)^{n+1}$$

where $n$ counts backcrosses to the recurrent parent following the initial cross (F1 contains 50% RP genome).

| Generation | Expected RP genome |
| --- | --- |
| F1 ($n=0$) | 50% |
| BC1 ($n=1$) | 75% |
| BC2 ($n=2$) | 87.5% |
| BC3 ($n=3$) | 93.75% |
| BC4 ($n=4$) | 96.875% |
| BC5 ($n=5$) | 98.4375% |
| BC6 ($n=6$) | 99.21875% |

These are averages for unlinked loci and not for the region linked to the donor gene, where **linkage drag** (co-transfer of undesirable donor alleles near the target gene) can persist over many generations. Using flanking markers in **marker-assisted backcrossing (MABC)** can reduce linkage drag and reach recurrent parent genome recovery in fewer generations, about BC2 to BC3 with background selection.

For recessive traits, progeny testing or selfing is required between backcrosses to track the gene. For dominant genes, selection is done directly at each cycle.

```python
# Expected recurrent-parent (RP) genome recovery by backcross generation
for n in range(0, 7):
    rp = 1 - 0.5 ** (n + 1)
    label = "F1" if n == 0 else f"BC{n}"
    print(f"{label}: {rp*100:.3f}% RP genome")
```

**Output**

```plaintext
F1: 50.000% RP genome
BC1: 75.000% RP genome
BC2: 87.500% RP genome
BC3: 93.750% RP genome
BC4: 96.875% RP genome
BC5: 98.438% RP genome
BC6: 99.219% RP genome
```

#### Breeding Cross-Pollinated Crops

**Population improvement through recurrent selection:**

| Scheme | Principle |
| --- | --- |
| Simple recurrent selection | Select superior plants, intermate them, and repeat |
| Recurrent selection for general combining ability (GCA) | Test selected plants for combining ability with a broad-based tester; recombine superior parents |
| Recurrent selection for specific combining ability (SCA) | Test with an inbred tester to improve SCA |
| Reciprocal recurrent selection (RRS) | Two populations are improved simultaneously, each tested as a tester on the other (exploiting heterotic patterns) |
| Half-sib and full-sib family selection | Families evaluated and recombined based on performance |

**Synthetic varieties** are formed by intermating a limited number of selected parents (inbreds or clones); seed from open-pollination is used for subsequent generations. Synthetic variety performance depends on the number of parents and their combining ability.

**Composite varieties** are mixtures of many lines or populations, without testing for combining ability.

#### Hybrid Breeding

Hybrids exploit heterosis. The process:

```mermaid
flowchart TD
    A["Source population"] --> B["Develop inbred lines by selfing or DH"]
    B --> C["Evaluate combining ability using testcrosses"]
    C --> D["Identify heterotic groups and best parent pairs"]
    D --> E["Produce F1 hybrid seed in isolation fields using male sterility or detasseling"]
    E --> F["Multi-location yield trials"]
    F --> G["Commercial hybrid release; farmers buy new seed each season"]
```

**Types of hybrids in maize:**

| Hybrid type | Cross | Notes |
| --- | --- | --- |
| Single cross | A × B | Highest uniformity and yield; expensive seed because inbreds produce low seed yield (although modern inbreds are better) |
| Three-way cross | (A × B) × C | Hybrid seed produced on a vigorous F1 mother; moderate cost |
| Double cross | (A × B) × (C × D) | Cheaper seed; less uniform; largely replaced by single crosses in developed countries |
| Top cross | Inbred or variety × open-pollinated variety | Simpler method for development |

**Combining ability.** *General combining ability (GCA)* is the average performance of a line in a series of hybrid combinations, reflecting mainly additive effects. *Specific combining ability (SCA)* is the deviation of a particular cross from expected values based on GCA, reflecting dominance and epistasis.

$$Y_{ij} = \mu + g_i + g_j + s_{ij} + e_{ij}$$

where $Y_{ij}$ is the mean performance of the cross between line $i$ and line $j$, $\mu$ is the general mean, $g_i$ and $g_j$ are the GCA effects, $s_{ij}$ is the SCA effect, and $e_{ij}$ is the error.

**Male sterility systems for hybrid seed production:**

| System | Mechanism | Example |
| --- | --- | --- |
| Cytoplasmic male sterility (CMS) | Maternally inherited mitochondrial genes cause male sterility; restorer (*Rf*) genes in nuclear genome restore fertility | Three-line system in rice (A, B, and R lines), sorghum, sunflower, pearl millet |
| Genic male sterility | Nuclear recessive genes cause sterility | Used in some crops |
| Environment-sensitive genic male sterility (EGMS) | Fertility depends on temperature (TGMS) or photoperiod (PGMS) | Two-line hybrid rice |
| Chemical hybridizing agents (CHA) | Chemicals induce male sterility | Wheat |
| Self-incompatibility | Genetic pollen rejection | *Brassica* hybrid seed production |
| Mechanical (detasseling) | Removal of tassels of female rows | Maize |

#### Polyploidy Breeding

- **Autopolyploids** (chromosome doubling within a species) are induced with colchicine or oryzalin. Examples include seedless triploid watermelon (produced by crossing a tetraploid with a diploid) and triploid banana.
- **Allopolyploids** result from interspecific hybridization plus chromosome doubling. Examples include **triticale** (wheat × rye) and the natural allopolyploid bread wheat ($2n = 6x = 42$, genomes AABBDD).
- Ploidy changes can increase organ size, but can also reduce fertility.

#### Wide Hybridization and Introgression

Genes from wild relatives can be introduced by interspecific crosses, with **embryo rescue** where post-zygotic barriers cause embryo abortion. Examples include *Lr* and *Sr* resistance genes from wild relatives of wheat and the *Mi-1* nematode resistance gene from *Solanum peruvianum* in tomato. Chromosome-engineering approaches and repeated backcrossing limit linkage drag.

### Mutation Breeding

**Mutation breeding** induces random genetic changes using mutagens, followed by selection.

| Mutagen type | Examples | Notes |
| --- | --- | --- |
| Physical | Gamma rays (for example from Co-60), X-rays, fast neutrons, ion beams | Mutations include deletions and rearrangements |
| Chemical | Ethyl methanesulfonate (EMS), sodium azide, nitrosoguanidine | EMS typically produces point mutations (G/C to A/T transitions) |

Mutagen doses are chosen by the **LD50** (lethal dose that kills about 50% of the treated population) or related measures such as growth reduction (GR50). Typical practice treats seeds and grows the **M1** generation (usually chimeric and not selected for recessive mutations). Self-pollination in **M2** exposes recessive mutations, and selection and stabilization continue through M3 onward.

Mutation breeding has released thousands of cultivars worldwide, as documented in the FAO/IAEA Mutant Variety Database, including semi-dwarf rice and barley and the Rio Red grapefruit. In many jurisdictions, mutation-bred varieties are not classified as GMOs, though rules depend on the regulatory framework.

**TILLING** (Targeting Induced Local Lesions IN Genomes) combines chemical mutagenesis with high-throughput detection of point mutations in target genes (reverse genetics).

### Biotechnological Tools in Breeding

#### Molecular Markers and Marker-Assisted Selection

**Molecular markers** are DNA polymorphisms that serve as landmarks of genotype.

| Marker type | Characteristics |
| --- | --- |
| RFLP | Co-dominant; labor-intensive; early marker system |
| RAPD | Dominant; low reproducibility |
| AFLP | Many loci per assay; dominant |
| SSR (microsatellite) | Co-dominant; highly polymorphic; widely used |
| SNP | Abundant, co-dominant, high-throughput; the dominant modern marker |
| KASP and TaqMan assays | Targeted SNP genotyping platforms |

**Marker-assisted selection (MAS)** uses markers linked to target genes to select plants at the seedling stage or without phenotyping. Variants:

- **Marker-assisted backcrossing (MABC):** introgressing a gene while recovering the recurrent parent genome.
- **Gene pyramiding:** stacking several resistance genes (for example multiple blast or bacterial blight resistance genes in rice) to obtain more durable resistance.
- **Marker-assisted recurrent selection (MARS).**

MAS is most useful for traits that are costly or difficult to phenotype, expressed late, or controlled by few major genes. Markers must be validated in the breeding population because linkage with a gene may break down through recombination.

#### QTL Mapping and GWAS

**Quantitative trait loci (QTL)** are genomic regions contributing to variation in a quantitative trait. QTL mapping in biparental populations (F2, RILs, DH) and **genome-wide association studies (GWAS)** in diverse panels link markers to phenotypes. GWAS exploits historical recombination, so resolution is higher than in biparental mapping, but population structure and relatedness must be controlled to avoid false positives.

#### Genomic Selection

**Genomic selection (GS)** predicts the breeding value of an individual from genome-wide markers using a model trained on individuals with both genotype and phenotype data (the training population).

$$\mathbf{y} = \mathbf{1}\mu + \mathbf{Z}\mathbf{g} + \mathbf{e}$$

where $\mathbf{y}$ is the vector of phenotypes, $\mu$ is the mean, $\mathbf{Z}$ is the marker matrix, $\mathbf{g}$ is the vector of marker effects, and $\mathbf{e}$ is the residual. Methods include **ridge regression BLUP (rrBLUP)**, **GBLUP**, **Bayesian** methods (BayesA, BayesB, BayesCπ, Bayesian LASSO), and machine learning approaches.

**Prediction accuracy** depends on training population size, relationship between training and selection candidates, marker density, heritability, and trait architecture. GS reduces cycle length by allowing selection before phenotyping and is especially useful for complex traits controlled by many small-effect loci.

The genetic gain per unit time is often expressed by the extended breeder's equation:

$$\Delta G = \frac{i \cdot r \cdot \sigma_A}{L}$$

where $r$ is the selection accuracy (correlation between predicted and true breeding values), $\sigma_A$ is additive genetic standard deviation, and $L$ is the cycle length.

#### Speed Breeding and Rapid Generation Advance

Extended photoperiod (for example 22 hours of light), controlled temperatures, and optimized conditions can allow several generations per year in many long-day and day-neutral crops (such as wheat, barley, chickpea, and canola). Immature seed harvest and embryo rescue can shorten cycles further. Effectiveness depends on species and genotype.

#### Doubled Haploids

Anther and microspore culture, wide crosses with chromosome elimination (for example *Hordeum bulbosum* in barley, maize with haploid inducer lines), and chromosome doubling (colchicine) produce homozygous lines in one generation. Doubled haploids shorten breeding cycles and improve selection efficiency, as they remove the need for multiple generations of selfing.

#### Tissue Culture in Breeding

Tissue culture supports embryo rescue, in vitro selection, somatic hybridization, haploid production, micropropagation of parental stock, and regeneration of transformed or edited cells. It does not directly change genetics but supports other methods.

#### Genetic Engineering

Transgenic breeding introduces genes (from the same species, a different species, or synthetic constructs) by **Agrobacterium-mediated transformation** or **particle bombardment**.

```mermaid
flowchart TD
    A["Identify and clone gene of interest"] --> B["Design construct: promoter, gene, terminator, selectable marker"]
    B --> C["Transform plant cells by Agrobacterium or biolistics"]
    C --> D["Select and regenerate transgenic plants in tissue culture"]
    D --> E["Molecular characterization: copy number, insertion site, expression"]
    E --> F["Contained greenhouse and field testing"]
    F --> G["Biosafety assessment and regulatory approval"]
    G --> H["Introgress event into elite cultivars and commercial release"]
```

Examples: **Bt crops** (expressing *Bacillus thuringiensis* Cry proteins against insect pests), herbicide-tolerant crops (for example glyphosate tolerance through CP4 EPSPS), virus-resistant papaya (coat protein), and **Golden Rice** (provitamin A biosynthesis). Regulation varies by country, and requires environmental and food safety assessment. Concerns include gene flow, pest resistance evolution (managed by refuge strategies and gene pyramiding), and socioeconomic issues; these should be evaluated case by case.

#### Genome Editing

Sequence-specific nucleases (ZFNs, TALENs, and especially **CRISPR-Cas** systems) create targeted double-strand breaks. Repair by error-prone non-homologous end joining (NHEJ) generates indels (insertions or deletions) that can knock out genes, while homology-directed repair, **base editing**, and **prime editing** allow more precise changes.

| Feature | Conventional transgenesis | Genome editing |
| --- | --- | --- |
| Change introduced | Insertion of foreign DNA at random sites | Targeted modification at specific loci |
| Possible final product | Contains transgene | Can be transgene-free after segregation of the editor construct |
| Regulatory status | Regulated as GMO in most jurisdictions | Varies; several countries exempt certain edited products with no foreign DNA |
| Examples | Bt cotton | Waxy maize, reduced-gluten wheat lines, high-oleic soybean oil, powdery mildew-resistant wheat (*TaMLO* edits) |

Efficiency depends on delivery and regeneration capacity. Off-target edits should be evaluated.

### Breeding for Specific Traits

#### Disease and Pest Resistance

| Resistance type | Description | Features |
| --- | --- | --- |
| Vertical (qualitative, race-specific) | Controlled by one or few major genes (R genes) following the gene-for-gene relationship | Complete resistance to certain pathogen races; can be overcome when the pathogen evolves new virulence |
| Horizontal (quantitative, partial) | Controlled by many genes with small effects | Often race-non-specific and more durable; incomplete protection |
| Adult-plant resistance | Expressed at later growth stages | Used in wheat rust resistance, for example *Lr34* and *Yr18* |
| Non-host resistance | Resistance of a whole species to a pathogen | Basis for transferring genes across species |

Breeders increase durability by **gene pyramiding**, **multilines** (mixtures of lines each with different resistance genes), **cultivar mixtures**, and rotation of resistance genes.

Resistance to insects can arise from **antixenosis** (non-preference), **antibiosis** (adverse effects on the insect), and **tolerance** (plant withstands damage).

#### Abiotic Stress Tolerance

Complex traits typically controlled by many loci with strong genotype-by-environment interaction. Approaches include:

- Direct selection in managed stress environments (drought plots with controlled irrigation)
- Secondary traits (canopy temperature, stay-green, root architecture, anthesis-silking interval in maize)
- QTL and genomic prediction
- Introgression of major tolerance genes, for example *SUB1A* (submergence tolerance), *Saltol* (salinity tolerance in rice), and *Pup1* (phosphorus uptake)

#### Quality and Nutrition

- **Biofortification:** conventional breeding of iron and zinc in beans, pearl millet, wheat, and rice, and provitamin A in cassava, maize, and sweet potato (HarvestPlus programs).
- **Oil quality:** high-oleic sunflower and soybean, canola low in erucic acid and glucosinolates.
- **Protein:** quality protein maize with the *opaque-2* mutation (modified with genetic modifiers to restore kernel hardness).
- **Processing quality:** gluten strength in wheat, amylose content in rice, malting quality in barley.

### Field Evaluation and Statistics

#### Stages of a Breeding Program

```mermaid
flowchart LR
    A["Define breeding objectives and product profile"] --> B["Assemble germplasm and choose parents"]
    B --> C["Create variation by crossing, mutation, or transformation"]
    C --> D["Selection in early generations"]
    D --> E["Preliminary yield trials: few locations, many entries"]
    E --> F["Advanced multi-location trials across seasons"]
    F --> G["Stability and quality analysis"]
    G --> H["Variety registration and release"]
    H --> I["Seed multiplication: breeder, foundation, certified"]
    I --> J["Farmer adoption and feedback"]
```

#### Experimental Design

| Design | Use |
| --- | --- |
| Completely randomized design (CRD) | Homogeneous conditions such as greenhouse |
| Randomized complete block design (RCBD) | Field trials with moderate heterogeneity |
| Alpha-lattice and other incomplete block designs | Large numbers of entries; control of field variability |
| Augmented design | Early generations with unreplicated entries and replicated checks |
| Split-plot design | Factors with different plot sizes, such as irrigation and genotype |

Good designs use **replication**, **randomization**, and **local control (blocking)**. Spatial analysis and mixed models improve accuracy when field gradients occur.

#### Genotype-by-Environment Interaction and Stability

When relative performance of genotypes changes across environments, $G \times E$ occurs. Strategies include testing in multiple environments (**multi-environment trials, METs**), identifying **mega-environments**, and quantifying stability with:

- **Finlay-Wilkinson regression:** regression of genotype performance on environmental mean; slope near 1 indicates average stability
- **Eberhart-Russell model:** regression coefficient $b_i$ and deviation from regression $S^2_{di}$
- **AMMI** (Additive Main effects and Multiplicative Interaction) and **GGE biplot** analyses

Heritability on an entry-mean basis for multi-environment data:

$$H^2 = \frac{\sigma^2_G}{\sigma^2_G + \frac{\sigma^2_{GE}}{e} + \frac{\sigma^2_\varepsilon}{re}}$$

where $e$ is the number of environments and $r$ is the number of replicates per environment. More environments and replicates raise heritability on a mean basis.

#### Selection Index

When several traits are targeted, a **selection index** combines them into a single score:

$$I = b_1 x_1 + b_2 x_2 + \dots + b_k x_k$$

where $x_k$ are trait values and $b_k$ are weights (derived from genetic variances and covariances and economic weights in the Smith-Hazel index). Alternative approaches are independent culling levels and tandem selection, which tend to be less efficient than an index.

### Variety Release, Seed Systems, and Protection

**Variety release pathway:**

1. Multi-location testing (often at least two to three seasons).
2. **DUS testing:** Distinctness, Uniformity, and Stability, required for registration and protection.
3. **VCU testing:** Value for Cultivation and Use (required in many countries).
4. Official release and notification.

**Seed classes (typical):** breeder seed → foundation seed → registered seed → certified seed. Seed certification maintains genetic purity, physical purity, germination, and health standards. Hybrid cultivars require annual seed production, whereas pure-line varieties allow farmer-saved seed (subject to legal restrictions on protected varieties).

**Intellectual property:** Plant variety protection (UPOV Convention) and, in some countries, utility patents provide breeders with rights. Farmers' rights and breeders' exemptions (use of protected varieties to breed new ones) vary by jurisdiction.

### Participatory and Modern Breeding Approaches

- **Participatory plant breeding (PPB) and participatory variety selection (PVS):** farmers take part in setting objectives, selecting, and evaluating material; improves adoption in marginal environments.
- **Product profiles and market-led breeding:** breeding programs begin with target product profiles that define required traits based on farmer and consumer demand.
- **Breeding data management:** pedigree, phenotypic, and genotypic databases, and digital phenotyping (drones, imaging sensors, high-throughput phenotyping platforms).
- **Optimal contribution selection and genetic diversity management:** controls inbreeding while making gain.
- **Climate-resilient breeding:** targeting heat, drought, salinity, and shifting pest and disease patterns.

### Achievements

| Crop | Example of progress |
| --- | --- |
| Wheat and rice | Semi-dwarf cultivars (*Rht* and *sd1* genes) enabled high responsiveness to fertilizer and reduced lodging, the core of the Green Revolution |
| Maize | Yield increases of several-fold in the 20th century in major producing countries through hybrids and improved management |
| Cotton | Bt cotton reduced insecticide use against bollworms in many regions |
| Potato | Late blight resistance introgressed from wild *Solanum* species |
| Cassava | Cassava mosaic disease resistance (*CMD2*) |
| Sweet potato | Orange-fleshed varieties raising vitamin A intake |
| Brassicas | Canola with low erucic acid and glucosinolates |

Yield improvement reflects breeding as well as agronomy, fertilizers, irrigation, and crop protection; partitioning these contributions requires careful analysis, and estimates vary by crop and region.

### Challenges and Limitations

| Challenge | Explanation |
| --- | --- |
| Narrow genetic base | Intensive selection from limited parents reduces diversity and increases genetic vulnerability to new pests |
| Linkage drag | Undesirable genes co-transferred with desirable ones |
| Genotype-by-environment interaction | Complicates selection and variety recommendations |
| Long breeding cycles | Perennials and trees take many years per generation |
| Evolving pathogens | Resistance genes can be overcome |
| Complex traits | Yield, drought tolerance, and quality are polygenic and environment-dependent |
| Regulatory and public acceptance issues | Especially for transgenic and genome-edited crops |
| Intellectual property and access | Balancing incentives for innovation and farmer access |
| Climate change | Shifts target environments faster than breeding cycles in some crops |

### Practical Example: Designing a Rust-Resistant Wheat Program

**Objective:** Develop a high-yielding wheat cultivar adapted to a target region with resistance to stripe rust (*Puccinia striiformis* f. sp. *tritici*).

1. **Define the product profile:** Yield target, maturity window, grain quality class, and rust resistance level.
2. **Select parents:** An elite adapted line (recurrent parent) and a donor carrying a durable adult-plant resistance gene (for example *Yr18* in combination with other slow-rusting genes).
3. **Cross and generate F1.** Verify true F1 hybrids using SNP markers.
4. **Advance by SSD or DH** to F5 (or DH lines) in a greenhouse or speed breeding facility.
5. **Marker screening:** Use KASP markers for target genes to select lines carrying the resistance genes.
6. **Phenotype in disease nurseries:** Evaluate lines in a rust "hot spot" under artificial inoculation with mixed races to score severity and infection type.
7. **Yield trials:** Preliminary yield trials in an alpha-lattice design with checks, followed by multi-location advanced trials.
8. **Analysis:** Use mixed models with BLUPs, AMMI or GGE biplots for stability, and selection indices combining yield, rust score, and quality.
9. **Release:** Complete DUS and VCU testing, then multiply seed.

### Practical Example: Estimating Expected Gain

```python
import math

def expected_gain(h2, i, sigma_p, cycle_years=1.0):
    """Breeder's equation: response per cycle and per year."""
    r_per_cycle = i * h2 * sigma_p
    return r_per_cycle, r_per_cycle / cycle_years

# Selection of top 10% of a population (i about 1.755 for normal distribution)
h2 = 0.35
i = 1.755
sigma_p = 0.8   # t/ha, phenotypic standard deviation
for L in (4.0, 2.0):  # conventional versus accelerated cycle length in years
    per_cycle, per_year = expected_gain(h2, i, sigma_p, L)
    print(f"Cycle {L:.0f} yr: gain per cycle = {per_cycle:.3f} t/ha, per year = {per_year:.3f} t/ha/yr")
```

**Output**

```plaintext
Cycle 4 yr: gain per cycle = 0.491 t/ha, per year = 0.123 t/ha/yr
Cycle 2 yr: gain per cycle = 0.491 t/ha, per year = 0.246 t/ha/yr
```

Halving the cycle length doubles the annual gain if the other parameters remain unchanged. In practice, shortening cycles through speed breeding or genomic selection may alter $h^2$, accuracy, or selection intensity, so the gains are not automatically doubled.

### Common Misconceptions

- **Hybrid does not mean genetically modified.** Hybrid seed comes from controlled crosses between inbred lines; genetic modification involves recombinant DNA techniques or genome editing.
- **Heritability is not the same as genetic determinism.** It describes variance in a population and environment, not the degree to which a trait is "genetically fixed" in an individual.
- **Selection does not create variation.** It sorts existing variation; new variation comes from mutation, recombination, or introduced genes.
- **Mutation breeding is not genetic engineering.** It induces random mutations, whereas engineering uses targeted transfer or modification.
- **Hybrid seed cannot be saved for reliable performance.** F2 plants segregate, losing uniformity and heterosis.
- **Marker-assisted selection does not replace field testing.** Phenotypic evaluation in target environments remains essential.

### Conclusion

Plant breeding systematically creates and selects genetic variation to produce cultivars suited to human needs and environments. The choice of method follows the crop's reproductive biology: pure-line and segregating-population methods for self-pollinated crops, population improvement and hybrids for cross-pollinated crops, and clonal selection for vegetatively propagated crops. Quantitative genetics, expressed through heritability and the breeder's equation, predicts progress, and tools such as molecular markers, genomic selection, doubled haploids, speed breeding, transgenics, and genome editing increase accuracy and shorten cycles. Rigorous multi-environment evaluation, careful germplasm management, and attention to genetic diversity sustain long-term gains.

**Related Topics**

- Quantitative genetics: variance components, QTL analysis, and mixed models
- Genomic selection models and breeding program optimization
- Hybrid seed production and male sterility systems
- Plant tissue culture and doubled haploid technology
- Genome editing (CRISPR-Cas) in crop improvement
- Genetically modified crops: development, biosafety, and regulation
- Plant genetic resources and gene bank management
- Plant pathology and host-pathogen coevolution
- Seed technology, certification, and variety protection
- Climate-resilient crop breeding and phenotyping technologies
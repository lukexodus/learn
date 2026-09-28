## Species Concepts


### Overview

Species concepts are the theoretical frameworks biologists use to define what constitutes a "species" — the fundamental unit of biological classification and evolutionary study. Despite species being a foundational concept throughout biology, there is no single universally agreed-upon definition; different species concepts emphasize different criteria (reproductive compatibility, evolutionary lineage, ecological niche, phylogenetic distinctiveness), and the choice of concept can affect species delimitation, especially in taxonomically difficult groups.

### Why Multiple Species Concepts Exist

**Key Points**

- The diversity of species concepts reflects genuine biological complexity: different modes of reproduction (sexual vs. asexual), different rates and patterns of speciation, and different available data types (morphological, genetic, ecological, behavioral) make a single universal criterion difficult to apply consistently across all of life
- Species concepts are not necessarily mutually exclusive competitors for a single "correct" answer; many are complementary, emphasizing different aspects of the species-formation process (reproductive isolation, ecological distinctiveness, phylogenetic history) that often — but not always — coincide in practice
- The practical consequences of different species concepts are most apparent in "gray zone" cases: recently diverged populations, hybridizing lineages, asexual organisms, and fossil taxa, where different concepts can yield different species boundaries

### The Biological Species Concept (BSC)

**Definition**

Proposed and popularized by Ernst Mayr (1942): species are groups of actually or potentially interbreeding natural populations that are reproductively isolated from other such groups.

**Key Points**

- The historically dominant species concept in evolutionary biology, particularly for sexually reproducing eukaryotes, and directly grounded in population genetic theory (reproductive isolation determines the boundary of a shared gene pool)
- **Strengths**: directly operationalizes the concept of a species as an independently evolving gene pool, connects naturally to population genetics theory (gene flow, $F_{ST}$, population structure) covered throughout this syllabus, and provides a clear theoretical link to the process of speciation as the evolution of reproductive isolating mechanisms
- **Limitations**: inapplicable to asexual and (strictly) self-fertilizing organisms, which do not form interbreeding populations in the required sense; difficult to apply to fossil taxa, since reproductive compatibility cannot be directly observed in extinct organisms; does not cleanly handle cases of partial reproductive isolation, hybridization, or ring species (populations connected by a geographic chain of interbreeding neighbors, where the two end populations cannot interbreed)

### The Phylogenetic Species Concept (PSC)

**Definition**

Defines a species as the smallest diagnosable monophyletic (or, in some formulations, the smallest identifiable) cluster of individuals sharing a pattern of ancestry and descent, distinguishable from other such clusters by at least one fixed diagnostic character.

**Key Points**

- Emphasizes phylogenetic distinctiveness and diagnosability (a unique, fixed combination of character states) rather than reproductive isolation as the defining criterion
- **Strengths**: applicable to asexual organisms and fossil taxa (unlike the BSC), directly compatible with molecular phylogenetic methods and increasingly available genomic diagnostic data, and does not require direct evidence of reproductive isolation
- **Limitations**: tends to recognize a substantially larger number of species than the BSC when applied to the same underlying biological variation (since even minor, diagnostic geographic variants can qualify as distinct phylogenetic species), a phenomenon sometimes termed "taxonomic inflation"; the precise threshold of diagnosability required can be somewhat subjective

### The Ecological Species Concept

**Definition**

Defines a species as a lineage (or set of closely related lineages) occupying a distinct ecological niche, with natural selection maintaining phenotypic and genetic cohesion within the niche and divergence between niches.

**Key Points**

- Emphasizes ecological niche differentiation as the primary cohesive and diversifying force, connecting directly to the ecological genetics and local adaptation framework and to ecological speciation theory
- Can accommodate cases where ecological divergence proceeds without complete reproductive isolation (e.g., some ecologically differentiated populations that retain limited interbreeding capacity), which the strict BSC would not classify as fully distinct species

### The Evolutionary Species Concept

**Definition**

Proposed by George Gaylord Simpson (later refined by E.O. Wiley): a species is a single lineage of ancestor-descendant populations that maintains its own identity from other such lineages and has its own unitary evolutionary role and tendencies.

**Key Points**

- Explicitly incorporates a temporal, lineage-based perspective, framing species as extended entities through evolutionary time (from origin to extinction or further splitting), rather than as a snapshot criterion applied only to contemporary populations
- Considered by some to be a broader, more inclusive conceptual framework that other species concepts (BSC, PSC, ecological) can be understood as specific operational criteria for identifying the boundaries of evolutionary lineages in different contexts (sexual organisms, fossils, ecologically distinct populations, respectively)

### The Cohesion Species Concept

**Key Points**

- Proposed by Alan Templeton: defines species based on the mechanisms that maintain genetic and phenotypic cohesion within a lineage, explicitly incorporating both genetic exchangeability (gene flow, relevant to the BSC) and ecological/demographic exchangeability (niche similarity, relevant to the ecological species concept) as complementary cohesion-maintaining mechanisms
- Attempts to synthesize reproductive and ecological criteria into a single integrated framework, rather than treating them as competing alternative concepts

### Comparison of Major Species Concepts

| Concept | Primary Criterion | Applies to Asexual Taxa | Applies to Fossils |
| --- | --- | --- | --- |
| Biological (BSC) | Reproductive isolation | No | No |
| Phylogenetic (PSC) | Diagnosable monophyly | Yes | Yes |
| Ecological | Distinct ecological niche | Yes | Limited |
| Evolutionary | Independent lineage through time | Yes | Yes |
| Cohesion | Genetic + ecological exchangeability | Partial | Limited |

```mermaid
flowchart TD
    A["What defines a species boundary?"] --> B["Reproductive isolation (BSC)"]
    A --> C["Diagnosable monophyly (PSC)"]
    A --> D["Distinct ecological niche (Ecological)"]
    A --> E["Independent evolutionary lineage through time (Evolutionary)"]
    A --> F["Genetic + ecological cohesion (Cohesion)"]
    B --> G["Different concepts often but not always agree"]
    C --> G
    D --> G
    E --> G
    F --> G
```

### Problematic Cases for Species Delimitation

#### Ring Species

**Key Points**

- A ring species consists of a chain of geographically adjacent populations, each capable of interbreeding with its immediate neighbors, connected in a ring around a geographic barrier, but where the two populations meeting at the "far end" of the ring (where the chain closes) are reproductively isolated and do not interbreed despite being connected via a continuous chain of interbreeding neighbors
- Presents a direct conceptual challenge to the BSC's implicit assumption of discrete, non-overlapping reproductive compatibility boundaries, since reproductive isolation in a ring species is not a simple binary property but rather a spatially continuous gradient
- Classic (though some historically cited examples have faced subsequent revision/reinterpretation upon closer study) examples include *Ensatina* salamanders in California and greenish warblers (*Phylloscopus trochiloides*) around the Tibetan plateau

#### Hybridization and Hybrid Zones

**Key Points**

- Extensive hybridization between recognized species (producing fertile or partially fertile offspring) challenges strict BSC application, since the BSC's criterion of reproductive isolation is not strictly binary in many natural hybridizing systems
- **Hybrid zones** — geographic regions where genetically distinct populations meet, mate, and produce hybrid offspring, often maintained by a balance between dispersal/interbreeding and selection against hybrids (a "tension zone") — are extensively studied as natural laboratories for understanding the genetics of reproductive isolation and the process of speciation
- Introgression (the transfer of genetic material between hybridizing lineages through repeated backcrossing) can produce genomic patterns that complicate simple bifurcating species-tree models, requiring more complex phylogenetic network approaches (relevant to, though distinct from, the ancestral recombination graph concept covered under coalescent theory)

#### Asexual and Clonal Organisms

**Key Points**

- Many bacteria, archaea, and some eukaryotes (including some plants and invertebrates) reproduce predominantly or exclusively asexually/clonally, for which the BSC's interbreeding criterion is inapplicable
- Species delimitation in these groups typically relies on phylogenetic, ecological, or genomic diagnosability criteria instead, and in some microbial contexts, the very applicability of a discrete species concept has been questioned given extensive horizontal gene transfer blurring lineage boundaries

#### Cryptic Species

**Key Points**

- **Cryptic species** are genetically and reproductively distinct lineages that are morphologically difficult or impossible to distinguish using traditional taxonomic characters, increasingly revealed through molecular phylogenetic and genomic data (a phenomenon sometimes termed "cryptic species discovery")
- Highlights a key practical distinction between species concepts (a theoretical definition of what a species is) and species delimitation methods (the practical/operational criteria and data used to identify species boundaries in specific study systems), since molecular data has substantially expanded the toolkit available for delimiting cryptic diversity beyond what morphology-based BSC or PSC application alone could achieve

### Molecular Species Delimitation Methods

**Key Points**

- Modern species delimitation increasingly integrates multi-locus or genome-wide molecular data with explicit statistical/phylogenetic methods, including coalescent-based species delimitation approaches (directly connecting to coalescent theory covered earlier in this syllabus) that formally model the genealogical process of lineage divergence to statistically test alternative species boundary hypotheses
- **DNA barcoding** (typically using standardized marker regions, e.g., the mitochondrial COI gene in animals) provides a widely used, though methodologically distinct and more operationally oriented, approach to rapid species-level diagnosis, particularly useful for large-scale biodiversity surveys
- Genomic approaches increasingly allow direct empirical assessment of gene flow, divergence time, and reproductive isolation extent between candidate lineages, providing more rigorous, quantitative tests of species boundary hypotheses than traditional morphology-based approaches alone

### Species Concepts and the Study of Speciation

**Key Points**

- The choice of species concept has direct implications for how the process of speciation itself is studied and measured: the BSC naturally frames speciation as the evolution of reproductive isolating mechanisms (the focus of the biological/genetic study of speciation, covered in subsequent syllabus topics), while the PSC and ecological concepts can recognize species-level distinctiveness as having arisen at earlier or different stages of the divergence process
- This has motivated the concept of a **"speciation continuum"** — recognizing that populations progress gradually from panmictic, fully interbreeding status through partial reproductive isolation and ecological differentiation toward complete reproductive isolation, rather than instantaneously crossing a discrete species boundary — providing a more nuanced framework than any single species concept's binary categorization alone

### Practical Taxonomic and Conservation Implications

**Key Points**

- Species concept choice has direct, non-trivial practical consequences: conservation prioritization, legal protection status (e.g., under endangered species legislation), and biodiversity estimation all depend on how species boundaries are drawn, meaning the choice between a more "splitting" concept (e.g., strict PSC application, often recognizing more species) versus a more "lumping" approach (e.g., BSC application emphasizing interbreeding potential) can have substantial applied consequences
- Taxonomic inflation (the proliferation of newly recognized species driven partly by increased use of diagnosability-based concepts and increased molecular data availability) is an actively debated issue with direct relevance to conservation resource allocation

### Summary: No Single "Correct" Species Concept

**Key Points**

- Most contemporary evolutionary biologists view the multiplicity of species concepts not as a failure to converge on a single correct definition, but as a reflection of the genuinely complex, multidimensional, and often continuous nature of the speciation process itself
- Practical species delimitation in any given study system typically requires selecting the concept(s) and operational criteria best suited to the specific biological characteristics of the group under study (reproductive mode, available data types, evolutionary history), rather than applying a single universal standard across all of life

**Related Topics**

- Population Structure and Fixation Index
- Ecological Genetics and Local Adaptation
- Coalescent Theory (Coalescent-Based Species Delimitation)
- Convergent Evolution (Cryptic Species and Diagnosability)
- Reproductive Isolation and Modes of Speciation
- Hybrid Zones and Introgression
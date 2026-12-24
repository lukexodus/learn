## Levels of Selection


### Overview

Levels of selection theory addresses the question of at which biological level(s) — gene, cell, individual organism, group, or species — natural selection primarily operates. While the individual organism is the traditional focus of Darwinian selection, evolutionary biologists have debated whether selection can also act meaningfully at sub-organismal levels (genes, genomes, cell lineages) and supra-organismal levels (groups, species), and how conflicts and alignments between these levels shape evolutionary outcomes.

### The Hierarchy of Selection

**Key Points**

- Selection can, in principle, act at multiple nested biological levels simultaneously: genes/alleles, cell lineages, individual organisms, kin groups, social groups, and species/clades
- A trait's evolutionary fate depends on the net balance of selective forces across all levels at which it has fitness consequences
- Levels-of-selection theory examines both when selection at a given level dominates outcomes and when selection at different levels comes into conflict

```mermaid
flowchart TD
    A["Gene/Allele"] --> B["Cell Lineage"]
    B --> C["Individual Organism"]
    C --> D["Kin Group / Deme"]
    D --> E["Population / Species"]
    A -.->|"Selfish genetic elements"| A
    C -.->|"Traditional Darwinian focus"| C
    D -.->|"Kin selection, multilevel models"| D
    E -.->|"Species selection (contested)"| E
```

### Gene-Level Selection

**Definition**

The view, most prominently associated with George C. Williams (1966) and later popularized by Richard Dawkins (1976, *The Selfish Gene*), that the gene (or more precisely, the "replicator") is the fundamental unit upon which selection acts, with organisms serving as temporary "vehicles" for gene propagation.

**Key Points**

- Genes that increase their own replication/transmission relative to alternative alleles at the same locus tend to increase in frequency, regardless of net effect on organismal fitness in some cases
- Provides a parsimonious framework unifying kin selection (via inclusive fitness, gene copies in relatives), reciprocal altruism, and standard individual selection under a single "gene's-eye view"
- Most standard population genetics theory (allele frequency change, selection coefficients) is formally gene-level, even when commonly described in terms of organismal fitness effects

#### Selfish Genetic Elements

**Key Points**

- **Transposable elements (transposons)**: DNA sequences capable of copying/moving themselves within a genome, sometimes with neutral or deleterious effects on the host organism, yet favored by selection because they increase their own copy number
- **Meiotic drive / segregation distorters**: alleles that bias their own transmission above the Mendelian expectation of 50% during meiosis or gametogenesis, even when this reduces overall organismal fitness (e.g., reduced sperm viability)
- **Cytoplasmic male sterility genes** (in plants) and **Wolbachia-mediated reproductive manipulation** (in insects): elements that bias reproduction toward their own transmission (e.g., via the maternally inherited cytoplasm) at a cost to host reproductive function
- These phenomena illustrate genuine **intragenomic conflict**: selection at the gene level favoring a variant that is selected against at the organismal level

### Cell-Level Selection

**Key Points**

- Within multicellular organisms, cell lineages can, in principle, be selected for faster replication, sometimes to the detriment of the whole organism
- **Cancer** is frequently framed as a case of cell-level selection "escaping" organismal-level regulatory constraints: somatic mutations that increase a cell lineage's proliferation rate can be favored by within-body cellular selection even as they reduce organismal fitness
- Multicellular organisms have evolved numerous mechanisms (apoptosis, immune surveillance, bottlenecked germlines) that can be understood as suppressing cell-level selection in favor of organismal-level coherence

### Individual (Organismal) Selection

**Key Points**

- The traditional and most empirically well-supported level of selection in classical Darwinian and modern evolutionary theory
- Most textbook natural selection models (survival, reproductive success as a function of individual phenotype) operate at this level
- Individual selection is generally considered the dominant force shaping most adaptations, with gene-level and group-level selection invoked to explain specific classes of phenomena (selfish elements, social behavior) that individual-level models alone do not fully account for

### Group Selection

**Definition**

The proposition that selection can act at the level of groups, favoring traits that benefit group survival or reproductive output, potentially at a cost to individuals within the group.

**Key Points**

- Early/naive group selection arguments (e.g., some mid-20th-century proposals that individuals restrain reproduction "for the good of the species") were shown by George Williams and others to be generally vulnerable to invasion by "cheater" individuals who do not pay the cost of the group-beneficial trait, absent specific structuring conditions
- For group selection to be a stable evolutionary force, specific conditions are typically required: strong differential group survival/extinction, limited migration between groups, and sufficient variation in trait frequency among groups (between-group variance exceeding what within-group selection would erode)

#### Multilevel Selection Theory

**Key Points**

- Modern reformulation (D.S. Wilson, E.O. Wilson, and others) partitions total selection into within-group and between-group components, often using the **Price equation**
- Demonstrates that under specific population structures (e.g., trait-group models with temporary group formation, differential group productivity, followed by dispersal and remixing), group-level selection can favor traits that would be disfavored by within-group selection alone
- Considered by many theorists to be **mathematically equivalent** to kin/inclusive-fitness selection under general conditions when relatedness structures groups, though the two frameworks emphasize different causal narratives and remain a subject of ongoing debate regarding their relative explanatory clarity

[Inference: The degree to which multilevel selection represents a genuinely distinct causal process, versus a mathematically equivalent relabeling of kin-selection/inclusive-fitness dynamics, remains actively debated among evolutionary theorists; this is a conceptual/interpretive disagreement rather than a disagreement about the underlying mathematics in most formal treatments.]

### Species Selection

**Definition**

A more speculative and contested proposal (associated with Steven Stanley and elements of the punctuated equilibrium framework) that selection can act at the level of entire species or lineages, based on differential rates of speciation or extinction correlated with species-level traits.

**Key Points**

- Distinguished from "sorting" (differential species survival due to individual-level traits that happen to also affect speciation/extinction rate) versus genuine species-level selection (requiring an "emergent" species-level trait not reducible to the aggregate of individual traits)
- Candidate species-level traits include geographic range size, population structure, and speciation rate itself
- Remains one of the more contested levels in the hierarchy, with ongoing debate over whether clear examples of genuine (as opposed to reducible) species selection exist in the empirical record

### Levels of Selection and Conflict Resolution

**Key Points**

- Evolutionary transitions in individuality (e.g., single-celled to multicellular organisms, solitary to eusocial colonies) are often framed as cases where lower-level selection (among cells, among individuals) becomes substantially suppressed in favor of higher-level unit coherence
- **Conflict resolution mechanisms** — policing behaviors, fair meiosis, single-cell bottlenecks in development — are thought to have evolved specifically to suppress lower-level "selfish" selection that would otherwise undermine the integrity of the higher-level unit
- This framework, developed extensively by Maynard Smith and Szathmáry (*The Major Transitions in Evolution*, 1995), treats the alignment of selection across levels as a key evolutionary achievement rather than a given

### The Price Equation as a Unifying Tool

**Key Points**

- George Price's covariance-based equation provides a general mathematical framework capable of partitioning total evolutionary change into components attributable to selection at different specified levels (e.g., within-group and between-group covariance terms)
- Widely used in modern levels-of-selection and multilevel selection literature to formally decompose selection processes, avoiding some of the definitional ambiguity present in earlier verbal formulations of group selection debates

### Summary Comparison Across Levels

| Level | Example Phenomenon | Selection Favors | Note |
| --- | --- | --- | --- |
| Gene | Transposon proliferation, meiotic drive | Element's own transmission | Can conflict with organismal fitness |
| Cell | Cancer, somatic cell lineage competition | Faster-replicating cell lineages | Suppressed by organismal-level mechanisms |
| Individual | Most classical adaptations | Individual survival/reproduction | Dominant, best-supported level |
| Group | Cooperative behavior, group-beneficial traits | Group survival/productivity | Requires specific structural conditions |
| Species | Differential speciation/extinction rates | Species-level persistence/diversification | Most contested/speculative level |

### Relationship to Kin Selection and Inclusive Fitness

**Key Points**

- Kin selection theory can be viewed as a specific, well-supported instance of multilevel selection reasoning, where relatedness structures the "groups" (kin groups) across which between-group and within-group selection act
- Hamilton's Rule and the Price equation are formally interconvertible under standard assumptions, illustrating the broader point that gene-level, individual-level (via inclusive fitness), and group-level (via multilevel selection) framings can often describe the same underlying evolutionary dynamics from different vantage points

### Practical and Interpretive Implications

**Key Points**

- Levels-of-selection thinking clarifies apparent evolutionary paradoxes: traits that appear maladaptive at the individual level (segregation distorters, some cancer-suppression trade-offs) may be readily explained once the correct level of selection is identified
- Provides the conceptual foundation for understanding intragenomic conflict, developmental constraints on cell proliferation, and the evolutionary stability of cooperation and multicellularity
- Encourages precise specification of the unit(s) and level(s) at which a given selective process is proposed to act, rather than treating "natural selection" as a single undifferentiated force

**Related Topics**

- Kin Selection and Inclusive Fitness
- Selfish Genetic Elements and Meiotic Drive
- Major Transitions in Evolution (Maynard Smith & Szathmáry)
- Price Equation and Multilevel Selection
- Evolution of Multicellularity and Cancer as Cell-Level Selection
- Species Selection and Macroevolution
- Sexual Selection
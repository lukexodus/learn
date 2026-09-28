## Three Dimensional Genome Mapping

### Overview

Three-dimensional genome mapping encompasses the experimental and computational methods used to determine how genomic DNA is spatially organized within the nucleus — capturing physical contacts between genomic loci, chromatin loop structures, and large-scale nuclear compartmentalization. These approaches, collectively often called **chromosome conformation capture (3C)-based methods**, together with complementary imaging techniques, have transformed understanding of genome folding from a largely inferred concept into a directly measurable and quantifiable feature of genome biology.

### Key Points

- **Chromosome Conformation Capture (3C)** and its derivatives (4C, 5C, Hi-C, ChIA-PET) use proximity ligation to convert physical DNA contacts into sequencing-detectable ligation products.
- **Hi-C** provides genome-wide, all-versus-all contact maps and remains the workhorse technique for mapping TADs, loops, and A/B compartments.
- Protein-centric methods (**ChIA-PET, HiChIP**) map contacts mediated specifically by a protein of interest (e.g., CTCF, cohesin, RNA Pol II).
- **Imaging-based methods** (FISH, super-resolution microscopy, ORCA) provide direct, single-cell spatial visualization, complementing population-averaged sequencing approaches.
- **Single-cell Hi-C** and related methods reveal substantial cell-to-cell heterogeneity in genome folding masked by bulk/population-averaged assays.
- Computational analysis of contact matrices identifies structural features including **TAD boundaries**, **loop anchors**, and **compartment domains**.

### Core Principle: Proximity Ligation

Most 3D genome mapping methods share a common underlying strategy based on crosslinking, fragmenting, and re-ligating spatially proximal DNA.

```mermaid
flowchart TD
    A["Live cells crosslinked (formaldehyde) to fix spatial DNA-DNA contacts"] --> B["Chromatin fragmented (restriction enzyme or sonication)"]
    B --> C["Proximity ligation: spatially close DNA ends joined together"]
    C --> D["Crosslinks reversed; DNA purified"]
    D --> E["Ligation junctions identified via PCR or sequencing"]
    E --> F["Contact frequency data reconstructed"]
```

### 3C (Chromosome Conformation Capture)

- The original method, developed to measure the contact frequency between **two specific, pre-selected genomic loci**.
- After proximity ligation, quantitative PCR with locus-specific primers determines the relative abundance of the ligation product between the two loci of interest, as a proxy for spatial proximity.
- **Limitation**: requires prior knowledge of both loci; a "one-vs-one" approach, not suitable for unbiased genome-wide discovery.

### 4C (Circular Chromosome Conformation Capture)

- Extends 3C to a **"one-vs-all"** approach: identifies all genomic regions contacting a single locus of interest ("viewpoint" or "bait").
- Uses inverse PCR and high-throughput sequencing to capture the full spectrum of contacts made by the bait locus genome-wide.
- Useful for detailed characterization of the interaction landscape around a specific gene, enhancer, or regulatory element.

### 5C (Chromosome Conformation Capture Carbon Copy)

- A **"many-vs-many"** approach, using multiplexed ligation-mediated amplification to simultaneously interrogate contacts among a large, pre-selected set of loci within a defined genomic region.
- Provides higher resolution than Hi-C within a targeted region but does not offer unbiased, genome-wide coverage.

### Hi-C

Hi-C extended the proximity ligation concept to a fully genome-wide, unbiased, **"all-vs-all"** scale, enabling comprehensive mapping of chromatin contacts across the entire genome in a single experiment.

**Key protocol steps:**

```mermaid
flowchart TD
    A["Crosslink cells (formaldehyde)"] --> B["Digest chromatin with restriction enzyme"]
    B --> C["Fill in overhangs with biotinylated nucleotides"]
    C --> D["Blunt-end proximity ligation"]
    D --> E["Reverse crosslinks; purify DNA"]
    E --> F["Shear DNA and pull down biotinylated ligation junctions (streptavidin beads)"]
    F --> G["Construct sequencing library; paired-end sequencing"]
    G --> H["Map reads to genome; build genome-wide contact matrix"]
```

**Data output and interpretation:**

- Produces a genome-wide **contact matrix**, typically visualized as a heatmap where axes represent linear genomic position and color intensity reflects contact frequency between corresponding bins.
- Resolution depends on sequencing depth and restriction enzyme choice, ranging from coarse (Mb-scale, revealing compartments) to fine (kb-scale, revealing individual loops and TAD boundaries) in deeply sequenced experiments.
- Reveals hallmark structural features: **A/B compartments** (plaid checkerboard pattern), **TADs** (square-shaped high-contact-frequency blocks along the diagonal), and **loops** (focal points of enriched contact frequency, often visible as discrete "dots" in the matrix).

**Conceptual Hi-C contact matrix:**

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 400 400">
<text x="200" y="20" text-anchor="middle" font-size="14" font-weight="bold">Hi-C Contact Matrix Features (svg_diagram)</text>
<rect x="50" y="50" width="300" height="300" fill="#fff" stroke="#000" stroke-width="1" />
<line x1="50" y1="50" x2="350" y2="350" stroke="#000" stroke-width="1" stroke-dasharray="2,2" />
<rect x="60" y="60" width="80" height="80" fill="#2b6cb0" opacity="0.5" />
<text x="70" y="105" font-size="8" fill="#fff">TAD 1</text>
<rect x="150" y="150" width="90" height="90" fill="#c53030" opacity="0.5" />
<text x="165" y="200" font-size="8" fill="#fff">TAD 2</text>
<circle cx="230" cy="70" r="6" fill="#2f855a" />
<text x="240" y="65" font-size="8" fill="#2f855a">Loop (dot)</text>
<rect x="260" y="260" width="80" height="80" fill="#805ad5" opacity="0.5" />
<text x="270" y="305" font-size="8" fill="#fff">TAD 3</text>
</svg>

### Protein-Centric 3D Mapping Methods

Standard Hi-C captures all chromatin contacts indiscriminately. Protein-centric methods incorporate an immunoprecipitation step to enrich specifically for contacts mediated by a protein of interest.

**ChIA-PET (Chromatin Interaction Analysis by Paired-End Tag sequencing):**

- Combines chromatin immunoprecipitation with proximity ligation to map long-range interactions mediated by a specific protein (commonly CTCF, cohesin subunits, or RNA Polymerase II).
- Reveals protein-anchored loop structures genome-wide.

**HiChIP:**

- A more sensitive and material-efficient variant combining in situ Hi-C with chromatin immunoprecipitation, generally requiring substantially less starting material than ChIA-PET.
- Commonly used to map cohesin-, CTCF-, or H3K27ac-associated (enhancer-promoter) loops.

### Imaging-Based 3D Genome Methods

While sequencing-based methods provide population-averaged, high-throughput contact data, imaging approaches offer direct spatial visualization, often at single-cell and single-allele resolution.

- **DNA FISH (Fluorescence In Situ Hybridization)**: labels specific genomic loci with fluorescent probes for direct microscopic visualization of physical distance and spatial arrangement.
- **Super-resolution microscopy (STORM, PALM)**: overcomes the optical diffraction limit, enabling visualization of chromatin fiber path and fine-scale folding at nanometer resolution.
- **ORCA (Optical Reconstruction of Chromatin Architecture)** and related multiplexed FISH-imaging approaches: sequentially image many genomic loci within single cells to reconstruct 3D chromatin folding paths directly, complementing and validating Hi-C-derived structural models.

[Inference] Imaging-based and sequencing-based 3D genome methods generally show good qualitative agreement on major structural features (TADs, loops), but some quantitative discrepancies in absolute contact frequencies and structural variability between single-cell imaging and population Hi-C data have been reported, reflecting differences in what each method directly measures (physical distance versus ligation-based contact frequency) as well as underlying cell-to-cell heterogeneity.

### Single-Cell 3D Genome Mapping

- **Single-cell Hi-C**: applies the Hi-C protocol to individual cells, revealing that genome folding is substantially **heterogeneous** between individual cells, with TAD boundaries and loop positions varying considerably from cell to cell, even though population-averaged Hi-C data show consistent, well-defined structural features.
- This heterogeneity supports a model in which **TADs and loops observed in bulk Hi-C represent statistical/probabilistic tendencies** across a cell population, generated by dynamic loop extrusion processes, rather than fixed, uniformly present structures in every individual cell.
- **Multiplexed single-cell imaging methods** provide a complementary, high-throughput single-cell perspective on genome folding heterogeneity.

### Computational Analysis of 3D Genome Data

| Analysis Task | Common Approaches |
| --- | --- |
| TAD boundary calling | Insulation score, directionality index, or hidden Markov model-based algorithms |
| Compartment (A/B) calling | Principal component analysis (PC1) of the normalized contact matrix |
| Loop calling | Algorithms identifying statistically enriched focal contact points (e.g., HiCCUPS) |
| Contact matrix normalization | Iterative correction (ICE) or similar bias-correction methods to account for technical biases (e.g., GC content, mappability, restriction fragment length) |
| 3D structural modeling | Polymer physics-based modeling to infer plausible 3D chromatin conformations consistent with contact frequency data |

[Unverified] The relative accuracy and reproducibility of different TAD-calling and loop-calling algorithms can vary depending on sequencing depth, resolution, and the specific biological system studied, and no single algorithm is universally regarded as definitively superior across all contexts.

### Applications of 3D Genome Mapping

- **Gene regulation studies**: identifying enhancer-promoter loops and how they change during development or disease.
- **Disease variant interpretation**: linking non-coding disease-associated genetic variants (e.g., from GWAS) to their target genes via 3D contact maps, when the variant lies outside the gene's linear vicinity.
- **Cancer genomics**: mapping structural variant-induced disruptions to TAD boundaries that can cause aberrant enhancer-promoter rewiring ("enhancer hijacking").
- **Developmental biology**: tracking genome reorganization during differentiation, reprogramming, and early embryogenesis.
- **Evolutionary genomics**: comparing 3D genome architecture conservation and divergence across species.

### Comparison of Major Methods

| Method | Scale | Resolution | Key Use Case |
| --- | --- | --- | --- |
| 3C | One locus vs. one locus | Single interaction | Validating a specific hypothesized contact |
| 4C | One locus vs. genome | Locus-specific, genome-wide | Characterizing interaction landscape of one region |
| 5C | Many loci vs. many loci (regional) | High, within a targeted region | Fine-mapping a specific genomic region |
| Hi-C | Genome-wide, all-vs-all | Variable (kb to Mb, depth-dependent) | Genome-wide TADs, compartments, loops |
| ChIA-PET / HiChIP | Genome-wide, protein-anchored | Comparable to Hi-C, protein-specific | Protein-mediated loop mapping |
| DNA FISH / ORCA | Single-cell, targeted loci | Direct spatial distance, nanometer-scale | Single-cell validation and heterogeneity assessment |

### Related Topics

- CTCF and cohesin-mediated loop extrusion mechanism
- TAD boundary disruption and enhancer hijacking in disease
- GWAS variant-to-target-gene mapping using 3D genome data
- Single-cell genomics and chromatin heterogeneity
- Super-resolution microscopy techniques in cell biology
- A/B compartment biology and nuclear architecture
- Computational methods for contact matrix normalization and structural inference
- Polymer physics models of chromatin folding
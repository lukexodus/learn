## Spatial Transcriptomics


### Overview and Rationale

Spatial transcriptomics encompasses a family of technologies that measure gene expression while preserving information about where, within an intact tissue section, that expression occurred. Standard single-cell and bulk RNA sequencing require tissue dissociation into a cell suspension, which irreversibly destroys the original spatial arrangement of cells. Spatial transcriptomics addresses this gap, enabling researchers to map gene expression patterns directly onto tissue architecture and study cellular organization, microenvironment, and cell-cell interaction in their native context.

**Key Points**

- Two broad methodological families exist: **sequencing-based (spatial barcoding) methods**, which capture RNA from spatially arrayed positions on a tissue section and identify origin via positional barcodes, and **imaging-based (in situ) methods**, which directly visualize and identify individual transcripts within intact tissue using fluorescence microscopy
- Spatial resolution varies substantially between platforms, ranging from resolution encompassing several to many cells per measured spot, to true single-cell or even subcellular resolution
- Applications include understanding tumor microenvironment organization, tissue development and architecture, cell-cell signaling in situ, and disease-associated tissue remodeling patterns

### Sequencing-Based (Spatial Barcoding) Methods

#### Principle

A tissue section is placed onto a specially prepared substrate (typically a slide) containing a dense array of spatially distinct positions, each bearing oligonucleotide capture probes with a unique positional barcode. RNA released from the overlying tissue (following permeabilization) is captured by these probes, retaining a record of its spatial origin through the barcode sequence.

```mermaid
flowchart TD
    A[Fresh-frozen or fixed tissue section mounted on capture slide] --> B[Tissue permeabilized to release RNA]
    B --> C[RNA binds to spatially barcoded capture probes on slide surface]
    C --> D[Reverse transcription with spatial barcode incorporation]
    D --> E[Library preparation and sequencing]
    E --> F[Demultiplex reads by spatial barcode]
    F --> G[Map gene expression back to original tissue coordinates]
    G --> H[Overlay expression data onto tissue image]
```

**Key Points**

- Because RNA capture occurs across a fixed grid of barcoded positions ("spots"), and each spot on many widely used platforms may underlie multiple cells rather than a single cell, resulting expression data for a given spot represents a mixture of the RNA content of all cells overlapping that spot, requiring computational deconvolution approaches to estimate individual cell type contributions
- Newer generations of spatial barcoding platforms have progressively reduced spot size and increased capture density, moving toward near single-cell or, in some cases, subcellular resolution
- Because sequencing-based methods use standard NGS library preparation and sequencing following spatial capture, they inherit the advantage of being able to detect the whole transcriptome (or at least whatever transcripts the capture chemistry retrieves) without needing to pre-select a specific target gene panel

### Imaging-Based (In Situ) Methods

#### Principle

Individual RNA transcripts are directly visualized within an intact tissue or cell sample using fluorescence microscopy, typically through hybridization of fluorescently labeled probes complementary to target transcripts, followed by imaging and computational decoding of each transcript's identity and precise spatial coordinates.

**Key Points**

- **Single-molecule fluorescence in situ hybridization (smFISH)** and its high-multiplexing extensions use combinatorial labeling strategies, in which each target transcript is assigned a unique temporal or spectral barcode across sequential rounds of hybridization and imaging, allowing many more distinct genes to be distinguished than would be possible using a limited number of simultaneously resolvable fluorescent colors alone
- Multiplexed error-robust FISH (MERFISH) and similar barcoded imaging approaches incorporate error-correcting codes into the combinatorial labeling scheme, allowing detection and correction of individual hybridization errors and improving overall data accuracy
- Because these methods directly image individual molecules rather than relying on library preparation and sequencing, they can achieve true single-molecule, subcellular spatial resolution, but the number of genes that can be simultaneously profiled is generally limited relative to whole-transcriptome sequencing-based approaches, since each additional target gene requires additional imaging rounds or probe design considerations

```mermaid
flowchart TD
    A[Fix and permeabilize tissue/cells] --> B[Hybridize combinatorially barcoded fluorescent probes]
    B --> C[Sequential rounds of imaging and probe stripping/re-hybridization]
    C --> D[Decode combinatorial signal per transcript spot]
    D --> E[Assign transcript identity and precise x-y-z coordinate]
    E --> F[Reconstruct single-molecule resolution expression map]
```

### Comparison: Sequencing-Based vs. Imaging-Based Spatial Methods

| Feature | Sequencing-Based (Barcoding) | Imaging-Based (In Situ) |
| --- | --- | --- |
| Spatial resolution | Historically multi-cell per spot; improving toward single-cell | Single-molecule/subcellular |
| Transcriptome coverage | Whole transcriptome (unbiased) | Targeted gene panel (typically tens to low thousands of genes) |
| Data acquisition | Standard NGS sequencing | Multiple rounds of fluorescence imaging |
| Computational deconvolution needed | Often yes (multi-cell spots) | Generally no (direct single-molecule assignment) |
| Throughput/turnaround | Higher throughput per run | Imaging time scales with number of rounds/genes targeted |

**[Inference]** Because sequencing-based methods offer unbiased whole-transcriptome coverage at the cost of coarser (though improving) spatial resolution, while imaging-based methods offer superior spatial precision at the cost of a more limited, pre-selected gene panel, the choice between approaches in practice often depends on whether the research question requires comprehensive, unbiased transcriptomic discovery (favoring sequencing-based methods) or precise subcellular localization of a defined set of genes of interest (favoring imaging-based methods).

### Integration with Single-Cell RNA Sequencing

**Key Points**

- Because many spatial barcoding platforms capture expression from spots overlying multiple cells, computational integration with a matched dissociated single-cell RNA-seq dataset from the same or similar tissue is commonly used to computationally deconvolve each spot's mixed signal into estimated proportional contributions from known cell types
- This integrative approach combines the comprehensive cell-type resolution of dissociated single-cell sequencing with the spatial context that dissociation itself destroys, providing a more complete picture than either method alone
- As spatial platform resolution has improved toward single-cell and subcellular scale, the necessity of this deconvolution step has diminished for platforms capable of directly resolving individual cells

### Sample Preparation Considerations

**Key Points**

- Tissue can be processed as fresh-frozen sections (generally preserving higher RNA quality but requiring more specialized handling and storage) or formalin-fixed paraffin-embedded (FFPE) sections (compatible with standard clinical pathology archives, but RNA quality/integrity is typically more degraded, which can affect transcript capture efficiency)
- Tissue permeabilization conditions must be carefully optimized for each tissue type to balance sufficient RNA release for capture against excessive diffusion of RNA molecules away from their true point of origin, which would degrade spatial accuracy
- Precise tissue section thickness and orientation are important experimental design considerations, since thicker sections increase the number of distinct cell layers contributing signal to a single spatial position

### Data Analysis Considerations

**Key Points**

- Standard single-cell analysis approaches (normalization, dimensionality reduction, clustering) are commonly adapted for spatial data, with the addition of explicitly spatial analytical methods
- **Spatial domain/niche identification**: Clustering approaches that incorporate both expression similarity and physical proximity to identify spatially coherent tissue regions or microenvironments, rather than clustering purely on expression profile as in standard scRNA-seq
- **Cell-cell communication inference**: Spatial proximity information can be combined with known ligand-receptor gene pair databases to infer likely sites of intercellular signaling within the tissue, an analysis substantially strengthened by direct spatial context compared to inference from dissociated single-cell data alone
- Image registration and alignment (matching the molecular expression data precisely to the underlying histological tissue image) is a foundational computational step enabling accurate overlay and interpretation of results

### Applications

- **Tumor microenvironment characterization**: Mapping the spatial organization of tumor cells, immune infiltrate, and stromal cells within intact tumor tissue sections
- **Developmental biology**: Studying spatially organized gene expression patterns during tissue and organ development
- **Neuroscience**: Mapping the spatial organization of diverse neuronal and glial cell types within brain tissue architecture
- **Disease pathology**: Investigating spatially localized disease processes (e.g., inflammatory foci, fibrotic regions) in a manner directly linked to underlying tissue histology
- **Tissue atlas initiatives**: Contributing spatially resolved data to large-scale efforts cataloging cell types and states across human tissues in their native spatial context

### Related Topics

- Single-cell sequencing methodologies
- Next-generation sequencing platforms
- Functional genomics and gene expression analysis
- Tumor heterogeneity and cancer genomics
- Fluorescence microscopy and imaging techniques
- Bioinformatics methods for high-dimensional and spatial data analysis
- Tissue and cell atlas initiatives
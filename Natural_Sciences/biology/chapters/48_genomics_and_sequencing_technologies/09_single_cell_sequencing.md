## Single Cell Sequencing


### Overview and Rationale

Single-cell sequencing encompasses a family of technologies that profile the genome, transcriptome, epigenome, or other molecular layers of individual cells rather than averaging signal across a bulk population of many cells. Because bulk sequencing approaches report only the population average, they obscure cell-to-cell heterogeneity — differences between individual cells within an ostensibly uniform sample that can reflect distinct cell types, cell states, or rare subpopulations of critical biological importance.

**Key Points**

- Bulk sequencing cannot distinguish whether an observed expression level reflects uniform moderate expression across all cells or a bimodal mix of high- and non-expressing cells, a distinction single-cell approaches directly resolve
- Applications span discovery and characterization of cell types and states in complex tissues, developmental trajectory reconstruction, tumor heterogeneity analysis, and immune repertoire profiling
- The field has progressed from initial single-cell genome/transcriptome sequencing of individually isolated cells toward massively parallel, droplet- and well-based platforms capable of profiling thousands to millions of cells per experiment

### Core Technical Challenge: Amplification from Minimal Starting Material

**Key Points**

- A single cell contains only a small amount of RNA (commonly on the order of picograms) and, for DNA, only two copies of most genomic loci (in a diploid cell), requiring substantial amplification before sufficient material is available for standard sequencing library preparation
- This extreme amplification requirement introduces technical noise (amplification bias, dropout of low-abundance transcripts) that is a defining technical challenge distinguishing single-cell from bulk sequencing methodology, and much of single-cell technology development has focused on minimizing this noise

### Single-Cell Isolation Strategies

**Key Points**

- **Fluorescence-activated cell sorting (FACS)**: Individual cells are sorted directly into separate wells (e.g., of a 96- or 384-well plate) based on fluorescent labeling, providing precise, low-throughput isolation with the option to select specific cell populations of interest by marker expression
- **Microfluidic droplet-based encapsulation**: Individual cells are co-encapsulated with a uniquely barcoded bead in nanoliter-scale water-in-oil droplets, enabling massively parallel processing of thousands of cells simultaneously in a single run
- **Microwell-based platforms**: Cells settle individually into microscale wells pre-loaded with barcoded capture beads or oligonucleotides, offering an alternative massively parallel approach to droplet encapsulation
- **Laser capture microdissection**: Individual cells (or small regions) are physically excised directly from a tissue section under microscopic visualization, preserving spatial information about the cell's original tissue location

```mermaid
flowchart TD
    A[Dissociate tissue into single-cell suspension] --> B{Isolation method}
    B --> C[FACS - sort individual cells into wells]
    B --> D[Droplet microfluidics - cell + barcoded bead per droplet]
    B --> E[Microwell array - cell + barcode per well]
    C --> F[Reverse transcribe RNA with cell-specific barcode]
    D --> F
    E --> F
    F --> G[Pool all barcoded material and sequence together]
    G --> H[Computationally demultiplex reads by cell barcode]
    H --> I[Reconstruct per-cell expression/genomic profile]
```

### Single-Cell RNA Sequencing (scRNA-seq)

#### Cell Barcoding and Unique Molecular Identifiers (UMIs)

**Key Points**

- Each cell is associated with a unique nucleic acid barcode sequence incorporated during reverse transcription, allowing all sequencing reads originating from that specific cell to be computationally identified and grouped together after pooled sequencing
- **Unique Molecular Identifiers (UMIs)**: Short random sequence tags attached to each individual RNA molecule prior to amplification, allowing PCR amplification duplicates arising from the same original molecule to be computationally collapsed and counted only once, correcting for amplification bias and providing a more accurate estimate of true transcript abundance
- Droplet-based platforms (e.g., commercial systems using bead-based barcoding) have become the dominant approach for large-scale scRNA-seq due to their favorable balance of throughput, per-cell cost, and technical performance

#### Analysis Workflow

**Key Points**

- After sequencing and demultiplexing by cell barcode, reads are aligned and a gene expression count matrix is generated (genes as rows, individual cells as columns)
- Quality control steps filter out low-quality cells (e.g., very low total transcript counts, indicating empty droplets or dying cells) and potential doublets (two cells inadvertently captured together, appearing as a single anomalous "cell" with combined expression signatures)
- Dimensionality reduction techniques (e.g., principal component analysis followed by non-linear embedding methods such as UMAP or t-SNE) project the high-dimensional gene expression data into a lower-dimensional space for visualization and clustering
- Clustering algorithms group cells with similar expression profiles, and clusters are subsequently annotated as specific cell types or states based on expression of known marker genes
- **Trajectory/pseudotime analysis** orders cells along an inferred developmental or differentiation continuum based on their expression profiles, useful for studying dynamic biological processes such as differentiation or activation from a single snapshot of asynchronously progressing cells

### Single-Cell DNA Sequencing

**Key Points**

- Applied to study genomic heterogeneity within a cell population, particularly relevant for characterizing clonal architecture and mutational heterogeneity within tumors, where different cancer cell subpopulations (clones) may carry distinct sets of somatic mutations
- Requires whole-genome amplification methods specifically adapted to minimize amplification bias and allelic dropout from the very limited starting genomic material (two copies per locus in a diploid cell)
- Applications include reconstructing tumor clonal evolution, studying somatic mosaicism in normal tissues, and single-cell copy number variation analysis

### Single-Cell Epigenomic Methods

**Key Points**

- **Single-cell ATAC-seq (scATAC-seq)**: Profiles chromatin accessibility at single-cell resolution, revealing cell-type-specific regulatory element usage that bulk ATAC-seq would average across a heterogeneous population
- **Single-cell bisulfite sequencing**: Profiles DNA methylation patterns at single-cell resolution, relevant for studying epigenetic heterogeneity in development and disease
- These methods share the same core technical challenge as scRNA-seq (extreme amplification from minimal starting material) but applied to DNA-based rather than RNA-based molecular readouts

### Single-Cell Multi-Omics

**Key Points**

- Emerging technologies allow simultaneous measurement of multiple molecular layers from the same individual cell — for example, simultaneous chromatin accessibility and gene expression, or simultaneous surface protein and RNA measurement (e.g., using antibody-oligonucleotide conjugates alongside standard scRNA-seq chemistry)
- Simultaneous multi-modal measurement from the same cell avoids the need to computationally infer correspondence between separately profiled cells from different assays, providing more direct evidence for regulatory relationships between molecular layers
- **[Inference]** As single-cell multi-omics technology continues to mature and decrease in cost, it is generally expected to increasingly supplement or, for some applications, replace single-modality single-cell assays, since simultaneous measurement provides richer per-cell information than any single assay alone, though at generally higher cost and analytical complexity per cell.

### Spatial Transcriptomics (Related Extension)

**Key Points**

- While standard single-cell sequencing dissociates tissue into a cell suspension, losing information about the cells' original spatial arrangement, spatial transcriptomics methods preserve positional context, either by capturing RNA directly from intact tissue sections using spatially barcoded arrays, or by imaging-based approaches that directly visualize individual transcripts in situ
- Spatial approaches are frequently discussed alongside single-cell sequencing as a complementary technology, since combining single-cell resolution with spatial context provides insight into cellular organization and cell-cell interaction within intact tissue architecture that dissociated single-cell approaches cannot capture

### Comparison: Bulk vs. Single-Cell Sequencing

| Feature | Bulk Sequencing | Single-Cell Sequencing |
| --- | --- | --- |
| Resolution | Population average | Individual cell |
| Detects rare subpopulations | No (averaged/diluted out) | Yes |
| Amplification noise | Low (ample starting material) | Higher (minimal starting material) |
| Cost per sample | Lower | Higher (per-cell cost, though decreasing) |
| Typical output | Single expression/genomic profile per sample | Profile matrix across many individual cells |
| Spatial information | Generally absent | Absent unless combined with spatial methods |

### Applications

- Discovery and characterization of novel cell types and states within complex tissues (contributing to large-scale cell atlas initiatives)
- Tumor heterogeneity analysis, including identification of rare resistant or aggressive cell subpopulations within a tumor
- Developmental biology, reconstructing cell differentiation trajectories from progenitor to mature cell states
- Immunology, profiling immune cell diversity, activation states, and antigen receptor repertoires at single-cell resolution
- Combining with CRISPR perturbation (Perturb-seq) to link genetic perturbation directly to single-cell transcriptomic consequence
- Neuroscience, characterizing the extensive cellular diversity of neuronal and glial cell types within the brain

### Related Topics

- Next-generation sequencing platforms
- Functional genomics and CRISPR screens (Perturb-seq)
- RNA sequencing and transcriptomic analysis
- Chromatin immunoprecipitation and epigenomic profiling
- Spatial transcriptomics
- Tumor heterogeneity and cancer genomics
- Bioinformatics methods for high-dimensional data analysis (clustering, dimensionality reduction)
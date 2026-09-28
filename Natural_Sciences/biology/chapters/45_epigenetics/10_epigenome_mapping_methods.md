## Epigenome Mapping Methods


### Overview

Epigenome mapping methods are the experimental and computational techniques used to profile DNA methylation, histone modifications, chromatin accessibility, and three-dimensional genome organization genome-wide. These methods have evolved from low-throughput, locus-specific assays toward high-resolution, genome-wide, and increasingly single-cell approaches, forming the technical foundation of large consortium efforts (e.g., ENCODE, Roadmap Epigenomics, IHEC).

### DNA Methylation Mapping

**Key Points**

**1. Bisulfite sequencing (the gold-standard approach)**

- Sodium bisulfite treatment chemically deaminates unmethylated cytosines to uracil (read as thymine after PCR/sequencing), while 5-methylcytosine (and 5-hydroxymethylcytosine) resist conversion and are read as cytosine.
- **Whole-genome bisulfite sequencing (WGBS)**: provides base-resolution methylation calls genome-wide; considered the reference-standard method, though relatively costly at high sequencing depth for large genomes.
- **Reduced representation bisulfite sequencing (RRBS)**: uses restriction enzyme digestion (e.g., MspI) to enrich for CpG-dense regions before bisulfite conversion and sequencing, reducing cost while still capturing a large fraction of CpG islands and promoter regions, at the expense of genome-wide coverage completeness.
- **Methylation arrays** (e.g., Illumina Infinium arrays): probe-based assays profiling methylation at several hundred thousand pre-selected CpG sites; lower cost and well-suited to large cohort studies, though limited to array-designed probe positions rather than true genome-wide coverage.

**2. Distinguishing 5mC from 5hmC**

- Standard bisulfite sequencing cannot distinguish 5-methylcytosine from 5-hydroxymethylcytosine, since both resist bisulfite conversion similarly.
- **Oxidative bisulfite sequencing (oxBS-seq)**: chemically oxidizes 5hmC to 5-formylcytosine (which then converts like unmethylated C under bisulfite treatment) prior to standard bisulfite sequencing, allowing 5hmC levels to be inferred by comparison with standard BS-seq.
- **TET-assisted bisulfite sequencing (TAB-seq)**: uses recombinant TET enzyme to oxidize 5mC (protected by prior glucosylation of 5hmC) to a form that converts under bisulfite treatment, allowing direct base-resolution mapping of 5hmC.

**3. Enrichment-based methods (non-bisulfite)**

- **MeDIP-seq (methylated DNA immunoprecipitation sequencing)**: uses an antibody against 5-methylcytosine to enrich methylated DNA fragments prior to sequencing; provides lower resolution than bisulfite sequencing but at reduced cost and without bisulfite-induced DNA degradation.
- **MBD-seq**: uses methyl-CpG-binding domain proteins (rather than an antibody) to enrich methylated DNA fragments, functioning similarly to MeDIP-seq.

**4. Long-read, bisulfite-free methylation detection**

- **Nanopore sequencing** and **PacBio single-molecule real-time (SMART) sequencing** can detect base modifications, including 5mC and 5hmC, directly from native DNA based on characteristic signal (current disruption for nanopore; polymerase kinetics for PacBio) without requiring bisulfite conversion, avoiding degradation of DNA and enabling simultaneous long-range haplotype and modification information. [Rapidly maturing technology; base-calling accuracy for modified bases continues to improve across software/hardware versions]

### Diagram: DNA Methylation Mapping Approaches

```mermaid
flowchart TD
    A[Genomic DNA] -->|Bisulfite conversion| B["WGBS: base-resolution, genome-wide"]
    A -->|"Bisulfite + restriction enzyme enrichment"| C["RRBS: CpG-dense regions, reduced cost"]
    A -->|"Bisulfite + fixed probe panel"| D["Methylation array: cohort-scale, targeted CpGs"]
    A -->|"Antibody-based enrichment (no bisulfite)"| E["MeDIP-seq / MBD-seq: lower resolution"]
    A -->|"Oxidative bisulfite (5hmC to 5fC first)"| F["oxBS-seq: infers 5hmC by subtraction"]
    A -->|"TET-assisted (5mC oxidized, 5hmC protected)"| G["TAB-seq: direct 5hmC mapping"]
    A -->|"Native long-read sequencing"| H["Nanopore / PacBio: direct modification calling"]
```

### Histone Modification and Protein-DNA Interaction Mapping

**Key Points**

**1. Chromatin immunoprecipitation followed by sequencing (ChIP-seq)**

- Chromatin is crosslinked (typically with formaldehyde), sheared (by sonication or enzymatic digestion), and immunoprecipitated using an antibody specific to a histone modification (e.g., H3K4me3, H3K27ac, H3K27me3) or a DNA-binding protein (e.g., a transcription factor, Pol II).
- Sequencing of the immunoprecipitated fragments and alignment to the genome generates genome-wide binding/modification profiles, typically visualized as coverage tracks with called "peaks" of enrichment.
- Antibody specificity and quality are critical determinants of ChIP-seq data reliability, and standardized antibody validation guidelines (e.g., from the ENCODE consortium) are widely used to assess suitability for genome-wide profiling.

**2. CUT&RUN and CUT&Tag (lower-input, higher-resolution alternatives)**

- **CUT&RUN (Cleavage Under Targets and Release Using Nuclease)**: uses an antibody to target a Protein A/G-fused micrococcal nuclease to the chromatin site of interest in intact, unfixed nuclei, followed by targeted cleavage and release of the bound fragment; generally offers lower background and requires substantially fewer cells than conventional ChIP-seq.
- **CUT&Tag (Cleavage Under Targets and Tagmentation)**: similarly targets an antibody-guided Protein A/G-Tn5 transposase fusion, which simultaneously cleaves and adds sequencing adapters (tagmentation) at the target site, further simplifying library preparation and enabling single-cell adaptations.
- Both methods have become widely adopted alternatives to traditional ChIP-seq, particularly valuable when input material (cell number) is limited. [Well-established as of recent literature; specific performance comparisons can vary by target protein/modification and experimental optimization]

### Chromatin Accessibility Mapping

**Key Points**

- **ATAC-seq (Assay for Transposase-Accessible Chromatin using sequencing)**: uses a hyperactive Tn5 transposase to simultaneously cleave accessible (nucleosome-depleted) chromatin and insert sequencing adapters; has become the predominant method for genome-wide accessibility profiling due to its relative speed, low input requirement, and technical simplicity compared to earlier accessibility assays.
- **DNase-seq (DNase I hypersensitive site sequencing)**: an earlier-generation method using DNase I digestion to preferentially cleave accessible chromatin regions prior to sequencing; conceptually similar readout to ATAC-seq but with different technical/library preparation requirements.
- **FAIRE-seq (Formaldehyde-Assisted Isolation of Regulatory Elements)**: an older, less commonly used method exploiting differential crosslinking efficiency between nucleosome-bound and nucleosome-depleted DNA.
- ATAC-seq is now broadly favored for most applications, including single-cell adaptations (**scATAC-seq**), due to its favorable balance of technical simplicity, sensitivity, and scalability. [Well-established current consensus in the field]

### Diagram: ChIP-seq / CUT&Tag / ATAC-seq Workflow Comparison

```mermaid
flowchart TD
    A1["ChIP-seq: crosslink chromatin"] --> A2[Sonicate/fragment] --> A3["Antibody immunoprecipitation"] --> A4[Sequence enriched fragments]
    B1["CUT&Tag: intact nuclei, no crosslinking required"] --> B2["Antibody + Protein A/G-Tn5 fusion binds target"] --> B3["Tn5 tagments DNA at target site"] --> B4[Sequence directly]
    C1["ATAC-seq: intact nuclei/cells"] --> C2["Hyperactive Tn5 transposase inserts adapters at accessible chromatin"] --> C3[Sequence directly]
```

### Three-Dimensional Genome Organization Mapping

**Key Points**

- **Hi-C**: a genome-wide chromosome conformation capture method using proximity ligation (crosslinking, restriction digestion or fragmentation, biotin-labeled ligation of spatially proximal DNA ends, and sequencing) to map genome-wide 3D contact frequencies, revealing features such as topologically associating domains (TADs), A/B compartments, and long-range enhancer-promoter loops.
- **ChIA-PET / HiChIP**: combine chromosome conformation capture principles with antibody-based enrichment (e.g., for a specific protein such as CTCF or a histone mark such as H3K27ac), providing protein-centric 3D interaction maps at generally higher resolution and lower input requirement (particularly for HiChIP) than standard Hi-C for interactions involving the targeted factor.
- **Micro-C**: uses micrococcal nuclease digestion (rather than restriction enzymes) to achieve nucleosome-resolution 3D contact mapping, offering finer resolution than standard Hi-C, particularly useful for resolving fine-scale chromatin loop and nucleosome-level interactions. [Increasingly adopted higher-resolution method; specific resolution/cost tradeoffs continue to be refined across published protocols]

### Single-Cell Epigenomic Methods

**Key Points**

- Single-cell adaptations now exist for most major epigenomic assays, including **single-cell ATAC-seq (scATAC-seq)**, **single-cell bisulfite sequencing (scBS-seq)**, and **single-cell CUT&Tag**, enabling resolution of cell-type-specific epigenomic heterogeneity within complex tissues that would otherwise be masked in bulk profiling.
- **Multi-omic single-cell methods** (e.g., combined scRNA-seq + scATAC-seq in the same cell, such as 10x Genomics Multiome) allow direct joint profiling of chromatin accessibility and gene expression from the same individual cells, supporting more direct inference of regulatory relationships between accessible elements and transcriptional output.
- Single-cell epigenomic methods generally involve tradeoffs between per-cell data sparsity (fewer reads/cell than bulk assays) and the ability to resolve cellular heterogeneity, requiring specialized computational approaches (e.g., imputation, clustering-based aggregation) for robust analysis. [General technical tradeoff, broadly acknowledged across single-cell epigenomics literature]

### Comparison Table: Major Epigenome Mapping Methods

| Method | Measures | Resolution | Typical Input Requirement |
| --- | --- | --- | --- |
| WGBS | DNA methylation (5mC + 5hmC combined) | Base-resolution, genome-wide | Moderate-high (µg-range DNA) |
| RRBS | DNA methylation (CpG-dense regions) | Base-resolution, reduced genome coverage | Lower than WGBS |
| ChIP-seq | Histone modifications, TF binding | ~100-300 bp peak resolution | Relatively high (many cells) |
| CUT&RUN / CUT&Tag | Histone modifications, TF binding | Similar or better than ChIP-seq | Low (few thousand cells or fewer) |
| ATAC-seq | Chromatin accessibility | ~Nucleosome-scale | Low (hundreds to thousands of cells) |
| Hi-C | 3D genome contacts | TAD/compartment-scale (finer with deep sequencing) | Moderate-high |
| Micro-C | 3D genome contacts | Nucleosome-scale | Moderate |

### Computational Analysis Considerations

**Key Points**

- Common core computational steps across most methods include: read quality trimming, genome alignment (with specialized bisulfite-aware aligners for methylation data), removal of PCR duplicates, and downstream signal processing (e.g., peak calling for ChIP-seq/ATAC-seq/CUT&Tag using tools such as MACS2, or contact matrix normalization for Hi-C-family data).
- Data integration across multiple epigenomic assay types (e.g., combining ATAC-seq, ChIP-seq for multiple histone marks, and RNA-seq for the same sample or cell type) is commonly used to build integrative chromatin state models (e.g., ChromHMM or similar hidden Markov model-based approaches), classifying the genome into functional chromatin states (e.g., active promoter, active enhancer, heterochromatin, polycomb-repressed).

### Example: Choosing an Appropriate Method

**Example**

A researcher has a rare, low-abundance primary cell population (only a few thousand cells available) and wants to map genome-wide H3K27ac (an active enhancer mark) with high sensitivity and low background.

**Recommended approach:**

- **CUT&Tag** would generally be preferred over conventional ChIP-seq in this scenario, given the low input cell number and the general advantage of CUT&Tag/CUT&RUN-family methods in achieving lower background and requiring substantially fewer cells than standard ChIP-seq protocols.
- If cell number were even more severely limiting, or if simultaneous accessibility information were also desired, a single-cell CUT&Tag or paired multi-omic single-cell approach could be considered, depending on the specific biological question and available budget/expertise.
- [Inference] The final choice would also depend on antibody availability and validated performance for H3K27ac specifically in the CUT&Tag format, which should be confirmed against published validation data or through a pilot experiment before committing to a full-scale study.

### Next Steps

- **Related Topics**:
  - ChromHMM and integrative chromatin state annotation
  - Hi-C data analysis and topologically associating domains (TADs)
  - Single-cell multi-omic integration methods
  - ENCODE and Roadmap Epigenomics consortium data resources
  - Nanopore/PacBio long-read direct base modification detection
  - Peak calling algorithms and ChIP-seq/ATAC-seq data quality metrics
## Functional Genomics


### Overview and Rationale

Functional genomics is the field of molecular biology that seeks to determine the biological function and regulatory role of genes and their products at a genome-wide scale, moving beyond simply cataloging sequence (structural genomics) to understanding what genes do, when and where they are expressed, and how they interact within cellular networks. Rather than studying one gene at a time, functional genomics leverages high-throughput technologies to interrogate gene function, expression, and interaction across the entire genome simultaneously.

**Key Points**

- Functional genomics integrates data from multiple molecular levels: the transcriptome (RNA expression), proteome (protein abundance/modification), epigenome (chromatin state and DNA modifications), and interactome (molecular interactions)
- Approaches broadly divide into **descriptive/observational** methods (measuring what genes and regulatory elements are active in a given condition) and **perturbational** methods (directly manipulating gene function to observe the resulting phenotypic consequence)
- The field draws heavily on the sequencing, genome editing, and bioinformatic technologies developed throughout molecular biology and genomics more broadly, applying them at genome-wide scale rather than to individual genes in isolation

### Transcriptomics

#### RNA Sequencing (RNA-seq)

The dominant modern method for genome-wide gene expression profiling, using next-generation sequencing to quantify RNA transcript abundance across the transcriptome.

```mermaid
flowchart TD
    A[Extract total RNA from sample] --> B[Enrich mRNA - poly-A selection or ribosomal RNA depletion]
    B --> C[Reverse transcribe RNA to cDNA]
    C --> D[Fragment and prepare sequencing library]
    D --> E[Sequence library - NGS platform]
    E --> F[Align reads to reference genome/transcriptome]
    F --> G[Quantify transcript/gene expression levels]
    G --> H[Differential expression analysis between conditions]
```

**Key Points**

- RNA-seq allows not only quantification of known gene expression levels but also discovery of novel transcripts, alternative splicing patterns, gene fusion events, and allele-specific expression
- Expression is typically normalized to account for differences in sequencing depth and transcript length across samples, allowing comparison of relative expression levels both within and between samples
- **Single-cell RNA-seq (scRNA-seq)** extends this approach to individual cells rather than bulk tissue averages, revealing cell-to-cell heterogeneity in gene expression that bulk RNA-seq obscures, and enabling identification of distinct cell types and states within a complex tissue

#### Microarrays (Historical Context)

**Key Points**

- Prior to the widespread adoption of RNA-seq, gene expression profiling relied primarily on microarray technology, using fluorescently labeled cDNA hybridized to a fixed array of known probe sequences representing genes of interest
- Microarrays are limited to detecting transcripts corresponding to pre-designed probes and cannot discover novel or unannotated transcripts, a key limitation relative to sequencing-based approaches, which has led to RNA-seq largely superseding microarrays for most modern applications

### Epigenomics and Chromatin Profiling

**Key Points**

- **Chromatin immunoprecipitation sequencing (ChIP-seq)**: Maps genome-wide binding sites of transcription factors and locations of specific histone modifications (see Chromatin Immunoprecipitation)
- **ATAC-seq (Assay for Transposase-Accessible Chromatin using sequencing)**: Uses a hyperactive transposase to simultaneously fragment and tag accessible (open) chromatin regions with sequencing adapters, providing a genome-wide map of regulatory element accessibility with comparatively simple sample preparation and low input material requirements
- **DNA methylation profiling** (e.g., via bisulfite sequencing): Maps genome-wide patterns of cytosine methylation, a key epigenetic mark associated with gene silencing and regulatory element activity
- **Hi-C and related chromosome conformation capture methods**: Map three-dimensional genome organization and long-range chromatin interactions, revealing physical contacts between distant regulatory elements and their target genes

### Perturbational Approaches

#### RNA Interference (RNAi)

Uses small RNA molecules (siRNA or shRNA) to trigger sequence-specific degradation of complementary mRNA transcripts, achieving gene knockdown (partial reduction of expression) rather than complete genetic knockout.

**Key Points**

- RNAi-based knockdown was historically the dominant method for large-scale, pooled loss-of-function screening prior to the widespread adoption of CRISPR-based screening approaches
- A key limitation is incomplete knockdown (since the target mRNA is degraded rather than the gene disrupted at the DNA level) and a documented tendency toward off-target effects from partial sequence complementarity to unintended transcripts

#### CRISPR-Based Functional Screens

As detailed in dedicated CRISPR screening methodology, pooled CRISPR knockout (CRISPR-KO), interference (CRISPRi), and activation (CRISPRa) screens allow systematic, genome-wide perturbation of gene function, with phenotypic readouts ranging from simple proliferation/survival to single-cell transcriptomic profiling (Perturb-seq).

**Key Points**

- CRISPR-based approaches have largely supplanted RNAi for large-scale functional screening due to improved specificity and, for CRISPR-KO, the ability to achieve complete rather than partial loss of function
- CRISPRi/CRISPRa screening in particular has become valuable for functional genomics because it allows tunable, reversible modulation of gene expression without introducing DNA double-strand breaks

### Protein-Level Functional Genomics

**Key Points**

- **Proteomics** (typically mass spectrometry-based) directly measures protein abundance, post-translational modifications, and, via specialized workflows, protein-protein interactions at proteome-wide scale, providing a functional readout closer to the ultimate molecular effector of most gene products than transcript abundance alone
- **Protein-protein interaction mapping** at genome/proteome scale (e.g., large-scale yeast two-hybrid screens or affinity purification-mass spectrometry studies) has been used to construct genome-wide interactome maps, revealing the network context in which individual gene products function
- Reporter gene and protein tagging approaches (see Reporter Genes and Protein Tagging) provide targeted, gene-by-gene functional and localization information that complements genome-wide proteomic surveys

### Integrative Functional Genomics

**Key Points**

- Because no single data type fully captures gene function, integrative approaches combine multiple functional genomic data layers — for example, correlating chromatin accessibility (ATAC-seq) with transcription factor binding (ChIP-seq) and downstream gene expression change (RNA-seq) to build a more complete mechanistic model of gene regulation
- **Multi-omics integration** has become an increasingly central methodological theme in functional genomics, driven both by the proliferation of distinct high-throughput assay types and by the recognition that regulatory mechanisms typically involve coordinated changes across multiple molecular layers simultaneously
- **[Inference]** As single-cell multi-omics technologies (capable of simultaneously profiling, for example, chromatin accessibility and gene expression from the same individual cell) continue to mature, they are generally expected to further improve the resolution at which regulatory relationships can be inferred, compared to correlating separate bulk-level assays performed on different cell populations.

### Large-Scale Functional Genomics Consortia

**Key Points**

- The **ENCODE (Encyclopedia of DNA Elements) Project** systematically catalogs functional elements across the human (and other) genomes, integrating transcription factor binding, chromatin accessibility, histone modification, and transcript data across many cell types and conditions
- The **Roadmap Epigenomics Project** and related international efforts extended systematic epigenomic profiling across a broad range of human tissue and cell types
- The **Genotype-Tissue Expression (GTEx) Project** systematically catalogs gene expression and its relationship to genetic variation (expression quantitative trait loci, eQTLs) across many human tissues, linking genomic variation to functional regulatory consequence
- These large reference datasets are widely used as background functional annotation resources, supporting interpretation of variants and regulatory elements identified in individual research studies

### Comparison of Key Functional Genomics Data Types

| Data Type | Assay | Primary Information Captured |
| --- | --- | --- |
| Transcriptome | RNA-seq | Gene/transcript expression levels, splicing, novel transcripts |
| Chromatin accessibility | ATAC-seq | Open/regulatory-accessible genomic regions |
| Protein-DNA binding | ChIP-seq | Transcription factor/histone modification locations |
| DNA methylation | Bisulfite sequencing | Epigenetic silencing marks |
| 3D genome structure | Hi-C | Long-range chromatin interactions, regulatory element-gene contacts |
| Loss/gain of function | CRISPR screens, RNAi | Direct phenotypic consequence of gene perturbation |
| Protein abundance/interaction | Mass spectrometry-based proteomics | Protein-level functional output, interaction networks |

### Applications

- Identifying genes and regulatory elements causally responsible for disease phenotypes, complementing genetic association studies
- Characterizing cell-type-specific and condition-specific gene regulatory programs during development and in disease states
- Drug target discovery and mechanism-of-action studies, using perturbational screens to identify genes whose modulation affects a disease-relevant phenotype
- Building comprehensive regulatory network models linking genomic variation to gene expression and ultimately to phenotype
- Annotating the functional consequence of non-coding genetic variants identified through genome-wide association studies

### Related Topics

- CRISPR screens and genome-wide perturbational genomics
- Chromatin immunoprecipitation and epigenomic profiling
- Reporter genes and protein tagging
- Next-generation sequencing platforms
- Single-cell sequencing methodologies
- ENCODE Project and genome annotation
- Comparative genomics and evolutionary functional inference
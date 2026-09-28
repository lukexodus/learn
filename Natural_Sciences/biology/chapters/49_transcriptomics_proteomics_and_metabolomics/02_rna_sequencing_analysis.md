## RNA Sequencing Analysis


### Overview

RNA sequencing (RNA-seq) is a high-throughput sequencing-based approach for profiling the transcriptome — the complete set of RNA transcripts present in a sample at a given time. Unlike hybridization-based microarrays, RNA-seq directly sequences cDNA fragments derived from RNA, yielding digital read counts that enable discovery of novel transcripts, precise quantification across a wide dynamic range, and detection of splice variants, fusion genes, and allele-specific expression.

### Experimental Workflow

**Key Points**

- **RNA extraction and QC**: Total RNA is isolated and quality-assessed (RIN score) prior to library preparation; degraded RNA compromises downstream data quality.
- **RNA selection/depletion**:
  - Poly(A) selection enriches for mature, polyadenylated mRNA (captures most protein-coding transcripts but excludes non-polyadenylated RNAs).
  - Ribosomal RNA (rRNA) depletion removes the highly abundant rRNA (~80-90% of total RNA) while retaining both coding and non-coding transcripts, useful for degraded samples (e.g., FFPE) or non-coding RNA studies.
- **Fragmentation and cDNA synthesis**: RNA is fragmented (or fragmented after cDNA conversion), then reverse-transcribed into double-stranded cDNA.
- **Adapter ligation and library amplification**: Sequencing adapters are ligated to fragment ends; PCR amplification enriches the library, followed by size selection.
- **Strand-specific library preparation**: Preserves information about which DNA strand the original transcript was derived from, important for accurately quantifying antisense transcripts and overlapping genes.
- **Sequencing**: Performed on high-throughput short-read platforms (e.g., Illumina) as single-end or paired-end reads; paired-end reads improve mapping accuracy and enable detection of splice junctions and structural events.

### Bioinformatic Analysis Pipeline

**Example**

1. **Raw read quality control**: Assessment of per-base quality scores, adapter contamination, and GC content distribution (e.g., FastQC).
2. **Adapter and quality trimming**: Removal of sequencing adapters and low-quality bases (e.g., Trimmomatic, fastp).
3. **Alignment/pseudoalignment**:
   - **Splice-aware alignment** to a reference genome (e.g., STAR, HISAT2), which correctly handles reads spanning exon-exon junctions.
   - **Pseudoalignment/quasi-mapping** to a transcriptome (e.g., Salmon, kallisto), which is substantially faster and avoids full base-level alignment by matching reads to transcript equivalence classes.
4. **Quantification**: Assignment of reads/fragments to genes or transcripts, producing raw count matrices (e.g., featureCounts, HTSeq, or built into pseudoalignment tools).
5. **Normalization**: Correcting for sequencing depth and, in some methods, gene length and library composition:
   - **CPM** (counts per million): normalizes for sequencing depth only.
   - **TPM** (transcripts per million): normalizes for both gene length and depth, making within-sample comparisons more interpretable.
   - **FPKM/RPKM** (fragments/reads per kilobase per million): historically common, length- and depth-normalized, but has known issues with cross-sample comparability relative to TPM.
   - **Method-specific normalization** (e.g., DESeq2's median-of-ratios, edgeR's TMM) is generally preferred over simple CPM/TPM for differential expression testing, as it accounts for compositional bias.
6. **Differential expression analysis**: Statistical modeling of count data — typically using negative binomial generalized linear models (e.g., DESeq2, edgeR) — to identify genes with significant expression differences between conditions.
7. **Multiple testing correction**: False discovery rate (FDR) adjustment (e.g., Benjamini-Hochberg) given the large number of simultaneous gene-level tests.
8. **Downstream analysis**: Gene set enrichment analysis (GSEA), pathway analysis, clustering, and visualization (e.g., volcano plots, heatmaps, PCA).

$$TPM_i = \frac{(\text{reads}_i / \text{length}_i) \times 10^6}{\sum_j (\text{reads}_j / \text{length}_j)}$$

### Statistical Modeling of Count Data

**Key Points**

- **Negative binomial distribution**: RNA-seq counts exhibit overdispersion (variance exceeding the mean) relative to a Poisson model, making the negative binomial distribution the standard choice for count modeling in tools like DESeq2 and edgeR.
- **Dispersion estimation**: These tools estimate gene-wise dispersion and often apply shrinkage (borrowing information across genes) to stabilize variance estimates, particularly important with small sample sizes.
- **Shrinkage of fold-change estimates**: Methods like DESeq2's `apeglm`/`ashr` shrinkage reduce noisy fold-change estimates for low-count genes, improving ranking and downstream interpretation.
- **Independent filtering**: Genes with very low overall counts are often filtered prior to statistical testing to improve power and reduce the multiple-testing burden.

[Inference] The choice between alignment-based and pseudoalignment-based quantification generally has a modest impact on gene-level differential expression results for well-annotated genomes, though pseudoalignment methods are typically preferred for speed and have become the de facto standard in many contemporary pipelines; transcript-level and isoform-resolution analyses may show larger method-dependent differences.

### Bulk vs. Single-Cell RNA-seq

**Key Points**

- **Bulk RNA-seq**: Measures average expression across all cells in a sample; efficient and cost-effective for population-level comparisons but masks cell-to-cell heterogeneity.
- **Single-cell RNA-seq (scRNA-seq)**: Profiles individual cells, enabling identification of cell types, states, and rare populations; introduces unique technical challenges including higher dropout rates (technical zeros), the need for cell/gene filtering, and specialized normalization (e.g., accounting for high sparsity).
- **Single-nucleus RNA-seq (snRNA-seq)**: Profiles nuclear RNA, useful for tissues difficult to dissociate into intact single cells (e.g., frozen tissue, neurons).

### Applications

**Key Points**

- **Differential gene expression**: Comparing transcriptomes across conditions, treatments, disease states, or developmental stages.
- **Novel transcript and isoform discovery**: Identifying previously unannotated genes, alternative splicing events, and fusion transcripts.
- **Non-coding RNA profiling**: Characterizing lncRNAs, miRNAs (with size-selected library prep), and other regulatory RNA species.
- **Allele-specific expression**: Quantifying expression differences between parental alleles using informative SNPs.
- **Clinical and translational research**: Biomarker discovery, tumor transcriptome profiling, and molecular subtyping in precision medicine.

### Diagram: RNA-seq Analysis Pipeline (svg_diagram)

```mermaid
flowchart TD
    A[Total RNA extraction and QC] --> B[Poly-A selection or rRNA depletion]
    B --> C[Fragmentation and cDNA synthesis]
    C --> D[Adapter ligation and library amplification]
    D --> E[Sequencing: single-end or paired-end]
    E --> F[Raw read QC: FastQC]
    F --> G[Adapter/quality trimming]
    G --> H{Alignment strategy}
    H -->|Splice-aware alignment| I[STAR / HISAT2 to genome]
    H -->|Pseudoalignment| J[Salmon / kallisto to transcriptome]
    I --> K[Read quantification: featureCounts/HTSeq]
    J --> K
    K --> L[Normalization: TMM/median-of-ratios]
    L --> M[Differential expression: DESeq2/edgeR]
    M --> N[FDR correction]
    N --> O[Pathway/GSEA and visualization]
```

### Diagram: Exon-Exon Junction Spanning Read (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 260">
<rect x="0" y="0" width="640" height="260" fill="#ffffff" />
<text x="320" y="25" text-anchor="middle" font-size="16" font-weight="bold" fill="#222">Splice-Aware Alignment: Junction-Spanning Read (svg_diagram)</text>


<text x="30" y="70" font-size="12" fill="#333">Genomic DNA</text>

<rect x="120" y="55" width="80" height="25" fill="`#3498db`" />

<text x="160" y="72" text-anchor="middle" font-size="11" fill="#fff">Exon 1</text>

<rect x="200" y="55" width="140" height="25" fill="`#bdc3c7`" />

<text x="270" y="72" text-anchor="middle" font-size="11" fill="#333">Intron</text>

<rect x="340" y="55" width="80" height="25" fill="`#3498db`" />

<text x="380" y="72" text-anchor="middle" font-size="11" fill="#fff">Exon 2</text>



<text x="30" y="140" font-size="12" fill="#333">Mature mRNA</text>

<rect x="120" y="125" width="80" height="25" fill="`#e67e22`" />

<text x="160" y="142" text-anchor="middle" font-size="11" fill="#fff">Exon 1</text>

<rect x="200" y="125" width="80" height="25" fill="`#e67e22`" />

<text x="240" y="142" text-anchor="middle" font-size="11" fill="#fff">Exon 2</text>



<text x="30" y="210" font-size="12" fill="#333">Sequenced read</text>

<rect x="170" y="195" width="60" height="20" fill="`#27ae60`" stroke="`#1e8449`" />

<text x="200" y="209" text-anchor="middle" font-size="10" fill="#fff">Spans junction</text>

<line x1="160" y1="150" x2="160" y2="195" stroke="#999" stroke-dasharray="3,3" />
<line x1="240" y1="150" x2="240" y2="195" stroke="#999" stroke-dasharray="3,3" />

<text x="200" y="235" text-anchor="middle" font-size="11" fill="#555">Splice-aware aligners map this read as a gapped alignment across the intron</text>

</svg>

### Conclusion

RNA sequencing has become the dominant approach for transcriptome-wide expression analysis, offering superior dynamic range, novel transcript discovery, and isoform-level resolution compared to hybridization-based methods. Its analytical pipeline — from raw read QC through alignment/quantification to statistical modeling with negative binomial frameworks — is well-established, with tool choice (alignment vs. pseudoalignment, DESeq2 vs. edgeR) generally producing convergent biological conclusions for standard bulk differential expression analyses.

### Next Steps

- Single-cell RNA-seq analysis workflows (Seurat, Scanpy)
- Alternative splicing detection and isoform quantification (e.g., rMATS, LeafCutter)
- Gene set enrichment analysis and pathway databases (GSEA, KEGG, Reactome)
- Long-read RNA sequencing (Oxford Nanopore, PacBio Iso-Seq) for full-length transcript resolution
- Batch effect correction in RNA-seq (ComBat-seq, RUVSeq)
- Small RNA-seq and miRNA quantification
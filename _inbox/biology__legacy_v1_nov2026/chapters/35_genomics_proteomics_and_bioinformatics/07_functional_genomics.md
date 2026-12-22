## Functional Genomics


### Overview

**Functional genomics** is the genome-wide, high-throughput study of what genomic elements do. It asks which sequences are transcribed, regulated, translated, or required for fitness, how they interact, and how variation in them changes molecular and organismal phenotypes. Structural genomics and genome annotation describe the genome as a sequence and a set of gene models. Functional genomics attaches biological meaning to those elements by measuring them, perturbing them, or associating their variation with traits.

The field is defined by three habits:

- **Genome-wide scope.** Thousands to millions of features are measured at once, such as all genes, all open-chromatin regions, or all protein-coding exons.
- **Data-driven hypothesis generation.** Patterns across many features suggest function, and targeted experiments then test them.
- **Integration across molecular layers.** DNA, chromatin, RNA, protein, metabolites, and phenotype are measured and linked.

**Key Points**

- Functional genomics connects genotype to phenotype through measurable intermediate layers (epigenome, transcriptome, proteome, metabolome).
- Experiments fall into three broad modes: **observational profiling** (measure what is present), **perturbation** (change something and observe the effect), and **natural-variation association** (use population genetic differences as the perturbation).
- Statistical rigor (replication, normalization, multiple-testing control) is as important as the assay technology.
- Computational enrichment and network analysis turn long feature lists into biological interpretation, but findings need orthogonal validation.

### Scope and Core Questions

| Question | Typical approach |
| --- | --- |
| Which genes are expressed, where, and when? | Bulk, single-cell, and spatial transcriptomics |
| Which DNA elements are regulatory? | Chromatin accessibility, histone marks, TF binding, reporter assays |
| Which genes are required for a phenotype or for fitness? | Pooled CRISPR or RNAi loss-of-function screens |
| What does a specific variant do? | Saturation genome editing, deep mutational scanning, MPRA, eQTL mapping |
| Which proteins interact or co-operate? | AP-MS, proximity labeling, yeast two-hybrid, co-fractionation |
| How do genes wire into regulatory programs? | Co-expression, gene regulatory network inference, perturbation transcriptomics |
| Which variants and genes underlie a complex trait? | GWAS with fine-mapping, colocalization, Mendelian randomization, TWAS |

### Levels of Functional Readout

The flow of biological information provides a natural framework for organizing assays. A change at one layer is read out at the downstream layers.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 720 380" width="720" height="380" font-family="Arial, Helvetica, sans-serif">
<rect width="720" height="380" fill="#ffffff" />
<text x="360" y="28" text-anchor="middle" font-size="16" font-weight="bold" fill="#111111">Functional Genomics Layers (svg_diagram)</text>
<rect x="20" y="50" width="108" height="46" rx="6" fill="#cfe8ff" stroke="#5b8bb8" />
<text x="74" y="78" text-anchor="middle" font-size="14" font-weight="bold" fill="#111111">Genome</text>
<rect x="163" y="50" width="108" height="46" rx="6" fill="#d9f2d0" stroke="#6aa857" />
<text x="217" y="78" text-anchor="middle" font-size="14" font-weight="bold" fill="#111111">Transcriptome</text>
<rect x="306" y="50" width="108" height="46" rx="6" fill="#fff2b3" stroke="#c4a52a" />
<text x="360" y="78" text-anchor="middle" font-size="14" font-weight="bold" fill="#111111">Proteome</text>
<rect x="449" y="50" width="108" height="46" rx="6" fill="#ffd9c7" stroke="#c9774c" />
<text x="503" y="78" text-anchor="middle" font-size="14" font-weight="bold" fill="#111111">Metabolome</text>
<rect x="592" y="50" width="108" height="46" rx="6" fill="#e6d9f5" stroke="#8a64b5" />
<text x="646" y="78" text-anchor="middle" font-size="14" font-weight="bold" fill="#111111">Phenotype</text>
<line x1="130" y1="73" x2="160" y2="73" stroke="#444444" stroke-width="2" marker-end="url(#arrowhead)" />
<line x1="273" y1="73" x2="303" y2="73" stroke="#444444" stroke-width="2" marker-end="url(#arrowhead)" />
<line x1="416" y1="73" x2="446" y2="73" stroke="#444444" stroke-width="2" marker-end="url(#arrowhead)" />
<line x1="559" y1="73" x2="589" y2="73" stroke="#444444" stroke-width="2" marker-end="url(#arrowhead)" />
<rect x="20" y="115" width="108" height="150" rx="6" fill="#f5f9ff" stroke="#9db9d6" />
<text x="74" y="140" text-anchor="middle" font-size="12" fill="#111111">WGS / WES</text>
<text x="74" y="162" text-anchor="middle" font-size="12" fill="#111111">GWAS</text>
<text x="74" y="184" text-anchor="middle" font-size="12" fill="#111111">ATAC-seq</text>
<text x="74" y="206" text-anchor="middle" font-size="12" fill="#111111">ChIP-seq</text>
<text x="74" y="228" text-anchor="middle" font-size="12" fill="#111111">Bisulfite-seq</text>
<text x="74" y="250" text-anchor="middle" font-size="12" fill="#111111">Hi-C</text>
<rect x="163" y="115" width="108" height="150" rx="6" fill="#f6fcf3" stroke="#a5cc98" />
<text x="217" y="140" text-anchor="middle" font-size="12" fill="#111111">Bulk RNA-seq</text>
<text x="217" y="162" text-anchor="middle" font-size="12" fill="#111111">scRNA-seq</text>
<text x="217" y="184" text-anchor="middle" font-size="12" fill="#111111">Spatial</text>
<text x="217" y="206" text-anchor="middle" font-size="12" fill="#111111">Long-read</text>
<text x="217" y="228" text-anchor="middle" font-size="12" fill="#111111">Ribo-seq</text>
<rect x="306" y="115" width="108" height="150" rx="6" fill="#fffbe8" stroke="#dcc86a" />
<text x="360" y="140" text-anchor="middle" font-size="12" fill="#111111">LC-MS/MS</text>
<text x="360" y="162" text-anchor="middle" font-size="12" fill="#111111">TMT / DIA</text>
<text x="360" y="184" text-anchor="middle" font-size="12" fill="#111111">AP-MS</text>
<text x="360" y="206" text-anchor="middle" font-size="12" fill="#111111">Proximity labeling</text>
<text x="360" y="228" text-anchor="middle" font-size="12" fill="#111111">PTM mapping</text>
<rect x="449" y="115" width="108" height="150" rx="6" fill="#fff4ee" stroke="#e0a98a" />
<text x="503" y="140" text-anchor="middle" font-size="12" fill="#111111">LC-MS</text>
<text x="503" y="162" text-anchor="middle" font-size="12" fill="#111111">GC-MS</text>
<text x="503" y="184" text-anchor="middle" font-size="12" fill="#111111">NMR</text>
<text x="503" y="206" text-anchor="middle" font-size="12" fill="#111111">Flux analysis</text>
<rect x="592" y="115" width="108" height="150" rx="6" fill="#f6f0fb" stroke="#b9a0d6" />
<text x="646" y="140" text-anchor="middle" font-size="12" fill="#111111">Imaging</text>
<text x="646" y="162" text-anchor="middle" font-size="12" fill="#111111">Growth / fitness</text>
<text x="646" y="184" text-anchor="middle" font-size="12" fill="#111111">Pooled screens</text>
<text x="646" y="206" text-anchor="middle" font-size="12" fill="#111111">Clinical traits</text>
<rect x="20" y="285" width="680" height="34" rx="6" fill="#eeeeee" stroke="#999999" />
<text x="360" y="307" text-anchor="middle" font-size="13" fill="#111111">Perturbations: CRISPR KO, CRISPRi/a, base editing, RNAi, drugs, natural variation</text>
<rect x="20" y="332" width="680" height="34" rx="6" fill="#eeeeee" stroke="#999999" />
<text x="360" y="354" text-anchor="middle" font-size="13" fill="#111111">Integration: enrichment, networks, multi-omics models</text>
</svg>

| Layer | What is measured | Representative assays | Typical features |
| --- | --- | --- | --- |
| Genome | Sequence variation, structural variants | WGS, WES, genotyping arrays | SNVs, indels, CNVs, SVs |
| Epigenome | Chromatin state, DNA methylation, 3D contacts | ATAC-seq, ChIP-seq, CUT&Tag, bisulfite-seq, Hi-C | Peaks, methylation levels, loops, domains |
| Transcriptome | RNA abundance, isoforms, translation | RNA-seq, scRNA-seq, long-read RNA-seq, Ribo-seq | Genes, transcripts, cells |
| Proteome | Protein abundance, modifications, interactions | LC-MS/MS, AP-MS, proximity labeling | Proteins, peptides, PTM sites |
| Metabolome | Small-molecule abundance and flux | LC-MS, GC-MS, NMR | Metabolites |
| Phenotype | Cell or organism-level outcome | Imaging, fitness, pooled screens, clinical traits | Morphology, growth, disease status |

### General Analysis Workflow

Most functional genomics studies share a common arc from design to validation, regardless of assay.

```mermaid
flowchart TD
    A["Biological question and hypothesis"] --> B["Experimental design: perturbation or natural variation, replicates, controls"]
    B --> C["Assay: RNA-seq, ATAC-seq, ChIP-seq, proteomics, CRISPR screen"]
    C --> D["Raw data QC and preprocessing"]
    D --> E["Quantification: counts, peaks, intensities, sgRNA counts"]
    E --> F["Normalization and batch handling"]
    F --> G["Statistical testing: effect sizes, p-values, FDR"]
    G --> H["Functional interpretation: enrichment, networks, motifs"]
    H --> I["Orthogonal validation: qPCR, western blot, reporter, targeted perturbation"]
    I --> J["Refined hypothesis or mechanistic model"]
    J -.-> A
```

### Transcriptomics

**Transcriptomics** quantifies the complete set of RNA molecules in a sample. It is the most widely used functional genomics readout because RNA is relatively easy to capture and quantify at scale.

#### Technologies

| Technology | Principle | Strengths | Limitations |
| --- | --- | --- | --- |
| Microarrays | Hybridization of labeled RNA or cDNA to probes | Mature, inexpensive for known genes | Limited dynamic range, cannot detect novel transcripts |
| Bulk RNA-seq | Sequencing of fragmented cDNA, short reads | Genome-wide, wide dynamic range, detects novel features | Averages across cells, library-prep and 3′ biases |
| Single-cell RNA-seq | Per-cell barcoding with UMIs (droplet, plate, or combinatorial indexing) | Resolves cell types and states | Sparse counts, dropout, cost, dissociation artifacts |
| Single-nucleus RNA-seq | Nuclei isolation instead of whole cells | Works on frozen or hard-to-dissociate tissue | Nuclear transcripts only, intronic reads |
| Spatial transcriptomics | In situ capture or imaging (for example, Visium, MERFISH, seqFISH, Xenium) | Preserves tissue context | Resolution versus gene coverage trade-offs |
| Long-read RNA-seq | PacBio Iso-Seq or Oxford Nanopore | Full-length isoforms, fusion transcripts | Throughput and error profile vary by platform |
| Ribo-seq | Sequencing of ribosome-protected fragments | Reveals actively translated regions and translation efficiency | Technically demanding, needs matched RNA-seq |
| 3′-end methods (QuantSeq, 3′ scRNA-seq) | Capture of polyadenylated ends | Cheap, scalable | Loses isoform and splicing detail |

#### Quantification and Normalization

Reads are either aligned to a genome (STAR, HISAT2) and counted per gene (featureCounts, HTSeq), or pseudo-aligned to a transcriptome (Salmon, kallisto), producing transcript-level estimates that can be summarized to genes (for example, with tximport).

Common normalized units:

$$\text{CPM}_i=\frac{c_i}{\sum_j c_j}\times 10^{6}$$



$$\text{TPM}_i=\frac{c_i/\ell_i}{\sum_j c_j/\ell_j}\times 10^{6}$$

Here $c_i$ is the read count for gene $i$ and $\ell_i$ is its effective length. TPM values always sum to $10^6$ within a sample, so they allow within-sample comparison of relative abundance. FPKM and RPKM do not share this property, so they are not directly comparable across samples. All of these units are relative (compositional) and are generally not the right input for differential expression testing. Count-based methods should receive raw integer counts together with a size-factor normalization.

The **median-of-ratios** size factor used by DESeq2 is:

$$\hat{s}_j=\operatorname*{median}_{i}\ \frac{K_{ij}}{\left(\prod_{v=1}^{m}K_{iv}\right)^{1/m}}$$

Here $K_{ij}$ is the count of gene $i$ in sample $j$, $m$ is the number of samples, and the median is taken over genes with a non-zero geometric mean. This assumes most genes are not differentially expressed. TMM (used by edgeR) makes a similar assumption.

**Example**

TPM calculation for three genes:

```python
counts = {"A": 100, "B": 300, "C": 50}
lengths_kb = {"A": 1.0, "B": 2.0, "C": 0.5}

rpk = {g: counts[g] / lengths_kb[g] for g in counts}
scale = sum(rpk.values())
tpm = {g: rpk[g] / scale * 1e6 for g in rpk}

for g, v in tpm.items():
    print(g, round(v, 2))
print("sum =", round(sum(tpm.values())))
```

**Output**

```text
A 285714.29
B 428571.43
C 285714.29
sum = 1000000
```

Gene B has the highest read count but, after length correction, gene A and gene C have equal abundance to each other and B is the most abundant overall at 42.9% of the transcripts.

#### Differential Expression Analysis

RNA-seq counts are overdispersed relative to a Poisson distribution, so they are typically modeled with a **negative binomial (NB) distribution**, a count distribution whose variance exceeds its mean. In the DESeq2 formulation:

$$K_{ij}\sim \mathrm{NB}(\mu_{ij},\alpha_i),\qquad \mu_{ij}=s_j\,q_{ij},\qquad \log_2 q_{ij}=\sum_{r}x_{jr}\beta_{ir}$$



$$\mathrm{Var}(K_{ij})=\mu_{ij}+\alpha_i\,\mu_{ij}^{2}$$

Here $\alpha_i$ is the gene-specific dispersion, $x_{jr}$ is the design matrix, and $\beta_{ir}$ are the coefficients, including the log2 fold change of interest. Dispersion estimates are shrunk toward a fitted trend across genes (empirical Bayes), which stabilizes inference with small numbers of replicates.

| Tool | Model | Notes |
| --- | --- | --- |
| DESeq2 | NB GLM, shrinkage of dispersion and LFC, Wald or LRT tests | Widely used, `lfcShrink` for effect-size shrinkage |
| edgeR | NB GLM, quasi-likelihood F-test | Good for small sample sizes, flexible contrasts |
| limma-voom | Linear model on log-CPM with precision weights | Fast, strong for complex designs and larger cohorts |
| Pseudobulk plus bulk methods | Aggregate single-cell counts by sample and cell type | Avoids pseudoreplication in single-cell DE |

**Example**

A DESeq2 workflow with a batch covariate. Function arguments may vary slightly across package versions.

```r
library(DESeq2)

counts <- read.table("counts.tsv", header = TRUE, row.names = 1, check.names = FALSE)
coldata <- data.frame(
  condition = factor(c("ctrl", "ctrl", "ctrl", "treated", "treated", "treated"),
                     levels = c("ctrl", "treated")),
  batch     = factor(c("A", "B", "A", "B", "A", "B")),
  row.names = colnames(counts)
)

dds <- DESeqDataSetFromMatrix(countData = counts, colData = coldata,
                              design = ~ batch + condition)
dds <- dds[rowSums(counts(dds) >= 10) >= 3, ]   # filter low-count genes
dds <- DESeq(dds)

res <- results(dds, contrast = c("condition", "treated", "ctrl"), alpha = 0.05)
summary(res)

res_shrunk <- lfcShrink(dds, coef = "condition_treated_vs_ctrl", type = "apeglm")
head(res_shrunk[order(res_shrunk$padj), ])
```

Putting the batch term in the design is generally preferred over removing batch effects from the data before testing, because the model then accounts for the uncertainty. The design above is balanced, with each condition appearing in both batches. A design where batch is confounded with condition cannot be corrected statistically.

#### Multiple-Testing Correction

Testing thousands of genes inflates false positives. The **false discovery rate (FDR)** is the expected proportion of rejected null hypotheses that are false rejections. The **Benjamini–Hochberg (BH)** procedure sorts the $m$ p-values and computes adjusted values:

$$p^{\text{adj}}_{(i)}=\min_{k\ge i}\ \min\!\left(1,\ \frac{m\,p_{(k)}}{k}\right)$$

**Example**

```python
def bh(p):
    m = len(p)
    order = sorted(range(m), key=lambda i: p[i])
    adj = [0.0] * m
    prev = 1.0
    for rank in range(m, 0, -1):
        i = order[rank - 1]
        prev = min(prev, p[i] * m / rank)
        adj[i] = prev
    return adj

pvals = [0.001, 0.008, 0.020, 0.040, 0.300]
print([round(x, 4) for x in bh(pvals)])
```

**Output**

```text
[0.005, 0.02, 0.0333, 0.05, 0.3]
```

#### Command-Line Quantification Pipeline

Command-line options may vary across tool versions. Consult each tool's documentation for the installed version.

```bash
# QC and trimming
fastqc sample_R1.fastq.gz sample_R2.fastq.gz
fastp -i sample_R1.fastq.gz -I sample_R2.fastq.gz \
      -o clean_R1.fq.gz -O clean_R2.fq.gz

# Option A: pseudo-alignment and quantification
salmon quant -i salmon_index -l A -1 clean_R1.fq.gz -2 clean_R2.fq.gz \
             --validateMappings -p 8 -o quant/sample

# Option B: alignment and gene counting
STAR --runThreadN 8 --genomeDir star_index \
     --readFilesIn clean_R1.fq.gz clean_R2.fq.gz --readFilesCommand zcat \
     --outSAMtype BAM SortedByCoordinate --outFileNamePrefix sample.
featureCounts -p --countReadPairs -T 8 -a genes.gtf -o counts.txt sample.Aligned.sortedByCoord.out.bam
```

#### Single-Cell Transcriptomics

Single-cell RNA-seq (scRNA-seq) profiles each cell separately, using cell barcodes to assign reads to cells and **unique molecular identifiers (UMIs)** to collapse PCR duplicates. A typical analysis includes:

1. Cell and gene filtering by QC metrics (genes detected, total UMIs, mitochondrial fraction).
2. Ambient RNA and doublet assessment (for example, SoupX, CellBender, Scrublet, DoubletFinder).
3. Normalization, highly variable gene selection, and dimensionality reduction (PCA).
4. Neighbor graph construction, community detection (Leiden), and embedding (UMAP, t-SNE).
5. Marker gene identification, cell type annotation, and trajectory or RNA velocity analysis where applicable.
6. Multi-sample integration (for example, Harmony, scVI, Seurat anchors) when batch effects are present.
7. Differential expression between conditions using **pseudobulk** aggregation, which treats biological samples, not cells, as replicates.

**Example**

```python
import scanpy as sc

adata = sc.read_10x_h5("filtered_feature_bc_matrix.h5")
adata.var_names_make_unique()

sc.pp.filter_cells(adata, min_genes=200)
sc.pp.filter_genes(adata, min_cells=3)
adata.var["mt"] = adata.var_names.str.startswith("MT-")   # use "mt-" for mouse
sc.pp.calculate_qc_metrics(adata, qc_vars=["mt"], inplace=True)
adata = adata[adata.obs["pct_counts_mt"] < 15].copy()      # threshold is dataset-dependent

sc.pp.normalize_total(adata, target_sum=1e4)
sc.pp.log1p(adata)
sc.pp.highly_variable_genes(adata, n_top_genes=2000)
sc.pp.pca(adata)
sc.pp.neighbors(adata)
sc.tl.leiden(adata, resolution=0.5)
sc.tl.umap(adata)
sc.tl.rank_genes_groups(adata, "leiden", method="wilcoxon")
```

Function defaults and required optional dependencies (for example, the Leiden implementation) vary across Scanpy versions. Whether droplet UMI data require explicit zero-inflated models is debated, and many analyses find that a negative binomial model is sufficient [Inference].

#### Transcriptomics QC Considerations

| Metric | Why it matters |
| --- | --- |
| RNA integrity (RIN) and rRNA fraction | Degraded RNA and poor rRNA depletion bias quantification |
| Mapping rate and strandedness | Low mapping suggests contamination or wrong reference |
| Gene body coverage (3′ bias) | Indicates degradation or protocol bias |
| Sample clustering (PCA, correlation heatmap) | Reveals outliers, batch effects, and sample swaps |
| Library complexity and duplication rate | Distinguishes low-input artifacts from real signal |

### Gene Set and Pathway Analysis

A ranked or thresholded list of differentially expressed genes is hard to interpret directly. **Functional enrichment analysis** tests whether predefined gene sets, such as pathways or Gene Ontology terms, are over-represented.

#### Annotation Resources

The **Gene Ontology (GO)** is a controlled vocabulary organized as a directed acyclic graph with three aspects: Molecular Function, Biological Process, and Cellular Component. Genes are annotated to GO terms with evidence codes that distinguish experimental evidence from computational inference.

| Resource | Content |
| --- | --- |
| Gene Ontology | Functional terms and gene annotations |
| KEGG | Metabolic and signaling pathway maps (licensing restrictions apply to some uses) |
| Reactome | Curated, peer-reviewed pathway reactions |
| MSigDB | Curated collections of gene sets (Hallmark, C2, C5, and others) |
| WikiPathways | Community-curated pathways |
| InterPro, Pfam | Protein domain and family signatures used to transfer function |

#### Over-Representation Analysis (ORA)

ORA asks whether a gene set $S$ of size $K$ overlaps a list of $n$ significant genes more than expected, from a universe of $N$ genes. The one-sided hypergeometric p-value for observing $k$ or more overlapping genes is:

$$P(X\ge k)=\sum_{i=k}^{\min(n,K)}\frac{\binom{K}{i}\binom{N-K}{n-i}}{\binom{N}{n}}$$

The expected overlap is $nK/N$, and fold enrichment is $k/(nK/N)$. The choice of the **background universe** matters. It should contain only genes that could have been detected in the experiment, not the entire genome.

**Example**

```python
from scipy.stats import hypergeom

N = 20000   # background genes
K = 200     # genes in the pathway
n = 500     # significant genes
k = 20      # overlap

expected = n * K / N
p = hypergeom.sf(k - 1, N, K, n)
print("expected overlap =", expected)
print("fold enrichment  =", k / expected)
print("p-value =", p)
```

**Output**

The expected overlap is 5.0 and fold enrichment is 4.0. The p-value is very small, of the order of $10^{-7}$ by a Poisson approximation. The exact value depends on the numerical evaluation.

#### Gene Set Enrichment Analysis (GSEA)

GSEA uses all genes ranked by a statistic $r_j$ (for example, a signed test statistic) instead of a significance cutoff. A running-sum statistic increases when a gene in set $S$ is encountered and decreases otherwise:

$$P_{\text{hit}}(i)=\sum_{g_j\in S,\ j\le i}\frac{|r_j|^{p}}{N_R},\qquad N_R=\sum_{g_j\in S}|r_j|^{p}$$



$$P_{\text{miss}}(i)=\sum_{g_j\notin S,\ j\le i}\frac{1}{N-N_H}$$

The enrichment score is the maximum deviation from zero of $P_{\text{hit}}-P_{\text{miss}}$. Significance is assessed by permutation (of phenotype labels or genes), and normalized enrichment scores (NES) allow comparison across sets. Tools include GSEA, fgsea, clusterProfiler, and g:Profiler.

#### Pitfalls in Enrichment

- Wrong background universe inflates significance.
- Gene length and expression-level biases affect some assays, and GO terms are redundant because of the graph structure.
- Terms annotated to well-studied genes are over-represented in the literature, which biases results toward popular pathways.
- Many tested sets require FDR control across sets.

### Epigenomics and Regulatory Genomics

Most disease-associated variants lie in non-coding DNA, so identifying and characterizing regulatory elements is a central problem.

#### Assays

| Assay | What it maps | Principle |
| --- | --- | --- |
| ChIP-seq | Histone modifications, TF and protein binding | Immunoprecipitation of crosslinked chromatin followed by sequencing |
| CUT&RUN and CUT&Tag | Same targets as ChIP-seq | Antibody-directed in situ cleavage or tagmentation, lower input and background |
| ATAC-seq | Open chromatin | Tn5 transposase inserts adapters preferentially into accessible DNA |
| DNase-seq | Open chromatin | DNase I hypersensitivity |
| MNase-seq | Nucleosome positioning | Micrococcal nuclease digests linker DNA |
| Bisulfite-seq (WGBS, RRBS), EM-seq, nanopore | DNA methylation | Bisulfite converts unmethylated cytosine to uracil (read as thymine) while 5-methylcytosine is protected; enzymatic and nanopore methods avoid or replace the chemistry |
| Hi-C, Micro-C, HiChIP, capture-C | 3D genome contacts | Proximity ligation of crosslinked chromatin |
| STARR-seq, MPRA | Enhancer or regulatory activity | Candidate sequences placed in reporters, activity read by sequencing |
| Single-cell ATAC and multiome | Accessibility and expression in the same cells | Barcoded tagmentation, joint RNA and ATAC |
| Nascent RNA assays (PRO-seq, GRO-seq) | Active transcription, enhancer RNAs | Run-on of engaged polymerases |

#### Peak Calling and Analysis

Peak callers (for example, MACS3) model the local background read rate and test for enrichment, often using a Poisson test:

$$P(X\ge x)=1-\sum_{i=0}^{x-1}\frac{e^{-\lambda_{\text{local}}}\lambda_{\text{local}}^{i}}{i!}$$

Here $\lambda_{\text{local}}$ is the expected read count in a window estimated from input control or surrounding regions.

```bash
# ChIP-seq alignment and peak calling (options may vary by version)
bowtie2 -x genome_idx -U chip.fastq.gz | samtools view -b -q 30 | samtools sort -o chip.bam
bowtie2 -x genome_idx -U input.fastq.gz | samtools view -b -q 30 | samtools sort -o input.bam
macs3 callpeak -t chip.bam -c input.bam -f BAM -g hs -n chip -q 0.01

# Motif analysis on peaks
findMotifsGenome.pl chip_peaks.narrowPeak hg38 motif_out -size 200
```

ATAC-seq analysis additionally accounts for the Tn5 insertion offset (a +4/−5 bp shift on the two strands), uses fragment size distributions (nucleosome-free versus mono-nucleosome fragments) as QC, and may include footprinting to infer TF occupancy.

Downstream steps include differential accessibility or binding (DiffBind, DESeq2 on peak counts), motif enrichment (HOMER, MEME-ChIP), TF footprinting (TOBIAS, HINT), peak-to-gene assignment, and chromatin state segmentation (ChromHMM, Segway) that combines several histone marks into states such as active promoter, strong enhancer, or repressed Polycomb.

| Histone mark | Typical association |
| --- | --- |
| H3K4me3 | Active promoters |
| H3K4me1 | Enhancers (poised or active) |
| H3K27ac | Active enhancers and promoters |
| H3K36me3 | Transcribed gene bodies |
| H3K27me3 | Polycomb-repressed regions |
| H3K9me3 | Constitutive heterochromatin |

#### Three-Dimensional Genome Organization

Chromosomes fold into compartments, topologically associating domains (TADs), and loops, often anchored by CTCF and cohesin. Hi-C contact matrices allow enhancer–promoter linking and structural variant interpretation. Contact frequency decays with genomic distance, so analyses normalize for this distance dependence (for example, observed over expected). The functional impact of TAD boundaries on gene regulation is context dependent.

#### Massively Parallel Reporter Assays

An MPRA places thousands of candidate sequences, each linked to a barcode, upstream of a minimal promoter driving a reporter. Activity is estimated as the ratio of RNA barcode counts to DNA barcode counts:

$$\text{activity}_s=\log_2\frac{\text{RNA}_s/\sum\text{RNA}}{\text{DNA}_s/\sum\text{DNA}}$$

MPRAs test sequence-intrinsic activity in an episomal or integrated context, which may differ from the native chromatin context.

### Perturbation-Based Functional Genomics

Observational data show correlation. Perturbation shows causal effect. Systematic perturbation of genes, regulatory elements, or variants is the most direct way to assign function.

#### Perturbation Technologies

| Technology | Mechanism | Strengths | Limitations |
| --- | --- | --- | --- |
| RNAi (siRNA, shRNA) | mRNA degradation or translational repression | Knockdown, long history | Off-target effects (seed-mediated), incomplete knockdown |
| CRISPR-Cas9 knockout | Double-strand break, error-prone repair produces frameshifts | Complete loss of function in many cases | DNA-damage response, copy-number-dependent toxicity, in-frame or hypomorphic alleles |
| CRISPRi | dCas9 fused to a repressor domain (for example, KRAB) represses transcription | Reversible, fewer genomic lesions, can target enhancers | Efficacy depends on promoter targeting |
| CRISPRa | dCas9 fused to activators (for example, VP64, VPR, SAM systems) | Gain-of-function at endogenous loci | Variable activation strength |
| Base editing (CBE, ABE) | Deaminase tethered to Cas9 nickase makes C-to-T or A-to-G changes | Precise point mutations without double-strand breaks | Editing window, bystander edits |
| Prime editing | Cas9 nickase fused to reverse transcriptase, pegRNA template | Versatile small edits | Efficiency varies by site and cell type |
| CRISPR-Cas13 | RNA-targeting nuclease | Transcript knockdown | Collateral activity in some contexts |
| Chemical genomics | Small molecule libraries | Acute, dose-dependent, translational | Target deconvolution is hard |
| Natural variation and deletion collections | Mutant libraries (yeast knockout, Arabidopsis T-DNA lines), recombinant inbred lines | Whole-organism phenotypes | Organism specific |

Model organisms contribute large-scale resources, such as the yeast gene-deletion collection, genome-wide RNAi in *C. elegans*, and the International Mouse Phenotyping Consortium (IMPC) knockout phenotyping program.

#### Pooled CRISPR Screens

In a pooled screen, a library of single-guide RNAs (sgRNAs) is delivered by lentivirus to a population of cells at a low **multiplicity of infection (MOI)**, so that most infected cells carry a single guide. Under a Poisson model with mean MOI $\lambda$:

$$P(\ge 1\text{ guide})=1-e^{-\lambda},\qquad P(\text{exactly }1)=\lambda e^{-\lambda}$$

**Example**

```python
import math

lam = 0.3
infected = 1 - math.exp(-lam)
single = lam * math.exp(-lam)
print(f"infected: {infected:.1%}")
print(f"exactly one guide: {single:.1%}")
print(f"single among infected: {single / infected:.1%}")
```

**Output**

```text
infected: 25.9%
exactly one guide: 22.2%
single among infected: 85.7%
```

At $\lambda=0.3$, about 86% of transduced cells carry exactly one guide, which is why low MOI is standard for screens that assume one perturbation per cell.

Cells are selected by a phenotype: proliferation or survival (dropout screens), drug resistance, or sorting by a reporter or marker (FACS-based screens). Guide abundance is measured by sequencing before and after selection. A common sgRNA-level effect measure is:

$$\text{LFC}_s=\log_2\frac{(c^{\,T}_s+1)/\sum_k c^{\,T}_k}{(c^{\,C}_s+1)/\sum_k c^{\,C}_k}$$

Here $c^{T}_s$ and $c^{C}_s$ are the counts of guide $s$ in treated and control populations. Gene-level scores are obtained by aggregating several guides per gene, using methods such as MAGeCK (robust rank aggregation), BAGEL2 (Bayesian classifier using reference essential genes), or CRISPRcleanR (correction of copy-number bias).

```mermaid
flowchart LR
    A["sgRNA library design (several guides per gene, non-targeting controls)"] --> B["Lentiviral packaging and transduction at low MOI"]
    B --> C["Selection for integrated guides"]
    C --> D["Reference sample (T0)"]
    C --> E["Phenotypic selection: growth, drug, FACS sort"]
    D --> F["Genomic DNA extraction and guide amplification"]
    E --> F
    F --> G["Sequencing and guide counting"]
    G --> H["Normalization and sgRNA log fold change"]
    H --> I["Gene-level scoring (MAGeCK, BAGEL2)"]
    I --> J["Hit calling, QC, and validation with individual guides"]
```

```bash
# Guide counting and gene-level test (options may vary by version)
mageck count -l library.csv -n screen --sample-label T0,T14 --fastq T0.fastq.gz T14.fastq.gz
mageck test -k screen.count.txt -t T14 -c T0 -n screen_test
```

**Design and QC considerations**

- Maintain high library **coverage** (commonly several hundred cells per guide) so that sampling noise does not dominate.
- Include non-targeting and positive-control guides (essential genes) and biological replicates.
- Assess guide read distribution (for example, evenness), replicate correlation, and recall of known core essential genes.
- Cas9 cutting in amplified genomic regions can cause spurious depletion unrelated to gene function, so copy-number correction is advised.
- Resources such as the Cancer Dependency Map (DepMap) provide screens across hundreds of cell lines for context.

#### Perturbation with High-Content Readouts

- **Perturb-seq and CROP-seq** couple guide identity with single-cell RNA-seq so that each perturbation's transcriptional effect is measured in thousands of genes at once. This supports gene regulatory network inference and phenotype clustering of genes.
- **Optical pooled screens** link in situ sequencing of guides to imaging phenotypes.
- **Saturation genome editing (SGE)** introduces nearly all possible single-nucleotide variants in a target region of an endogenous gene and measures their fitness effect. It has been used to classify variants of uncertain significance in genes such as *BRCA1*.
- **Deep mutational scanning (DMS)** measures the activity or binding of thousands of protein variants expressed from a library.
- **CRISPRi/a tiling screens** systematically perturb non-coding regions to map functional enhancers.

### Population-Scale Functional Genomics

Natural genetic variation provides a perturbation experiment in large cohorts.

#### GWAS, Fine-Mapping, and Functional Follow-Up

A **genome-wide association study (GWAS)** tests each variant for association with a trait. Most hits lie in non-coding regions in linkage disequilibrium (LD) with many correlated variants, so identifying the causal variant and its target gene needs additional evidence.

| Step | Method | Purpose |
| --- | --- | --- |
| Fine-mapping | SuSiE, FINEMAP | Posterior probability that each variant is causal |
| Regulatory overlap | Intersection with ATAC, ChIP, and cCRE annotations | Prioritize variants in active regulatory elements |
| Molecular QTLs | eQTL, sQTL, pQTL, meQTL, caQTL | Link variants to molecular traits |
| Colocalization | coloc, eCAVIAR | Test if GWAS and QTL signals share a causal variant |
| Gene-level association | TWAS (PrediXcan, FUSION) | Impute genetically regulated expression and test association |
| Causal inference | Mendelian randomization | Use variants as instrumental variables for exposure effects |
| Experimental validation | MPRA, CRISPRi/a, base editing | Test candidate variants and elements directly |

**Expression QTL mapping.** For gene $g$ and variant $v$ in a cis window (often within 1 Mb of the transcription start site), a linear model is fit across individuals:

$$y_i=\mu+\beta\,g_i+\sum_k\gamma_k c_{ik}+\varepsilon_i$$

Here $y_i$ is normalized expression (often rank-based inverse normal transformed), $g_i$ is the genotype dosage, and $c_{ik}$ are covariates such as genotype principal components, sex, and hidden expression factors (for example, PEER factors). Tools include MatrixEQTL and tensorQTL. The GTEx project provides eQTL catalogs across dozens of human tissues.

**Colocalization.** The coloc framework estimates posterior probabilities for hypotheses H0 to H4, where H4 states that both traits share a single causal variant. A high PP.H4 supports a common mechanism, but it assumes at most one causal variant per locus in its basic form.

**Mendelian randomization.** With genetic instruments $j$, the inverse-variance weighted estimate of the causal effect of exposure $X$ on outcome $Y$ is:

$$\hat\beta_{\text{IVW}}=\frac{\sum_j \hat\beta_{Xj}\,\hat\beta_{Yj}\,\sigma_{Yj}^{-2}}{\sum_j \hat\beta_{Xj}^{2}\,\sigma_{Yj}^{-2}}$$

Validity depends on three assumptions: the instrument is associated with the exposure, is independent of confounders, and affects the outcome only through the exposure. Horizontal pleiotropy violates the last assumption, so sensitivity analyses (MR-Egger, weighted median) are standard.

#### Variant Effect Prediction

Computational predictors score how likely a variant is to disrupt function.

| Category | Examples | Basis |
| --- | --- | --- |
| Conservation-based | PhyloP, GERP, phastCons | Evolutionary constraint across species |
| Missense predictors | SIFT, PolyPhen-2, REVEL, AlphaMissense | Conservation, structure, and ensemble or deep learning models |
| Integrative | CADD | Machine learning on diverse annotations |
| Splicing | SpliceAI, MaxEntScan | Sequence-based splice-site disruption |
| Sequence-to-function deep learning | Enformer, Basenji, Borzoi | Predict expression and chromatin signals from long DNA sequence |

Predictor performance depends on the benchmark, the variant class, and circularity between training and evaluation data, so predictions are best treated as supporting evidence rather than definitive classification [Inference].

### Functional Proteomics, Interactomics, and Metabolomics

RNA abundance is an imperfect proxy for protein abundance and activity, because of translation efficiency, protein stability, post-translational modification (PTM), and localization.

#### Mass-Spectrometry Proteomics

In **bottom-up proteomics**, proteins are digested into peptides (typically with trypsin), separated by liquid chromatography, and analyzed by tandem mass spectrometry (LC-MS/MS). Peptide-spectrum matches (PSMs) are scored against a protein sequence database.

| Approach | Description |
| --- | --- |
| Data-dependent acquisition (DDA) | Selects the most abundant precursor ions for fragmentation |
| Data-independent acquisition (DIA) | Fragments all precursors in isolation windows, more complete and reproducible quantification |
| Label-free quantification | Intensity or spectral-count based comparison across runs |
| Isobaric labeling (TMT, iTRAQ) | Multiplexed samples quantified by reporter ions |
| Phosphoproteomics and other PTM enrichment | Enrich modified peptides (for example, TiO₂, IMAC, antibody pull-down) |
| Thermal proteome profiling and limited proteolysis | Probe protein stability and drug–target engagement |

False discoveries are estimated by the **target-decoy strategy**, in which spectra are also searched against reversed or shuffled decoy sequences:

$$\widehat{\text{FDR}}\approx\frac{N_{\text{decoy}}}{N_{\text{target}}}$$

Here the counts are PSMs above a score threshold. A 1% FDR at the peptide or protein level is a common convention. Common software includes MaxQuant, FragPipe, DIA-NN, and Spectronaut. Missing values, which arise from both low abundance and stochastic sampling, require careful handling in downstream statistics.

#### Protein Interaction Mapping

| Method | Principle | Notes |
| --- | --- | --- |
| Yeast two-hybrid (Y2H) | Reconstitutes a transcription factor when two proteins interact | Binary interactions, many false positives and negatives |
| Affinity purification mass spectrometry (AP-MS) | Pull down a bait and identify co-purifying proteins | Stable complexes, needs controls and scoring (for example, SAINT, CompPASS) |
| Proximity labeling (BioID, TurboID, APEX) | Enzyme fused to a bait biotinylates neighbors in living cells | Captures transient and spatial proximity |
| Co-fractionation MS | Separate native complexes and infer co-elution | Native complexes without tagging |
| Cross-linking MS | Chemical crosslinks identify spatially close residues | Structural restraints |

Interaction databases include STRING, BioGRID, IntAct, and CORUM (curated complexes).

#### Metabolomics and Flux

Metabolomics measures small molecules by LC-MS, GC-MS, or NMR. Targeted assays quantify chosen metabolites, while untargeted assays profile broadly and face identification challenges. **Isotope tracing** and flux analysis track how labeled substrates (for example, ¹³C-glucose) propagate through pathways. Genome-scale metabolic models (constraint-based modeling, flux balance analysis) integrate genomics with metabolism by maximizing an objective, such as biomass, subject to stoichiometric constraints $S\mathbf{v}=\mathbf{0}$ and flux bounds.

### Network and Systems Approaches

Genes and proteins act in modules and networks, so network analysis connects individual hits to system-level behavior.

#### Co-Expression Networks

Genes with correlated expression across samples often share regulation or function ("guilt by association"). **WGCNA** builds a weighted network with an adjacency function:

$$a_{ij}=|\mathrm{cor}(x_i,x_j)|^{\beta}\quad(\text{unsigned}),\qquad a_{ij}=\left(\frac{1+\mathrm{cor}(x_i,x_j)}{2}\right)^{\beta}\quad(\text{signed})$$

The soft-thresholding power $\beta$ is chosen so the network approximates scale-free topology. The **topological overlap matrix (TOM)** captures shared neighbors:

$$\mathrm{TOM}_{ij}=\frac{\sum_{u\ne i,j}a_{iu}a_{uj}+a_{ij}}{\min(k_i,k_j)+1-a_{ij}}$$

Here $k_i=\sum_{u\ne i}a_{iu}$ is the connectivity of gene $i$. Hierarchical clustering on TOM dissimilarity defines modules. Module eigengenes (the first principal component of a module) are correlated with traits.

#### Gene Regulatory Network Inference

| Approach | Example tools | Idea |
| --- | --- | --- |
| Information theoretic | ARACNE, CLR | Edges from mutual information $I(X;Y)=\sum_{x,y}p(x,y)\log\frac{p(x,y)}{p(x)p(y)}$, pruning indirect edges |
| Tree-based regression | GENIE3, GRNBoost2 | Predict each gene from candidate regulators and rank importance |
| TF motif and accessibility integration | SCENIC, pySCENIC, CellOracle | Combine co-expression with motif enrichment to define regulons |
| Perturbation-based | Perturb-seq analysis | Directed causal edges from knockouts or knockdowns |

Network inference from observational expression data alone cannot reliably establish causality, and different algorithms often disagree [Inference]. Perturbation data and chromatin data improve directionality and specificity.

#### Protein and Genetic Interaction Networks

Protein–protein interaction networks support module detection, disease gene prioritization (for example, network propagation or random walk with restart), and complex identification. **Genetic interactions** (for example, synthetic lethality) are measured by combinatorial perturbation and reveal functional relationships such as parallel pathways.

### Multi-Omics Integration

Different layers carry complementary information. Integration strategies include:

| Strategy | Description | Examples |
| --- | --- | --- |
| Early integration | Concatenate features from all layers | Simple but dominated by high-dimensional layers |
| Intermediate integration | Learn shared latent factors across layers | MOFA+, iCluster, DIABLO (mixOmics) |
| Late integration | Analyze layers separately then combine results | Pathway-level or network-level consensus |
| Joint single-cell | Paired RNA and ATAC or protein measurements | Seurat weighted nearest neighbors (WNN), MultiVI, totalVI |
| Prior-knowledge-guided | Overlay results on pathways or networks | Pathway enrichment across layers, network propagation |

Common challenges include differing scales and noise structures, missing data (especially in proteomics and metabolomics), batch effects specific to each platform, and interpretability of latent factors.

### Statistical Foundations and Experimental Design

**Key principles**

- **Biological replication.** Replicates must be independent biological units. Technical replicates do not capture biological variability, and cells from one animal or donor are not independent replicates of treatment. Three or more biological replicates per condition is a common minimum for RNA-seq, with more replicates increasing power.
- **Randomization and blocking.** Distribute conditions across batches, lanes, operators, and processing days so that technical factors are not confounded with biology.
- **Controls.** Include negative controls (vehicle, non-targeting guides, input DNA) and positive controls (known regulators, essential genes).
- **Batch effects.** Check for them with PCA or similar methods. Account for them with covariates in the model, with surrogate variable analysis (SVA, RUVSeq), or with integration methods for single-cell data. Correction cannot fix confounding of batch with condition.
- **Effect size and significance.** Report effect sizes (for example, log2 fold change) with uncertainty, not only p-values. Shrunken estimates reduce noise for low-count genes.
- **Multiple testing.** Apply FDR control (BH or q-value) across features. In screens and enrichment, also control across the number of gene sets or contrasts.
- **Power.** Depends on effect size, variance (dispersion), sequencing depth, and number of replicates. Beyond a moderate depth, adding replicates generally improves power more than adding reads, though this varies by assay.
- **Data leakage and circularity.** In predictive modeling, keep training and evaluation data separate. Avoid selecting features using test samples.
- **Reproducibility.** Record software versions, reference genome and annotation versions, parameters, and random seeds, and deposit raw and processed data in public repositories.

**Assay-specific QC examples** (thresholds vary by assay, species, and consortium guidance)

| Assay | Representative QC metrics |
| --- | --- |
| Bulk RNA-seq | Mapping rate, rRNA fraction, 3′ bias, sample correlation, PCA outliers |
| scRNA-seq | Genes and UMIs per cell, mitochondrial fraction, doublet score, ambient RNA |
| ChIP-seq and CUT&Tag | Fraction of reads in peaks (FRiP), replicate reproducibility (IDR), fragment size distribution |
| ATAC-seq | TSS enrichment, nucleosomal fragment periodicity, FRiP |
| CRISPR screen | Guide read distribution, replicate correlation, essential gene recovery |
| Proteomics | PSM and protein FDR, missing value rate, replicate CV, batch trends |

### Data Resources and Standards

| Resource | Content |
| --- | --- |
| NCBI GEO, SRA; ENA; ArrayExpress | Raw and processed sequencing and array datasets |
| ENCODE, Roadmap Epigenomics | Reference epigenomes, candidate cis-regulatory elements |
| GTEx | Tissue expression and eQTLs across human tissues |
| FANTOM5 | CAGE-based promoter and enhancer atlas |
| Human Cell Atlas, Tabula Sapiens, CZ CELLxGENE | Single-cell atlases |
| DepMap | CRISPR and RNAi dependency screens across cancer cell lines |
| TCGA, ICGC | Cancer genomics with expression and epigenomic data |
| IGVF Consortium | Impact of genomic variation on function, including perturbation and MPRA datasets |
| PRIDE, ProteomeXchange | Mass spectrometry proteomics data |
| MetaboLights, Metabolomics Workbench | Metabolomics data |
| gnomAD, ClinVar | Population variation and clinical variant interpretation |
| STRING, BioGRID, IntAct | Interactions |
| Gene Ontology, Reactome, KEGG, MSigDB | Functional annotation and gene sets |
| IMPC | Mouse knockout phenotypes |

Common file formats include FASTQ (reads), BAM and CRAM (alignments), BED, narrowPeak, and bigWig (genomic intervals and signal), GTF and GFF3 (annotation), VCF (variants), h5ad, loom, and Seurat objects (single-cell matrices), and mzML (mass spectrometry raw data). Metadata standards such as MINSEQE and the FAIR principles support data reuse.

### Linking Functional Evidence to Gene Annotation

Assigning function to a gene typically weighs several lines of evidence of different strength:

1. **Experimental perturbation** (knockout phenotype, rescue) provides the strongest causal evidence.
2. **Direct biochemical evidence** (enzymatic assay, binding, structure).
3. **Expression, localization, and interaction data** give associative evidence.
4. **Sequence and structure homology.** Orthology and domain content (InterPro, Pfam, HMM profiles) transfer annotation across species, with a risk of propagating errors, since paralogs often diverge in function.
5. **Computational prediction.** Machine-learning and protein language model based function predictors are increasingly used but are lower confidence than experimental evidence.

GO evidence codes (for example, experimental versus inferred from electronic annotation) record this provenance. Electronic annotations dominate GO in size but are less reliable than manually curated experimental annotations.

### Common Pitfalls

1. **Confusing correlation with function.** Co-expression or binding does not prove regulation, and a bound enhancer need not regulate the nearest gene.
2. **Pseudoreplication.** Treating individual cells or technical replicates as independent samples inflates significance.
3. **Normalization with relative units.** Using TPM or FPKM as input to count-based tests, or ignoring compositional effects when many genes change.
4. **Batch-condition confounding.** Cannot be repaired after the fact.
5. **Inappropriate background in enrichment.** Using all genes instead of the detected or testable universe.
6. **Off-target and artifact effects in perturbation.** RNAi seed effects, Cas9 copy-number toxicity, guide-specific efficacy, and incomplete editing.
7. **Single-guide or single-assay conclusions.** Hits should be confirmed with independent guides, orthogonal assays, and rescue experiments.
8. **Cell line and context dependence.** Regulatory elements, essentiality, and eQTL effects are tissue- and condition-specific, so findings in one context may not generalize.
9. **Over-interpreting pathways.** Large, redundant, or biased gene sets yield "significant" enrichments with little specificity.
10. **Ignoring reference version differences.** Genome builds and annotation versions change coordinates and gene models.
11. **Overfitting in multi-omics models.** High-dimensional data with few samples invites false discoveries unless validated on independent cohorts.

### Best Practices

- Define the question and the analysis plan, including the contrasts and the multiple-testing strategy, before collecting data.
- Design for biological replication, randomization, and balanced batches.
- Use raw counts with appropriate statistical models for sequencing-based quantification, and report effect sizes with FDR.
- Apply assay-specific QC and exclude failing samples using pre-specified criteria.
- Interpret results through enrichment, networks, and motif analyses, using a well-defined background.
- Validate key findings with orthogonal assays and independent perturbations.
- Integrate evidence across layers (for example, accessibility, expression, and perturbation), and report confidence levels.
- Use versioned, containerized, and workflow-managed pipelines (Nextflow, Snakemake, nf-core) for reproducibility, and deposit data and code in public repositories.

**Key Points**

- Functional genomics assigns function to genomic elements by profiling molecular layers, perturbing elements, and exploiting natural variation.
- Transcriptomics, epigenomics, proteomics, and metabolomics each capture different layers, and no single assay is sufficient.
- Count-based statistical models (negative binomial), FDR control, and proper replication underpin reliable inference.
- CRISPR-based pooled screens, Perturb-seq, saturation genome editing, and MPRAs provide causal evidence for genes, regulatory elements, and variants.
- GWAS, fine-mapping, eQTL colocalization, and Mendelian randomization link non-coding variation to genes and traits.
- Enrichment, network, and multi-omics approaches turn feature lists into mechanistic hypotheses, which require orthogonal validation.

**Related Topics**

- RNA-seq alignment, transcript assembly, and isoform quantification
- Single-cell and spatial omics analysis
- Chromatin biology, histone modifications, and transcription factor binding
- CRISPR genome editing and guide RNA design
- Genome-wide association studies, linkage disequilibrium, and fine-mapping
- Expression quantitative trait loci and colocalization methods
- Mendelian randomization and causal inference in genetics
- Mass-spectrometry proteomics and PTM analysis
- Protein–protein interaction networks and network medicine
- Metabolomics, flux balance analysis, and genome-scale metabolic models
- Gene Ontology, pathway databases, and enrichment statistics
- Gene regulatory network inference
- Multi-omics data integration and latent factor models
- Variant effect prediction and clinical variant interpretation
- Deep learning for regulatory genomics (sequence-to-function models)
- Reproducible bioinformatics workflows (Nextflow, Snakemake, containers)
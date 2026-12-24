## Single Cell Sequencing


### Overview

**Single-cell sequencing** (SCS) is the family of methods that read out the genome, epigenome, transcriptome, or other molecular layers of individual cells, rather than from a pooled population of cells. Each cell's molecules are tagged with a cell-specific barcode (or physically isolated) so that sequencing reads can be assigned back to their cell of origin.

Bulk sequencing reports a population average. If a tissue contains 5% of cells expressing a gene at a high level, the bulk signal is indistinguishable from all cells expressing it at a low level. Single-cell methods resolve cellular heterogeneity, rare cell types, continuous cell states, clonal structure, and lineage relationships.

**Key Points**

- Single-cell data are high-dimensional, sparse, and noisy because each cell contains a very small amount of starting material.
- Most analyses share a common arc: cell isolation, molecular barcoding, library preparation, sequencing, quantification, quality control, normalization, dimensionality reduction, clustering, annotation, and downstream modeling.
- Unique molecular identifiers (UMIs) and cell barcodes are the central technical devices that make high-throughput single-cell counting possible.
- Biological replication happens at the level of donors or samples, not cells, so statistical inference requires care (pseudobulk methods, mixed models).
- Single-cell results are hypotheses that usually need orthogonal validation (imaging, flow cytometry, perturbation).

### Why Single-Cell Resolution

| Question | Why bulk is insufficient | Single-cell approach |
| --- | --- | --- |
| What cell types exist in a tissue? | Averages mask composition | Cluster cells, annotate by marker genes and reference mapping |
| Which rare populations exist (for example, stem cells, rare immune subsets)? | Signal diluted below detection | Profile tens of thousands to millions of cells |
| How do cells transition during development or differentiation? | Asynchronous populations blur trajectories | Pseudotime and RNA velocity |
| How heterogeneous is a tumor? | Subclones are averaged | Single-cell DNA and RNA, copy-number inference, clonal phylogeny |
| Which cells respond to a drug or perturbation? | Mixed responders and non-responders | Per-cell response profiling, Perturb-seq |
| Which immune clones expand? | Repertoires are mixtures | Paired TCR/BCR sequencing with transcriptome |
| What regulatory elements are active in which cell type? | Accessibility averaged across cells | Single-cell ATAC-seq and multiome |
| Is expression noisy or bursty within a population? | Only the mean is observed | Distributional modeling of single-cell counts |

### Single-Cell Modalities

| Modality | Molecule measured | Representative methods | Typical output |
| --- | --- | --- | --- |
| scRNA-seq | mRNA (poly(A) or probe-captured) | Smart-seq2/3, Drop-seq, 10x Chromium, Seq-Well, SPLiT-seq, sci-RNA-seq | Cells × genes UMI count matrix |
| snRNA-seq | Nuclear RNA (including pre-mRNA) | Droplet or combinatorial indexing on isolated nuclei | Cells × genes matrix, many intronic reads |
| scATAC-seq | Accessible chromatin | 10x scATAC, sci-ATAC-seq, SHARE-seq | Fragment file, cells × peaks matrix |
| scDNA-seq | Genomic DNA (copy number, SNVs) | MDA, MALBAC, PTA, DLP+ | Per-cell copy-number profiles, variants |
| Single-cell methylome | 5-methylcytosine | scBS-seq, snmC-seq, sci-MET | Per-cell CpG methylation calls |
| Single-cell chromatin profiling | Histone marks, TF binding | scCUT&Tag, scChIC-seq | Sparse per-cell peaks |
| Single-cell 3D genome | Chromatin contacts | Single-cell Hi-C, Dip-C | Sparse contact maps |
| CITE-seq and related | Surface proteins via oligo-tagged antibodies | CITE-seq, REAP-seq, TotalSeq | Cells × proteins (ADT) matrix |
| Immune repertoire | TCR and BCR V(D)J sequences | 5′ scRNA-seq with V(D)J enrichment | Clonotype per cell |
| Perturb-seq | Transcriptome plus guide identity | Perturb-seq, CROP-seq | Per-cell perturbation and expression |
| Multiome | Two or more layers in the same cell | 10x Multiome (ATAC + RNA), SNARE-seq, TEA-seq, DOGMA-seq | Paired matrices |
| Lineage tracing | Heritable barcodes or mutations | CRISPR scar barcodes, lentiviral barcodes, mitochondrial variants | Cell lineage trees |
| Metabolic labeling | Newly synthesized RNA | scSLAM-seq, sci-fate, scNT-seq | New versus old RNA per gene per cell |
| Long-read single-cell | Full-length transcript isoforms | Nanopore or PacBio sequencing of barcoded cDNA | Isoform-level cell matrices |

### Experimental Workflow

#### Sample Preparation

Sample quality is the largest determinant of data quality.

- **Fresh tissue dissociation** uses enzymatic and mechanical disaggregation to produce a single-cell suspension. Enzymatic digestion at 37 °C can induce stress-response genes (immediate-early genes such as *FOS* and *JUN*, heat-shock genes), so cold-active proteases or transcription and translation inhibitors are sometimes used.
- **Viability and debris.** Dead cells release ambient RNA and show high mitochondrial fractions. Viability is typically assessed by dye exclusion, and dead-cell removal or FACS enrichment may be used.
- **Single-nucleus isolation** from frozen or hard-to-dissociate tissue (brain, fibrous tissue, archived specimens) avoids dissociation stress and permits banked samples, but loses cytoplasmic transcripts.
- **Fixation.** Methanol, reversible crosslinkers, or commercial fixation kits preserve cells so that collection and processing can be decoupled. Probe-hybridization assays (for example, 10x Genomics Flex) profile fixed or formalin-fixed paraffin-embedded (FFPE) samples through targeted probes, trading transcriptome breadth for compatibility.
- **Cell concentration and clumping.** Loading depends on an accurate count, and aggregates produce multiplets.
- **Cell size and fragility.** Droplet microfluidic chips and microwells have size limits, so some cell types (very large neurons, adipocytes, cardiomyocytes) are better handled as nuclei or by other platforms.

#### Cell Isolation and Capture Strategies

| Strategy | Principle | Throughput | Notes |
| --- | --- | --- | --- |
| FACS into plates | Sort single cells into wells (96 or 384) | Hundreds to thousands | Allows index sorting and pre-selection by markers |
| Microfluidic chips (for example, Fluidigm C1) | Integrated fluidic circuits capture individual cells | Tens to hundreds | Largely superseded by droplet and well methods |
| Droplet microfluidics | Cells and barcoded beads co-encapsulated in nanoliter droplets | Thousands to tens of thousands per run | Dominant approach (Drop-seq, inDrop, 10x Chromium) |
| Microwell arrays | Cells and beads settle into wells | Thousands to tens of thousands | Seq-Well, BD Rhapsody |
| Combinatorial indexing (split-pool) | Cells or nuclei are repeatedly split and re-pooled, and each round adds a barcode | Hundreds of thousands to millions | Barcode combination uniquely identifies cells (sci-RNA-seq, SPLiT-seq, Parse-style kits) |
| In situ methods | Imaging-based detection in intact tissue | Cells in tissue sections | Spatial platforms (MERFISH, seqFISH, Xenium, others) |

#### Library Chemistries

| Method | Coverage | UMIs | Format | Strengths | Limitations |
| --- | --- | --- | --- | --- | --- |
| Smart-seq2 | Full-length | No | Plate | High sensitivity per cell, isoforms, SNVs | Low cell throughput, no UMIs, higher cost per cell |
| Smart-seq3 | Full-length with 5′ UMI | Yes (5′ end) | Plate | Full-length plus molecule counting | Plate throughput |
| CEL-Seq2, MARS-seq | 3′ end, linear amplification (in vitro transcription) | Yes | Plate | Low amplification bias | Lower sensitivity than template-switching |
| Drop-seq, inDrop | 3′ end | Yes | Droplet | Low cost per cell, scalable | Lower per-cell sensitivity |
| 10x Chromium (3′ or 5′) | 3′ or 5′ end | Yes | Droplet (gel bead in emulsion) | Standardized, scalable, supports V(D)J, multiome | Cost, limited to end-counting |
| Seq-Well | 3′ end | Yes | Microwell | Portable, low equipment cost | Lower throughput than commercial droplets |
| BD Rhapsody | 3′ end | Yes | Microwell with magnetic beads | Targeted or whole-transcriptome panels | Panel design tradeoffs |
| SPLiT-seq, sci-RNA-seq | 3′ end | Yes | Combinatorial indexing | Very high cell numbers, no specialized hardware | Complex protocols, lower per-cell depth |

#### Barcoding and Library Construction

In droplet and well-based 3′ methods, each bead carries many copies of an oligonucleotide with four functional parts: a PCR handle or sequencing primer site, a **cell barcode** (identical across all oligos on one bead), a **UMI** (different for each oligo), and a poly(dT) capture sequence. Poly(A) mRNA from a lysed cell anneals to the poly(dT) segment, and reverse transcription writes the cell barcode and UMI into the first-strand cDNA. Barcoded cDNA from all cells is pooled for amplification and library preparation.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 720 300" width="720" height="300" font-family="Arial, Helvetica, sans-serif">
<rect width="720" height="300" fill="#ffffff" />
<text x="360" y="26" text-anchor="middle" font-size="16" font-weight="bold" fill="#111111">Barcoded Bead Oligo for 3′ Capture (svg_diagram)</text>
<circle cx="70" cy="120" r="44" fill="#eeeeee" stroke="#888888" />
<text x="70" y="124" text-anchor="middle" font-size="13" fill="#111111">Bead</text>
<line x1="112" y1="112" x2="148" y2="112" stroke="#555555" stroke-width="2" />
<rect x="150" y="92" width="110" height="40" fill="#cfe8ff" stroke="#5b8bb8" />
<text x="205" y="110" text-anchor="middle" font-size="12" fill="#111111">PCR handle /</text>
<text x="205" y="125" text-anchor="middle" font-size="12" fill="#111111">Read 1 primer</text>
<rect x="260" y="92" width="130" height="40" fill="#d9f2d0" stroke="#6aa857" />
<text x="325" y="110" text-anchor="middle" font-size="12" fill="#111111">Cell barcode</text>
<text x="325" y="125" text-anchor="middle" font-size="12" fill="#111111">(same per bead)</text>
<rect x="390" y="92" width="100" height="40" fill="#fff2b3" stroke="#c4a52a" />
<text x="440" y="110" text-anchor="middle" font-size="12" fill="#111111">UMI</text>
<text x="440" y="125" text-anchor="middle" font-size="12" fill="#111111">(random per oligo)</text>
<rect x="490" y="92" width="110" height="40" fill="#ffd9c7" stroke="#c9774c" />
<text x="545" y="110" text-anchor="middle" font-size="12" fill="#111111">Poly(dT)VN</text>
<text x="545" y="125" text-anchor="middle" font-size="12" fill="#111111">capture</text>

<text x="150" y="82" font-size="12" fill="`#555555`">5′</text>

<text x="592" y="82" font-size="12" fill="`#555555`">3′</text>

<rect x="490" y="150" width="110" height="24" fill="#e6d9f5" stroke="#8a64b5" />
<text x="545" y="167" text-anchor="middle" font-size="12" fill="#111111">poly(A) tail</text>
<rect x="600" y="150" width="100" height="24" fill="#c9b2e6" stroke="#8a64b5" />
<text x="650" y="167" text-anchor="middle" font-size="12" fill="#111111">mRNA body</text>
<text x="490" y="190" font-size="12" fill="#555555">mRNA 3′</text>
<text x="662" y="190" font-size="12" fill="#555555">5′</text>
<line x1="545" y1="134" x2="545" y2="148" stroke="#555555" stroke-dasharray="3 3" />

<text x="30" y="226" font-size="13" fill="`#111111`">Cell barcode: identical on all oligos of one bead, which assigns each read to a cell.</text>

<text x="30" y="248" font-size="13" fill="`#111111`">UMI: random per oligo, which lets PCR duplicates of one molecule be collapsed.</text>

<text x="30" y="270" font-size="13" fill="`#111111`">Reverse transcription extends the oligo 3′ end across the mRNA, writing barcode and UMI into cDNA.</text>

</svg>

Template-switching chemistries (Smart-seq family, and the 5′ and many 3′ droplet protocols) rely on the terminal transferase activity of reverse transcriptase, which adds a few non-templated nucleotides at the cDNA 5′ end. A template-switching oligonucleotide (TSO) anneals there and provides a second primer site, so cDNA can be amplified by PCR using common primers. A recognized artifact is TSO-driven strand invasion at internal sites, which creates spurious 5′ ends.

```mermaid
flowchart TD
    A["Tissue or culture"] --> B["Dissociation to cells or isolation of nuclei"]
    B --> C["Viability check, counting, optional fixation or hashing"]
    C --> D["Cell capture: droplets, wells, plates, or split-pool indexing"]
    D --> E["Lysis and mRNA capture on barcoded oligos"]
    E --> F["Reverse transcription: cell barcode and UMI added to cDNA"]
    F --> G["Pooling and cDNA amplification"]
    G --> H["Library preparation: fragmentation, adapters, indexing"]
    H --> I["Sequencing: Read 1 = barcode + UMI, Read 2 = cDNA"]
    I --> J["Demultiplexing and quantification"]
    J --> K["Cell calling, QC, and filtering"]
    K --> L["Normalization, feature selection, dimensionality reduction"]
    L --> M["Clustering, annotation, integration"]
    M --> N["Differential expression, trajectories, networks, communication"]
    N --> O["Orthogonal validation"]
```

#### Poisson Loading and Multiplets

In droplet systems, the number of cells per droplet is approximately Poisson distributed with mean $\lambda$ (cells per droplet):

$$P(k)=\frac{e^{-\lambda}\lambda^{k}}{k!}$$

Low $\lambda$ keeps most occupied droplets to a single cell but wastes capacity (most droplets are empty). The fraction of occupied droplets that contain two or more cells (the multiplet fraction) is:

$$f_{\text{multi}}=\frac{1-P(0)-P(1)}{1-P(0)}=\frac{1-e^{-\lambda}-\lambda e^{-\lambda}}{1-e^{-\lambda}}$$

**Example**

This is an idealized model that ignores bead loading statistics and cell clumping. Vendor-reported multiplet rates for commercial platforms scale approximately with the number of cells loaded and depend on chemistry version.

```python
import math

def loading_stats(lam):
    p0 = math.exp(-lam)
    p1 = lam * math.exp(-lam)
    nonempty = 1 - p0
    multiplet = 1 - p0 - p1
    return p0, p1, multiplet / nonempty

for lam in (0.05, 0.10, 0.20):
    p0, p1, mult = loading_stats(lam)
    print(f"lambda={lam:.2f} empty={p0:.1%} single={p1:.1%} "
          f"multiplets_among_nonempty={mult:.1%}")
```

**Output**

```text
lambda=0.05 empty=95.1% single=4.8% multiplets_among_nonempty=2.5%
lambda=0.10 empty=90.5% single=9.0% multiplets_among_nonempty=4.9%
lambda=0.20 empty=81.9% single=16.4% multiplets_among_nonempty=9.7%
```

Doubling the loading density roughly doubles the multiplet fraction. Mixed-species ("barnyard") experiments, such as human and mouse cells mixed together, measure the multiplet rate empirically: a barcode with substantial counts from both genomes is a cross-species doublet.

#### UMIs and Molecule Counting

A **UMI** is a short random sequence appended to each captured molecule before amplification. After PCR, reads sharing the same cell barcode, UMI, and gene (and similar mapping position) are collapsed into one molecule, which removes amplification bias from the count.

For a gene with $n$ molecules in a cell and $U=4^{L}$ possible UMIs of length $L$, random assignment produces collisions (two molecules sharing a UMI). The expected number of distinct UMIs observed is:

$$E[d]=U\left[1-\left(1-\frac{1}{U}\right)^{n}\right]$$

The collision-corrected estimator of the true molecule number from the observed distinct UMI count $d$ is:

$$\hat{n}=\frac{\ln\!\left(1-d/U\right)}{\ln\!\left(1-1/U\right)}$$

**Example**

```python
import math

def expected_distinct(n_molecules, umi_len):
    U = 4 ** umi_len
    return U * (1 - (1 - 1 / U) ** n_molecules)

def correct_umi_count(d_observed, umi_len):
    U = 4 ** umi_len
    return math.log(1 - d_observed / U) / math.log(1 - 1 / U)

d = expected_distinct(5000, 8)          # short 8-nt UMI, 5000 molecules
print(round(d))
print(round(correct_umi_count(d, 8)))
```

**Output**

```text
4814
5000
```

With a short 8-nt UMI and 5,000 molecules, about 3.7% of molecules are lost to collisions in this idealized calculation, which the correction recovers. Modern chemistries use 10 to 12 nt UMIs, where collisions are negligible except for extremely abundant transcripts.

Practical UMI handling must also address sequencing and PCR errors within UMIs. Quantifiers merge UMIs within a Hamming distance of 1 that map to the same gene (directional or "adjacency" network methods, as in UMI-tools, STARsolo `1MM_All`, Cell Ranger).

#### Capture Efficiency and Technical Dropout

Only a fraction of the mRNA molecules in a cell are captured and converted to cDNA. If the per-molecule capture and conversion efficiency is $p$ and a gene has $m$ molecules in the cell, the probability of observing zero molecules is:

$$P(\text{zero})=(1-p)^{m}\approx e^{-pm}$$

**Example**

With $p=0.1$ and $m=10$ transcripts, $P(\text{zero})=0.9^{10}\approx 0.349$. About one third of cells that truly express this gene at ten copies show a zero count purely from sampling. Efficiencies on the order of ten percent are commonly cited for droplet methods but vary by chemistry, cell type, and RNA content, and should be treated as approximate.

Zeros in single-cell data therefore mix true biological absence with sampling loss. Evidence from negative-control experiments suggests that UMI-based droplet counts are well described by negative binomial or Poisson-type models without needing extra zero inflation, whereas read-based or full-length plate data without UMIs can show additional technical zeros [Inference].

#### Multiplexing and Sample Hashing

Pooling samples before loading reduces batch effects and cost, and lets multiplets spanning different samples be identified.

| Strategy | Mechanism | Notes |
| --- | --- | --- |
| Cell hashing (hashtag oligos, HTOs) | Oligo-tagged antibodies against ubiquitous surface proteins label each sample | Identifies inter-sample doublets, same-sample doublets remain undetected |
| Lipid- or cholesterol-tagged oligos (MULTI-seq and commercial equivalents) | Oligo barcodes inserted into the membrane | Works for cells and nuclei |
| Genotype-based demultiplexing | Natural SNPs distinguish donors (demuxlet, Vireo, souporcell, scSplit) | Needs genetically distinct individuals |
| Combinatorial indexing | Sample-level barcode introduced in the first round | Intrinsic to split-pool methods |

#### Sequencing Depth and Saturation

Droplet methods are typically sequenced to tens of thousands of reads per cell for gene expression, though recommendations vary by chemistry and goal. **Sequencing saturation** is commonly reported as:

$$\text{Saturation}=1-\frac{n_{\text{unique (cell, UMI, gene) combinations}}}{n_{\text{confidently mapped reads}}}$$

As saturation increases, additional reads mostly resample molecules already counted. Beyond moderate saturation, profiling more cells usually yields more information per sequencing dollar than deeper sequencing of the same cells, but the optimum depends on the question (rare-cell detection, isoforms, lowly expressed genes).

For detecting a population of fractional abundance $f$ in a sample of $N$ cells, the number of captured cells of that population follows approximately $\mathrm{Binomial}(N,f)$, so the probability of recovering at least $k$ such cells is $P(X\ge k)$. This calculation motivates profiling many cells when rare populations matter.

### Computational Workflow

#### Preprocessing and Quantification

Raw reads typically pair a barcode and UMI read (Read 1) with a cDNA read (Read 2). Quantifiers extract and error-correct barcodes against a whitelist, align or pseudoalign the cDNA read, collapse UMIs, and produce a cell-by-gene matrix.

| Tool | Approach | Notes |
| --- | --- | --- |
| Cell Ranger | STAR-based alignment, bundled for 10x data | Standard vendor pipeline, multiple product-specific modes |
| STARsolo | STAR with integrated barcode and UMI handling | Open source, supports many chemistries, can mimic Cell Ranger |
| Alevin / alevin-fry (simpleaf) | Selective alignment, UMI resolution | Fast, supports splice-aware counting |
| kallisto and bustools (`kb-python`) | Pseudoalignment, BUS file format | Fast, supports nascent and mature RNA counting |
| zUMIs, dropSeqPipe, scPipe | Pipelines for plate and droplet data | Useful for Smart-seq3 and custom protocols |

Command-line options vary across versions, so consult each tool's documentation.

```bash
# Cell Ranger (10x gene expression)
cellranger count --id=sample1 \
    --transcriptome=refdata-gex-GRCh38-2020-A \
    --fastqs=fastqs/ --sample=S1 \
    --create-bam=false

# STARsolo for 10x 3' v3 chemistry (16-nt barcode, 12-nt UMI)
STAR --genomeDir star_index \
     --readFilesIn cDNA_R2.fastq.gz barcode_R1.fastq.gz \
     --readFilesCommand zcat \
     --soloType CB_UMI_Simple \
     --soloCBwhitelist 3M-february-2018.txt \
     --soloCBstart 1 --soloCBlen 16 \
     --soloUMIstart 17 --soloUMIlen 12 \
     --soloFeatures Gene GeneFull \
     --soloCellFilter EmptyDrops_CR \
     --runThreadN 8 --outFileNamePrefix sample1.
```

The `GeneFull` feature counts reads over introns as well as exons, which is generally appropriate for single-nucleus data, where a large fraction of reads are intronic.

#### Cell Calling and Ambient RNA

In droplet data most barcodes are empty droplets that contain only ambient RNA released by lysed cells. A **barcode rank plot** (UMI counts versus barcode rank, log scale) shows a steep drop between cell-containing and empty barcodes, the "knee" and "inflection". Simple thresholds on this curve can miss cells with low RNA content, so statistical methods such as **EmptyDrops** test whether each barcode's profile differs from the ambient profile estimated from empty droplets.

**Ambient RNA contamination** adds soup transcripts to every cell. A simple model for the expected count of gene $g$ in droplet $j$ is:

$$E[x_{gj}]=(1-\rho_j)\,\mu_{gj}+\rho_j\,N_j\,p_g$$

Here $\mu_{gj}$ is the true cell-derived expression, $\rho_j$ is the contamination fraction, $N_j$ is the droplet's total UMI count, and $p_g$ is the ambient profile from empty droplets. Tools such as **SoupX**, **DecontX**, and **CellBender** estimate and subtract or model this contribution. Contamination is most visible as marker genes of abundant cell types (hemoglobin, immunoglobulin, mitochondrial transcripts) appearing in unrelated cells.

#### Quality Control and Filtering

| Metric | Meaning | Typical problem indicated |
| --- | --- | --- |
| Total UMI counts per cell (`nCount`) | Library size | Very low: empty droplet or damaged cell; very high: possible multiplet |
| Genes detected per cell (`nFeature`) | Complexity | Low: poor capture; high: multiplet |
| Mitochondrial fraction | Share of counts from mitochondrial genes | High: stressed or dying cells with cytoplasmic leakage (threshold is tissue dependent, since some tissues like heart and kidney are naturally high) |
| Ribosomal fraction | Share of ribosomal protein genes | Cell-type or quality dependent |
| Fraction of reads in intronic regions | Nuclear versus cytoplasmic RNA | Distinguishes nuclei from cells |
| Hemoglobin or other contaminant genes | Ambient RNA or blood contamination | Sample-specific contamination |
| Doublet score | Probability of being a multiplet | Mixed marker expression |

Fixed thresholds do not transfer between tissues and chemistries. A common data-adaptive approach flags cells deviating by more than a chosen number of **median absolute deviations (MAD)** from the median of each metric (log-transformed for counts), applied per sample.

#### Doublet Detection

Computational doublet detectors simulate artificial doublets by combining profiles of random cell pairs, then score each real cell by how similar it is to simulated doublets in the neighborhood graph. Tools include Scrublet, DoubletFinder, scDblFinder, and DoubletDetection. Homotypic doublets (two cells of the same type) are largely undetectable from expression, and expected doublet rates are used as calibration. Detection should be run per sample (per library), not on merged data.

#### Normalization

Library sizes differ across cells for technical reasons (capture efficiency, amplification) and biological ones (cell size). The most common baseline is size-factor normalization followed by log transformation:

$$\tilde{x}_{gj}=\ln\!\left(1+\frac{x_{gj}}{s_j}\cdot 10^{4}\right),\qquad s_j=\sum_g x_{gj}$$

This is the log of counts per ten thousand plus a pseudocount of one. The log transformation with a pseudocount can distort distributions for low counts, and the choice of scale factor interacts with the pseudocount [Inference]. Alternatives include:

| Method | Idea |
| --- | --- |
| scran pooling-based size factors | Deconvolves size factors estimated from pools of cells, more robust to composition than raw library size |
| sctransform | Regularized negative binomial regression of each gene on sequencing depth, output as Pearson residuals |
| Analytic Pearson residuals | Residuals from a fixed-dispersion NB model without per-gene fitting |
| Latent variable models (scVI) | Deep generative model on raw counts, with batch and depth as covariates |

Pearson residuals for a negative binomial model are:

$$z_{gj}=\frac{x_{gj}-\mu_{gj}}{\sqrt{\mu_{gj}+\mu_{gj}^{2}/\theta_g}}$$

Here $\mu_{gj}$ is the expected count given sequencing depth and $\theta_g$ is the gene-specific overdispersion. Residuals are usually clipped to a bounded range (for example, $\pm\sqrt{N/30}$ in sctransform, where $N$ is the number of cells) to limit the influence of outliers.

#### Feature Selection and Dimensionality Reduction

Most of the more than twenty thousand genes carry little informative variation. **Highly variable gene (HVG)** selection retains a few thousand genes with variance exceeding that expected from their mean expression (for example, Seurat and Scanpy flavors, scran `modelGeneVar`, deviance-based selection). Principal component analysis (PCA) on the HVG matrix reduces the data to a few tens of components that capture the main axes of variation and denoise the data. The number of components retained is chosen by an elbow plot, permutation tests, or a robustness check across values.

#### Graph-Based Clustering

Clustering usually builds a $k$-nearest-neighbor (kNN) graph in PCA space (optionally a shared-nearest-neighbor graph), then applies community detection such as the **Leiden** algorithm (preferred over Louvain, since it guarantees well-connected communities). Modularity with a resolution parameter $\gamma$ is:

$$Q=\frac{1}{2m}\sum_{i,j}\left[A_{ij}-\gamma\frac{k_ik_j}{2m}\right]\delta(c_i,c_j)$$

Here $A_{ij}$ is the adjacency matrix, $k_i$ is the degree of node $i$, $m$ is the total edge weight, and $\delta(c_i,c_j)=1$ if cells $i$ and $j$ are in the same cluster. Higher $\gamma$ produces more, smaller clusters. Because resolution is a free parameter, "the correct" number of clusters does not exist. Clusters should be assessed for stability (resampling, consensus clustering), marker-gene support, and consistency with biology.

#### Visualization

UMAP and t-SNE embed the high-dimensional neighborhood structure into two dimensions. They are useful for display, but relative distances between distant clusters, cluster sizes, and apparent continuity are not quantitatively reliable, and different random seeds or parameters change the layout. Quantitative claims should be based on the underlying high-dimensional data, not on the 2-D embedding.

#### Batch Correction and Integration

Technical differences between samples, donors, chemistries, and labs can exceed biological differences. Integration methods align shared cell populations across batches.

| Method | Approach |
| --- | --- |
| Harmony | Iterative soft clustering and linear correction in PCA space |
| Seurat anchors (CCA, RPCA) | Mutual nearest neighbor anchors between datasets |
| MNN, fastMNN, Scanorama | Mutual nearest neighbor correction |
| BBKNN | Batch-balanced kNN graph |
| scVI, scANVI, scArches | Variational autoencoder with batch covariates, optional label transfer, reference mapping for new data |
| LIGER | Integrative non-negative matrix factorization |

Benchmarks (for example, the scIB framework) assess both removal of batch effects (kBET, iLISI, graph connectivity) and conservation of biological variation (ARI, NMI, cell-type silhouette, cLISI). Over-correction can erase real biology, particularly when cell-type composition differs across batches, so the correction method must be chosen and validated for the dataset. When batch is perfectly confounded with condition, no method can separate them.

#### Cell Type Annotation

| Approach | Description | Examples |
| --- | --- | --- |
| Manual marker-based | Inspect differentially expressed genes and known markers per cluster | Canonical marker panels |
| Reference-based classification | Score cells against annotated reference expression profiles | SingleR, CellTypist, Azimuth |
| Label transfer and reference mapping | Project query onto a reference embedding | Seurat transfer, scANVI, scArches, Symphony |
| Automated marker enrichment | Gene-set based scoring | AUCell, UCell, scType |

Annotation should use consistent vocabulary, ideally the Cell Ontology, and distinguish confident labels from ambiguous or unknown cells. Reference labels carry the biases of the reference (tissue, species, disease state).

#### Differential Expression

Naively comparing cells between conditions treats each cell as independent, but cells from one donor share biology and handling, so this is pseudoreplication and inflates false positives. The recommended strategy is **pseudobulk** analysis: sum counts per sample and per cell type, then apply bulk RNA-seq methods (DESeq2, edgeR, limma-voom) with donors or samples as replicates. Mixed-effects models with a donor random effect are an alternative.

Differential expression between clusters defined from the same data is circular ("double dipping"), because clusters were chosen to maximize expression differences. P-values from such tests are descriptive for ranking markers, not valid hypothesis tests. Proposed remedies include count splitting and synthetic-null approaches (such as ClusterDE).

Differential abundance (changes in cell-type proportions between conditions) is tested with compositional-aware methods (scCODA, propeller) or neighborhood-based methods (Milo, DA-seq). Proportions are compositional, so an increase in one cell type decreases the others' share.

#### Trajectory Inference and RNA Velocity

**Pseudotime** methods order cells along inferred continuous processes (Monocle 3, Slingshot, PAGA, diffusion pseudotime). They assume that a continuous trajectory exists and that the sampled cells cover it. Pseudotime is not real time.

**RNA velocity** uses the ratio of unspliced (nascent) to spliced (mature) transcripts to infer the short-term direction of change. With unspliced abundance $u$, spliced abundance $s$, transcription rate $\alpha$, splicing rate $\beta$, and degradation rate $\gamma$:

$$\frac{du}{dt}=\alpha-\beta u,\qquad \frac{ds}{dt}=\beta u-\gamma s$$

The velocity of a gene in a cell is $v=ds/dt=\beta u-\gamma s$. A positive velocity means more nascent RNA than expected at steady state, implying upregulation. Tools include velocyto, scVelo (steady-state and dynamical models), and CellRank (which combines velocity with transcriptional similarity to compute fate probabilities). The method assumes constant kinetic rates per gene and simple dynamics, which fail for systems with complex transcriptional kinetics or without clear induction and repression phases, so velocity arrows are hypotheses.

Metabolic labeling methods (4sU incorporation with chemical conversion, as in scSLAM-seq or scNT-seq) measure new versus old RNA directly and avoid some velocity assumptions.

#### Regulatory Networks, Communication, and Copy Number

| Analysis | Tools | Notes |
| --- | --- | --- |
| Gene regulatory networks | SCENIC and pySCENIC (GRNBoost2 co-expression, motif pruning, AUCell regulon activity), CellOracle | Inferred regulons are associative, and need motif and accessibility support |
| Cell-cell communication | CellPhoneDB, CellChat, NicheNet, LIANA | Based on ligand and receptor co-expression, and does not prove signaling |
| Copy-number inference from RNA | inferCNV, CopyKAT, Numbat | Infers large-scale gains and losses from expression, Numbat adds allelic information |
| Cell-cycle scoring | Seurat `CellCycleScoring`, Scanpy `score_genes_cell_cycle` | Regression can remove real biology in proliferating tissues |
| Gene set activity | AUCell, UCell, GSVA, decoupler | Per-cell pathway scores |

#### Worked Example: Scanpy

**Example**

Function names and defaults vary across Scanpy versions, and some functions require optional dependencies (for example, `scrublet` and `leidenalg` or `igraph`).

```python
import numpy as np
import scanpy as sc
from scipy.stats import median_abs_deviation

adata = sc.read_10x_h5("filtered_feature_bc_matrix.h5")
adata.var_names_make_unique()

# QC metrics
adata.var["mt"] = adata.var_names.str.startswith("MT-")   # "mt-" for mouse
sc.pp.calculate_qc_metrics(adata, qc_vars=["mt"], percent_top=None,
                           log1p=False, inplace=True)

def mad_outlier(x, nmads=5):
    med = np.median(x)
    mad = median_abs_deviation(x)
    return (x < med - nmads * mad) | (x > med + nmads * mad)

obs = adata.obs
outlier = (
    mad_outlier(np.log1p(obs["total_counts"]))
| mad_outlier(np.log1p(obs["n_genes_by_counts"]))
| mad_outlier(obs["pct_counts_mt"], 3)
| (obs["pct_counts_mt"] > 8)     # threshold is tissue dependent
)
adata = adata[~outlier].copy()

# Doublet scoring (per sample)
sc.pp.scrublet(adata)
adata = adata[~adata.obs["predicted_doublet"]].copy()

# Keep raw counts, then normalize
adata.layers["counts"] = adata.X.copy()
sc.pp.normalize_total(adata, target_sum=1e4)
sc.pp.log1p(adata)

# Feature selection, PCA, graph, clustering, embedding
sc.pp.highly_variable_genes(adata, n_top_genes=2000)
sc.pp.pca(adata, n_comps=50)
sc.pp.neighbors(adata, n_neighbors=15, n_pcs=30)
sc.tl.leiden(adata, resolution=0.5, flavor="igraph",
             n_iterations=2, directed=False)
sc.tl.umap(adata)

# Marker genes per cluster (descriptive ranking)
sc.tl.rank_genes_groups(adata, "leiden", method="wilcoxon")
```

For multi-batch data, integration can be added before building the neighbor graph:

```python
import scanpy.external as sce
sce.pp.harmony_integrate(adata, key="batch")
sc.pp.neighbors(adata, use_rep="X_pca_harmony")
```

Pseudobulk aggregation for differential expression between conditions, with donors as replicates:

```python
# Sum raw counts per sample within one annotated cell type
tcell = adata[adata.obs["cell_type"] == "T cell"]
pb = sc.get.aggregate(tcell, by="sample", func="sum", layer="counts")
pb.X = pb.layers["sum"]
# Attach sample-level metadata (condition, batch) to pb.obs, then export
# the count matrix for DESeq2 or edgeR.
```

```r
library(DESeq2)
dds <- DESeqDataSetFromMatrix(countData = pb_counts,   # genes x samples
                              colData   = pb_meta,
                              design    = ~ batch + condition)
dds <- DESeq(dds)
res <- results(dds, contrast = c("condition", "disease", "healthy"))
```

#### Worked Example: Seurat

```r
library(Seurat)

counts <- Read10X_h5("filtered_feature_bc_matrix.h5")
obj <- CreateSeuratObject(counts, min.cells = 3, min.features = 200)
obj[["percent.mt"]] <- PercentageFeatureSet(obj, pattern = "^MT-")
obj <- subset(obj, subset = nFeature_RNA > 200 & percent.mt < 10)

obj <- SCTransform(obj, vars.to.regress = "percent.mt")   # regularized NB
obj <- RunPCA(obj)
obj <- FindNeighbors(obj, dims = 1:30)
obj <- FindClusters(obj, resolution = 0.5)
obj <- RunUMAP(obj, dims = 1:30)
markers <- FindAllMarkers(obj, only.pos = TRUE)
```

**Output**

The workflow yields an object with a cells-by-genes matrix, per-cell metadata (cluster labels, QC metrics), low-dimensional embeddings (PCA, UMAP), a neighbor graph, and a table of marker genes for each cluster. Exact numbers of cells and clusters depend on the dataset.

### Single-Cell ATAC-seq and Chromatin Accessibility

**scATAC-seq** profiles open chromatin in individual nuclei with the hyperactive **Tn5 transposase**, which simultaneously cuts accessible DNA and inserts sequencing adapters (tagmentation). Cells are indexed by droplet barcoding or combinatorial indexing. Each cell yields only thousands of unique fragments, and each genomic locus has at most two copies per diploid cell, so data are extremely sparse and often treated as binary.

Key QC metrics: number of unique fragments per cell, **TSS enrichment score** (signal at transcription start sites relative to flanks), **fraction of reads in peaks (FRiP)**, **nucleosome signal** (ratio of mononucleosomal to nucleosome-free fragments), and the fraction of reads in blacklisted regions. Thresholds vary across protocols and tissues.

Standard analysis steps:

1. Fragment file generation and peak or tile matrix construction. Peaks are often called on aggregated pseudobulk profiles of cell clusters (MACS2 or MACS3), because per-cell peak calling lacks power.
2. **Term frequency–inverse document frequency (TF-IDF)** normalization. One common formulation, for peak $i$ in cell $j$ with count $f_{ij}$ and $N$ cells, is:

$$\text{TFIDF}_{ij}=\frac{f_{ij}}{\sum_{i}f_{ij}}\cdot\ln\!\left(1+\frac{N}{n_i}\right)$$

Here $n_i=\sum_j f_{ij}$ is the total count for peak $i$ across cells. Implementations differ in scaling and log placement.

3. **Latent semantic indexing (LSI)**: singular value decomposition of the TF-IDF matrix. The first component often correlates with sequencing depth and is commonly excluded after checking.

4. Clustering, UMAP, and gene activity scoring (accessibility near gene bodies and promoters as a proxy for expression).

5. Motif activity inference with **chromVAR** (bias-corrected deviation of motif-containing peak accessibility), and TF footprinting on pseudobulk data.

6. Peak-to-gene linkage by correlating accessibility with expression across cells (in multiome data) or via integration.

Tools: ArchR, Signac, SnapATAC2, cisTopic, EpiScanpy. Multiome assays profile RNA and ATAC in the same nucleus, which allows direct linkage of regulatory elements to genes and joint embeddings (Seurat weighted nearest neighbors, MOFA+, MultiVI, GLUE).

### Single-Cell DNA Sequencing

Single cells contain about 6 pg of DNA, so **whole-genome amplification (WGA)** is required before sequencing.

| WGA method | Mechanism | Strengths | Weaknesses |
| --- | --- | --- | --- |
| MDA (multiple displacement amplification) | Phi29 polymerase with random primers, isothermal | High genome coverage breadth and high yield | Uneven amplification, allelic dropout, chimeras |
| MALBAC | Quasi-linear pre-amplification followed by PCR | Better uniformity for copy number | Higher polymerase error rate |
| DOP-PCR and related PCR methods | Degenerate oligonucleotide primed PCR | Low-depth copy-number profiling | Low coverage breadth |
| PTA (primary template-directed amplification) | Limits amplification to the original template | More uniform coverage and lower error for SNV calling | Protocol complexity |
| Direct library preparation (for example, DLP+) | Tagmentation without WGA in nanoliter wells | Low bias for copy number across thousands of cells | Low coverage per cell |
| LIANTI and similar | Linear amplification via transposition and in vitro transcription | Low error rates | Specialized protocol |

**Copy number analysis.** Low-depth sequencing (often around 0.01 to 1× per cell) is binned into fixed-size or variable-size windows, read counts are GC- and mappability-corrected, and segmentation (circular binary segmentation or hidden Markov models) assigns integer copy numbers. Resolution depends on depth: shallow data resolves megabase-scale events. Tools: Ginkgo, HMMcopy, SCOPE, CHISEL, and others.

**Single-nucleotide variants.** Calling somatic SNVs in a single cell is difficult because of allelic dropout (one allele fails to amplify), amplification errors misread as mutations, and low per-site coverage. Strategies include PTA or other low-error WGA, joint calling across related cells, and matching to bulk data (SCcaller, Monovar, SCAN2). Single-cell DNA sequencing is used to study clonal evolution in cancer, somatic mosaicism in neurons and normal tissues, and mutation rates.

### Single-Cell Epigenomics and 3D Genome

| Assay | Measurement | Notes |
| --- | --- | --- |
| scBS-seq, snmC-seq, sci-MET | DNA methylation at single-CpG resolution (bisulfite conversion) | Sparse per-cell coverage, often analyzed in genomic bins or gene bodies |
| scNMT-seq, scM&T-seq | Nucleosome positioning, methylation, and transcription in the same cell | Technically demanding |
| scCUT&Tag, scChIC-seq | Histone modifications or TF binding | Very sparse per cell (low unique fragments), usually pooled by cluster |
| Single-cell Hi-C, Dip-C | Chromatin contacts | Sparse contact maps, requires specialized imputation |
| Single-cell DamID (scDam&T) | Lamina or protein contacts with transcriptome | Genome-wide protein-DNA contact |

### Multimodal and Perturbation-Linked Methods

#### CITE-seq and Surface Proteins

**CITE-seq** labels cells with antibodies conjugated to oligonucleotide **antibody-derived tags (ADTs)** that carry a barcode and a capture handle, so protein abundance is read together with the transcriptome. ADT data are noisy, with non-specific binding background. Common normalization is the **centered log-ratio (CLR)**, as implemented in Seurat:

$$\mathrm{CLR}(x_i)=\ln\!\left(1+\frac{x_i}{\exp\!\left(\frac{1}{n}\sum_{k=1}^{n}\ln(1+x_k)\right)}\right)$$

Here $x_i$ is the ADT count for feature $i$ and $n$ is the number of values over which the geometric mean is taken (across features in a cell, or across cells for a feature, depending on implementation and the `margin` choice). Alternatives such as **DSB** use empty droplets to model and remove background and per-cell technical noise.

#### Perturb-seq

**Perturb-seq** couples pooled CRISPR perturbations (knockout, CRISPRi, CRISPRa) to single-cell expression readouts. Each cell's guide RNA identity is captured either through a polyadenylated guide-containing transcript (CROP-seq) or through guide capture sequences (direct capture). Analysis relates guide identity to expression changes, using low multiplicity of infection so that most cells carry one guide, or modeling multi-guide cells explicitly. This supports gene regulatory network inference, functional clustering of genes, and mapping of variant or enhancer effects on the transcriptome.

#### Immune Repertoire Profiling

5′ single-cell kits with V(D)J enrichment read paired alpha and beta TCR or heavy and light BCR chains in the same cell as its transcriptome. Cells sharing the same CDR3 sequences define **clonotypes**, which can be linked to phenotype (for example, exhausted, memory, or effector T cells) and antigen specificity (with barcoded pMHC multimers). Tools: Cell Ranger V(D)J, TRUST4, MiXCR, Scirpy, scRepertoire, Immcantation.

#### Lineage Tracing

Heritable marks allow reconstruction of cell lineage relationships:

- **Engineered CRISPR scar barcodes** accumulate indels in a target array over time (for example, GESTALT, LINNAEUS, CARLIN), with tree reconstruction by tools such as Cassiopeia.
- **Lentiviral or transposon barcodes** label clones at one time point (for example, LARRY, CellTag) and track descendant fates.
- **Natural markers**: mitochondrial DNA variants captured by scATAC-seq or full-length RNA-seq, and somatic mutations or copy-number events.

Lineage tracing is typically combined with transcriptome readout to connect fate with state.

#### Spatial Context

Dissociated single-cell data lose tissue location. Spatial transcriptomics platforms (sequencing-based capture arrays and imaging-based in situ methods) recover location. Integration tools map single-cell references onto spatial data to deconvolve multi-cell spots or impute unmeasured genes (cell2location, RCTD, Tangram).

### Long-Read Single-Cell Sequencing

Short-read 3′ or 5′ counting methods read only one end of each transcript. Long-read sequencing (Oxford Nanopore or PacBio) of barcoded full-length cDNA recovers isoform structure at single-cell resolution, including alternative splicing, fusions, and polyadenylation variants. Challenges include higher per-read error rates, which complicate barcode and UMI assignment (usually handled by pairing with short-read data or by dedicated tools such as BLAZE, Sicelore, FLAMES, IsoQuant, and vendor workflows), lower throughput per cell, and truncated cDNA. Concatenation approaches (for example, PacBio MAS-seq) increase throughput. Smart-seq3 provides isoform information with short reads through full-length coverage with UMIs at the 5′ end.

### Statistical and Conceptual Considerations

**Count distributions.** Single-cell UMI counts for a gene are often modeled with a negative binomial distribution, with variance:

$$\mathrm{Var}(x)=\mu+\frac{\mu^{2}}{\theta}$$

Here $\theta$ is the inverse dispersion. Overdispersion reflects biological variability and technical noise. Transcriptional bursting is a biological source of overdispersion.

**Replication.** The experimental unit is the donor or biological sample. Ten thousand cells from one donor do not make ten thousand replicates. Power comes mainly from the number of donors, and cells per donor determine the precision of each donor's estimate, especially for rare cell types.

**Batch and confounding.** Randomize samples across processing batches and use multiplexing so that biological groups are balanced within each run.

**Embedding and cluster claims.** Cluster numbers and shapes of low-dimensional embeddings are analysis choices, not ground truth.

**Imputation.** Methods that smooth or impute expression (MAGIC, ALRA, deep models) can introduce spurious correlations and false structure, so they are best used for visualization, not for downstream inference.

**Multiple testing.** Hundreds of clusters, thousands of genes, and numerous contrasts require false-discovery-rate control. The effective sample size remains the number of independent biological replicates.

### Data Structures, Formats, and Repositories

An **AnnData** object (Python) stores a cells-by-features matrix `X` with annotations: `obs` (cell metadata), `var` (gene metadata), `layers` (alternative matrices, such as raw counts), `obsm` (embeddings like PCA and UMAP), `obsp` (graphs), and `uns` (unstructured results). R ecosystems use `SingleCellExperiment` and `Seurat` objects, and `MuData`, `MultiAssayExperiment`, and Seurat multi-assay objects handle multimodal data.

| Format | Content |
| --- | --- |
| FASTQ | Raw reads (barcode, UMI, cDNA) |
| BAM / CRAM | Alignments with barcode and UMI tags |
| MTX plus barcodes and features files | Sparse count matrix (10x style) |
| HDF5 (`.h5`), h5ad, loom, Zarr | Binary matrices and annotations |
| `fragments.tsv.gz` plus index | scATAC-seq fragment coordinates per cell barcode |
| Seurat `.rds`, SingleCellExperiment `.rds` | R objects |

Public resources include NCBI GEO and SRA, ENA, ArrayExpress, the Human Cell Atlas Data Portal, CZ CELLxGENE (with a standardized schema and Census for large-scale access), the Broad Single Cell Portal, Tabula Sapiens and Tabula Muris, and the Allen Brain Cell Atlas. Metadata should follow community reporting standards, including sample, donor, protocol, and reference genome and annotation versions.

### Applications

| Field | Representative uses |
| --- | --- |
| Cell atlases | Reference maps of cell types across organs, developmental stages, and species |
| Developmental biology | Fate mapping, trajectory inference, lineage reconstruction |
| Immunology | Immune cell subsets, activation states, clonal expansion, vaccine and infection responses |
| Oncology | Tumor heterogeneity, clonal evolution, microenvironment composition, therapy resistance states |
| Neuroscience | Neuronal and glial cell types, regional specialization, disease-associated states (often with nuclei) |
| Infectious disease | Host response and viral infection heterogeneity, dual host-pathogen profiling |
| Human genetics | Cell-type-specific eQTLs, single-cell GWAS follow-up, variant effect mapping |
| Functional genomics | Perturb-seq screens, enhancer perturbations, drug response profiling |
| Plant and microbial biology | Cell-type resolution in plant tissues (protoplasts or nuclei), microbial single-cell RNA-seq with specialized chemistries |

### Emerging Directions

- **Scale.** Combinatorial indexing and optimized droplet platforms profile millions of cells per study, and large consortia build integrated atlases.
- **Foundation models.** Large transformer-based models pretrained on millions of single-cell profiles (for example, scGPT, Geneformer, scFoundation, UCE) aim to provide transferable embeddings and perturbation prediction. Published benchmarks report mixed results compared with well-tuned simpler baselines, and performance depends on the task and evaluation design [Inference].
- **Multi-omics and spatial multiomics.** Joint profiling of RNA, chromatin, protein, and spatial position in the same cell or tissue section.
- **Temporal and kinetic information.** Metabolic labeling, live-cell recording, and lineage barcodes add dynamics to snapshot data.
- **Single-cell proteomics.** Mass-spectrometry-based approaches (for example, nanoliter-scale sample preparation) and mass cytometry complement sequencing, though they are not sequencing methods, and protein depth per cell remains limited.
- **Clinical translation.** Single-cell profiling is explored for biomarker discovery, minimal residual disease detection, and patient stratification, subject to validation and standardization.

### Common Pitfalls

1. **Treating cells as replicates.** Pseudoreplication inflates significance, so use pseudobulk or mixed models with donors as the unit.
2. **Confounding batch and condition.** If each condition is processed in a separate run, technical and biological differences are inseparable.
3. **Fixed QC thresholds applied blindly.** Mitochondrial and complexity thresholds vary by tissue, cell type, and chemistry.
4. **Ambient RNA and doublets ignored.** They create false cell types, spurious co-expression, and apparent intermediate states.
5. **Over-interpreting UMAP or t-SNE.** Distances and cluster shapes in 2-D embeddings are not quantitative.
6. **Over-clustering or under-clustering.** The resolution parameter is arbitrary, so support clusters with markers, stability analysis, and biology.
7. **Double dipping.** Testing for differences between clusters defined by the same data yields invalid p-values.
8. **Over-correction during integration.** Removing real condition effects or merging distinct cell types.
9. **Using imputed data for inference.** Smoothing creates artifactual correlations.
10. **Misinterpreting RNA velocity and pseudotime.** Directions and orderings depend on model assumptions, and many systems violate them.
11. **Dissociation artifacts.** Stress-response genes can be mistaken for biological signal, particularly if tissue processing differs between groups.
12. **Cell-type composition bias.** Dissociation and capture are not equally efficient for all cell types, so proportions in the data may not equal proportions in the tissue.
13. **Reference mismatch.** Annotating cells against a reference from a different tissue, species, or disease state produces confident but wrong labels.
14. **Insufficient annotation versioning.** Differences in genome build, gene annotation, and pre-mRNA counting change gene counts and cell type markers.

### Best Practices

- Define the biological question and sample size at the level of donors before choosing the platform. Match the technology to the question: plate-based full-length methods for isoforms and sensitivity, droplet or combinatorial methods for cell-type discovery and rare populations, nuclei for frozen tissue, and multiome or ADT assays when regulatory or protein information is needed.
- Balance conditions across batches, use sample multiplexing (hashing or genetic demultiplexing) where possible, and record all processing metadata.
- Prepare high-viability suspensions, minimize dissociation time, and consider nuclei isolation when stress artifacts or tissue properties are a concern.
- Run per-sample QC (barcode rank plots, ambient RNA estimates, doublet detection) with data-adaptive thresholds, and report the thresholds used.
- Retain raw counts in the data object alongside normalized values.
- Use pseudobulk or mixed-model approaches for condition comparisons and treat clustering-based tests as descriptive.
- Validate cell-type annotations with markers and reference mapping, and validate key findings with orthogonal assays (flow cytometry, imaging, in situ hybridization, perturbation).
- Evaluate integration with both batch-mixing and biology-conservation metrics.
- Use versioned, containerized workflows (Nextflow, Snakemake, nf-core/scrnaseq), record software and reference versions, and deposit raw data, processed matrices, and code in public repositories.

**Key Points**

- Single-cell sequencing resolves heterogeneity by barcoding molecules from individual cells with cell barcodes and UMIs, and it extends beyond RNA to chromatin accessibility, DNA copy number and variants, methylation, surface proteins, immune receptors, perturbations, and lineages.
- Technical features such as Poisson loading, doublets, ambient RNA, limited capture efficiency, and amplification bias shape the data and must be modeled or filtered.
- The core computational workflow comprises quantification, cell calling, QC, normalization, feature selection, dimensionality reduction, graph clustering, integration, and annotation.
- Valid inference requires treating donors or samples as replicates (pseudobulk or mixed models), avoiding circular testing, and treating embeddings, pseudotime, velocity, and communication results as hypotheses.
- Platform choice trades cell throughput, per-cell sensitivity, transcript coverage, cost, and compatibility with sample type.
- Orthogonal validation, careful batch design, and transparent reporting underpin reliable single-cell studies.

**Related Topics**

- RNA sequencing and transcriptomics (bulk RNA-seq quantification and differential expression)
- Spatial transcriptomics and spatial multiomics
- Chromatin accessibility assays and regulatory genomics (ATAC-seq, CUT&Tag)
- Dimensionality reduction (PCA, UMAP, t-SNE) and manifold learning
- Graph-based clustering and community detection
- Batch effect correction and data integration methods
- Variational autoencoders and deep generative models for omics (scVI)
- Trajectory inference, RNA velocity, and cell fate modeling
- Gene regulatory network inference
- Immune repertoire sequencing (TCR and BCR)
- CRISPR screens and Perturb-seq
- Lineage tracing and clonal analysis
- Somatic mutation and cancer genomics at single-cell resolution
- Long-read transcriptomics and isoform analysis
- Human Cell Atlas and reference atlases, Cell Ontology
- Foundation models for single-cell biology
- Reproducible workflows and FAIR data sharing in genomics
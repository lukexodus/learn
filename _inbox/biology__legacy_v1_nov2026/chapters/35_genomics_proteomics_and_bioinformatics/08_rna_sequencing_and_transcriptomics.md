## RNA Sequencing and Transcriptomics


### Overview

The **transcriptome** is the complete set of RNA molecules produced by a genome in a given cell, tissue, or condition. It includes messenger RNAs (mRNAs), ribosomal RNAs (rRNAs), transfer RNAs (tRNAs), small RNAs, long non-coding RNAs (lncRNAs), circular RNAs, and other transcripts. **Transcriptomics** is the genome-wide study of these RNAs: which genes are expressed, how much, in which isoforms, where, and when.

**RNA sequencing (RNA-seq)** is the dominant transcriptomic technology. RNA is converted to complementary DNA (cDNA), sequenced by high-throughput methods, and the resulting reads are mapped to a genome or transcriptome and counted. It supersedes hybridization microarrays because it:

- Detects novel transcripts, splice junctions, fusions, and sequence variants.
- Has a wide dynamic range and does not depend on predefined probes.
- Can resolve single cells, spatial positions, and full-length isoforms in its single-cell, spatial, and long-read variants.

**Key Points**

- RNA-seq measures relative abundance of RNA fragments, not absolute molecule counts per cell, unless spike-ins or UMIs with calibration are used.
- A typical bulk analysis proceeds through experimental design, library preparation, sequencing, QC, alignment or pseudoalignment, quantification, normalization, statistical testing, and functional interpretation.
- Count data are overdispersed, so differential expression uses negative binomial or variance-stabilized linear models rather than simple t-tests on raw counts.
- Biological replication, randomization, and batch control matter more than sequencing depth beyond moderate levels.
- Most conclusions need orthogonal validation, for example by RT-qPCR, protein assays, or targeted perturbation.

### Biological Foundations

#### Transcription, Processing, and RNA Classes

In eukaryotes, RNA polymerase II transcribes protein-coding genes into precursor mRNA (pre-mRNA). Pre-mRNA is capped at the 5′ end, spliced to remove introns, and polyadenylated at the 3′ end. A single gene can produce multiple mature isoforms through **alternative splicing**, alternative promoters, and alternative polyadenylation. Most multi-exon human genes undergo alternative splicing.

| RNA class | Typical features | Capture in standard RNA-seq |
| --- | --- | --- |
| mRNA | Capped, spliced, polyadenylated in eukaryotes | Captured by poly(A) selection or rRNA depletion |
| rRNA | Dominates total RNA (commonly cited as roughly 80–90%) | Must be removed or avoided to economize reads |
| tRNA, snRNA, snoRNA | Short, highly structured, heavily modified | Poorly captured by standard protocols |
| miRNA, siRNA, piRNA | About 20–31 nt | Need small-RNA library protocols with size selection |
| lncRNA | Over 200 nt, often low abundance, may or may not be polyadenylated | Captured by rRNA depletion and sometimes poly(A) selection |
| Circular RNA (circRNA) | Back-spliced, no free ends | Missed by poly(A) selection, needs rRNA depletion with RNase R enrichment optional |
| Pre-mRNA and nascent RNA | Intron-containing | Present in total RNA and nuclear RNA, appears as intronic reads |
| Bacterial mRNA | Not polyadenylated, operon-structured | Needs rRNA depletion, not poly(A) selection |

#### What a Read Represents

An RNA-seq read is a short sequence from one end of a cDNA fragment derived from an RNA molecule. If the fragment spans an exon–exon junction, the read aligns in two pieces separated by an intron in the genome. These **spliced reads** are the primary evidence for splice junctions.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 720 330" width="720" height="330" font-family="Arial, Helvetica, sans-serif">
<rect width="720" height="330" fill="#ffffff" />
<text x="360" y="26" text-anchor="middle" font-size="16" font-weight="bold" fill="#111111">Spliced Read Alignment to Genome and Transcript (svg_diagram)</text>
<rect x="80" y="60" width="70" height="10" fill="#3d85c6" />
<text x="160" y="69" font-size="11" fill="#111111">Read A (within exon)</text>
<rect x="150" y="85" width="40" height="10" fill="#e69138" />
<rect x="300" y="85" width="30" height="10" fill="#e69138" />
<path d="M190 90 Q245 68 300 90" fill="none" stroke="#e69138" stroke-width="1.5" stroke-dasharray="4 3" />
<text x="345" y="94" font-size="11" fill="#111111">Read B (spans junction 1)</text>
<rect x="360" y="110" width="30" height="10" fill="#6aa84f" />
<rect x="500" y="110" width="50" height="10" fill="#6aa84f" />
<path d="M390 115 Q445 93 500 115" fill="none" stroke="#6aa84f" stroke-width="1.5" stroke-dasharray="4 3" />
<text x="556" y="119" font-size="11" fill="#111111">Read C (spans junction 2)</text>
<rect x="580" y="60" width="60" height="10" fill="#3d85c6" />
<text x="570" y="69" text-anchor="end" font-size="11" fill="#111111">Read D (within exon)</text>
<line x1="60" y1="170" x2="660" y2="170" stroke="#555555" stroke-width="2" />
<rect x="60" y="158" width="130" height="24" fill="#cfe8ff" stroke="#5b8bb8" />
<rect x="300" y="158" width="90" height="24" fill="#cfe8ff" stroke="#5b8bb8" />
<rect x="500" y="158" width="160" height="24" fill="#cfe8ff" stroke="#5b8bb8" />
<text x="125" y="175" text-anchor="middle" font-size="12" fill="#111111">Exon 1</text>
<text x="345" y="175" text-anchor="middle" font-size="12" fill="#111111">Exon 2</text>
<text x="580" y="175" text-anchor="middle" font-size="12" fill="#111111">Exon 3</text>
<text x="245" y="152" text-anchor="middle" font-size="11" fill="#555555">Intron 1</text>
<text x="445" y="152" text-anchor="middle" font-size="11" fill="#555555">Intron 2</text>
<text x="60" y="206" font-size="12" fill="#111111">Genomic DNA</text>
<line x1="125" y1="182" x2="235" y2="255" stroke="#888888" stroke-dasharray="4 3" />
<line x1="345" y1="182" x2="345" y2="255" stroke="#888888" stroke-dasharray="4 3" />
<line x1="580" y1="182" x2="470" y2="255" stroke="#888888" stroke-dasharray="4 3" />
<rect x="170" y="255" width="130" height="24" fill="#d9f2d0" stroke="#6aa857" />
<rect x="300" y="255" width="90" height="24" fill="#d9f2d0" stroke="#6aa857" />
<rect x="390" y="255" width="160" height="24" fill="#d9f2d0" stroke="#6aa857" />
<text x="235" y="272" text-anchor="middle" font-size="12" fill="#111111">Exon 1</text>
<text x="345" y="272" text-anchor="middle" font-size="12" fill="#111111">Exon 2</text>
<text x="470" y="272" text-anchor="middle" font-size="12" fill="#111111">Exon 3</text>
<text x="20" y="272" font-size="12" fill="#111111">Mature mRNA</text>
<text x="360" y="312" text-anchor="middle" font-size="12" fill="#555555">Split reads align contiguously on the transcript but with an intron-sized gap on the genome</text>
</svg>

### Experimental Design

Design decisions determine what can be concluded, and they cannot be repaired after sequencing.

#### Replication and Randomization

- **Biological replicates** are independent biological units (animals, donors, independent cultures). Technical replicates (the same library sequenced twice) do not capture biological variability. Three replicates per group is a commonly used minimum, and more are needed to detect small effects or when variability is high.
- **Randomization and blocking** should distribute conditions across extraction days, library-prep batches, and sequencing lanes. If every treated sample is processed in one batch and every control in another, treatment and batch are **confounded** and cannot be separated statistically.
- **Pooling** samples before sequencing to save cost loses the ability to estimate within-group variance.

#### Depth, Read Length, and Layout

| Goal | Typical considerations (guidelines vary by project and organism) |
| --- | --- |
| Differential gene expression, bulk, well-annotated genome | Moderate depth, often tens of millions of reads per sample, with replicates favored over extra depth |
| Detection of low-abundance transcripts, isoforms, and splicing | Higher depth, longer reads, paired-end layout |
| Novel transcript discovery and de novo assembly | Deep, paired-end, stranded libraries, long reads if feasible |
| Small RNA | Much shorter reads (about 50 nt), several million reads |
| Single-cell | Depth per cell is much lower (thousands to tens of thousands of reads), many cells |

**Paired-end** reads (both ends of a fragment) improve mapping across repeats and splice junctions and give fragment-size information. **Single-end** reads are cheaper and are often adequate for gene-level counting in well-annotated genomes.

Power depends on effect size, biological variance, depth, and the number of replicates. Beyond moderate depth, extra replicates generally improve power more than extra reads, with the trade-off depending on the assay and expression level. Tools such as `RNASeqPower`, `PROPER`, and `ssizeRNA` assist with planning.

#### Controls and Spike-Ins

- **ERCC spike-in mixes** (92 synthetic transcripts of known concentration) allow assessment of dynamic range, sensitivity, and technical bias, and can support absolute scaling. Spike-ins are added in proportion to cell number or RNA mass, and their interpretation depends on that ratio being accurate.
- **SIRVs** are spike-in isoform controls for benchmarking isoform detection and quantification.
- **UMIs** (unique molecular identifiers) are random barcodes added before amplification that let duplicates arising from PCR be collapsed to a single molecule.

### Library Preparation

#### RNA Extraction and Quality

RNA is degraded easily by ubiquitous RNases, so extraction uses RNase-free technique, rapid stabilization (flash-freezing or RNA preservatives), and DNase treatment to remove genomic DNA.

The **RNA Integrity Number (RIN)**, produced by capillary electrophoresis instruments, scores integrity from 1 (degraded) to 10 (intact) from the electropherogram trace, including the 18S and 28S rRNA peaks. A RIN of roughly 7 or higher is a common threshold for poly(A)-selected libraries, whereas lower-quality or FFPE material usually requires rRNA depletion or capture-based methods. The DV200 metric (fraction of fragments above 200 nt) is used for degraded samples. RIN is not meaningful for all organisms (for example, plants with chloroplast rRNA or some insects with 28S fragmentation).

#### Enrichment Strategy

| Strategy | Principle | Advantages | Limitations |
| --- | --- | --- | --- |
| Poly(A) selection | Oligo(dT) beads capture polyadenylated RNA | Enriches mRNA and polyadenylated lncRNA, higher fraction of exonic reads | Needs intact RNA (3′ bias with degradation), misses non-polyadenylated RNA such as histone mRNAs, many lncRNAs, circRNAs, and bacterial RNA |
| rRNA depletion | Probe hybridization with bead removal or RNase H digestion | Retains non-polyadenylated RNA, tolerates degradation, works for prokaryotes | More intronic reads, probe sets are species specific, incomplete depletion |
| Total RNA (no enrichment) | None | Unbiased | Most reads are rRNA, which is wasteful |
| Targeted capture (for example, exome capture of cDNA) | Probes enrich selected transcripts | Works for FFPE and low-quality samples | Probe design bias |
| 3′-end counting (for example, QuantSeq, 3′ single-cell) | Sequence only near the poly(A) tail | Cost effective, tolerates degradation | No isoform or splicing information, gene-level counting only |
| Small-RNA protocol | 3′ and 5′ adapter ligation, size selection | Captures miRNA and other small RNAs | Ligation bias |

#### Strand Specificity

Unstranded protocols lose information about which DNA strand was transcribed, which makes assigning reads in regions with overlapping genes on opposite strands ambiguous. **Stranded** protocols preserve it. The widely used dUTP second-strand method labels the second cDNA strand with dUTP, which is then degraded so that only the first strand is sequenced. In this scheme read 1 is typically antisense to the transcript ("reverse-stranded" or "fr-firststrand"), but vendor kits differ, so the orientation should be determined empirically from the data and not assumed.

#### Fragmentation, Amplification, and Biases

Standard Illumina library construction involves RNA or cDNA fragmentation, reverse transcription, second-strand synthesis, adapter ligation, and PCR amplification. Each step introduces biases:

- **Random hexamer priming bias** causes uneven coverage at read starts.
- **GC-content bias** affects PCR amplification and sequencing efficiency.
- **Positional (3′) bias** results from degradation or oligo(dT) priming.
- **PCR duplicates** inflate counts of highly amplified fragments, and UMIs address this for low-input data.
- **Ligation bias** in small-RNA libraries favors certain end sequences.

#### Low-Input and Full-Length Methods

Smart-seq2 and Smart-seq3 use template-switching reverse transcription to produce full-length cDNA from single cells or very low input in plate-based formats. Droplet methods (for example, 10x Genomics Chromium) and combinatorial indexing methods (for example, SPLiT-seq) process many thousands of cells but typically read only one end of the transcript.

### Sequencing Platforms

| Platform class | Read length | Strengths | Limitations |
| --- | --- | --- | --- |
| Illumina short-read | Typically 50–150 nt, paired-end | High accuracy, high throughput, low cost per read | Cannot directly read full-length isoforms, short-read assembly is ambiguous in repetitive or complex loci |
| PacBio (Iso-Seq, HiFi) | Full-length cDNA up to several kb | Accurate full-length isoforms | Lower throughput, higher cost per read |
| Oxford Nanopore cDNA | Full-length cDNA, long reads | Full-length isoforms, high throughput, portable | Higher per-read error, accuracy depends on chemistry and basecaller version |
| Oxford Nanopore direct RNA | Native RNA strands, no reverse transcription | Detects RNA modifications (for example, m6A) and poly(A) tail length, no RT or PCR bias | Higher input requirement, higher error rate, lower throughput |

### End-to-End Analysis Workflow

```mermaid
flowchart TD
    A["Experimental design: replicates, randomization, controls"] --> B["RNA extraction and QC (RIN, DV200)"]
    B --> C["Library prep: poly(A) selection or rRNA depletion, stranded, optional UMIs"]
    C --> D["Sequencing: FASTQ files"]
    D --> E["Read QC and trimming (FastQC, fastp, MultiQC)"]
    E --> F{"Quantification route"}
    F -->|Alignment-based| G["Splice-aware alignment (STAR, HISAT2) to genome"]
    F -->|Alignment-free| H["Pseudoalignment (Salmon, kallisto) to transcriptome"]
    G --> I["Alignment QC (RSeQC, Qualimap, Picard)"]
    G --> J["Gene counting (featureCounts, HTSeq, STAR GeneCounts)"]
    H --> K["Transcript abundance and import (tximport)"]
    J --> L["Count matrix"]
    K --> L
    L --> M["Filtering, normalization, exploratory analysis (PCA, clustering)"]
    M --> N["Differential expression (DESeq2, edgeR, limma-voom)"]
    M --> O["Splicing and isoform analysis (rMATS, DEXSeq, SUPPA2)"]
    N --> P["Functional interpretation: ORA, GSEA, networks"]
    O --> P
    P --> Q["Orthogonal validation (RT-qPCR, protein assays, perturbation)"]
    Q --> R["Reporting and data deposition (GEO, SRA)"]
```

### Raw Data and Quality Control

#### FASTQ Format and Phred Scores

Each read in a FASTQ file occupies four lines: an identifier, the sequence, a separator (`+`), and a per-base quality string. Quality is encoded as a **Phred score**:

$$Q=-10\log_{10}P_e$$

Here $P_e$ is the estimated probability that the base call is wrong. Modern Illumina files encode $Q$ as ASCII character code minus 33 (Phred+33).

| Phred score | Error probability | Base-call accuracy |
| --- | --- | --- |
| Q10 | 1 in 10 | 90% |
| Q20 | 1 in 100 | 99% |
| Q30 | 1 in 1,000 | 99.9% |
| Q40 | 1 in 10,000 | 99.99% |

**Example**

```python
qual = "IIIIHHGG#"
phred = [ord(c) - 33 for c in qual]
print(phred)
print(round(10 ** (-phred[-1] / 10), 3))
```

**Output**

```text
[40, 40, 40, 40, 39, 39, 38, 38, 2]
0.631
```

The final base has Q2, which corresponds to a roughly 63% chance of being wrong.

#### Pre-Alignment QC and Trimming

```bash
# Options may vary across tool versions; consult each tool's documentation.
fastqc sample_R1.fastq.gz sample_R2.fastq.gz -o qc/
fastp -i sample_R1.fastq.gz -I sample_R2.fastq.gz \
      -o clean_R1.fq.gz -O clean_R2.fq.gz \
      --detect_adapter_for_pe --html fastp.html
multiqc . -o multiqc_report
```

Common checks include per-base quality, adapter content, per-sequence GC distribution, overrepresented sequences (for example, rRNA or adapter dimers), duplication levels, and read-length distribution. High duplication in RNA-seq is expected for abundant genes and is not by itself a defect, so duplicates are normally not removed for bulk gene-level counting unless UMIs are available. Aggressive quality trimming is generally unnecessary for modern aligners that soft-clip low-quality ends, but adapter removal is useful when adapters are present.

#### Reference Genome and Annotation

Choose a reference genome assembly and a matching gene annotation (GENCODE, Ensembl, or RefSeq). Mismatched versions or chromosome-naming schemes (`chr1` versus `1`) cause silent failures. The annotation defines the feature set for counting, so annotation choice affects results. Alternate contigs and patches can cause multi-mapping problems if not handled, and decoy-aware transcriptome indices reduce spurious pseudoalignment to unannotated genomic regions.

### Alignment and Quantification

#### Splice-Aware Genome Alignment

Aligners such as **STAR** and **HISAT2** map reads to the genome and allow large gaps that correspond to introns. STAR can run in two-pass mode, where junctions discovered in a first pass are inserted into the index for a second pass, improving sensitivity for novel junctions.

```bash
# Index (sjdbOverhang is typically read length minus 1)
STAR --runMode genomeGenerate --genomeDir star_index \
     --genomeFastaFiles genome.fa --sjdbGTFfile genes.gtf \
     --sjdbOverhang 99 --runThreadN 8

# Align and count reads per gene
STAR --genomeDir star_index \
     --readFilesIn clean_R1.fq.gz clean_R2.fq.gz --readFilesCommand zcat \
     --outSAMtype BAM SortedByCoordinate --quantMode GeneCounts \
     --runThreadN 8 --outFileNamePrefix sample.
```

Alignment outputs include a BAM file (sorted, indexed with `samtools index`) and junction tables. Typical uniquely mapped fractions for good human libraries are high (commonly above roughly 70–90%), and low values suggest contamination, wrong reference, poor RNA quality, or adapter problems.

#### Post-Alignment QC

| Metric | Tool examples | What it reveals |
| --- | --- | --- |
| Read distribution (exon, intron, intergenic) | RSeQC `read_distribution.py`, Qualimap, Picard `CollectRnaSeqMetrics` | High intronic fraction suggests pre-mRNA or genomic DNA contamination, high intergenic suggests DNA contamination or incomplete annotation |
| Strandedness | RSeQC `infer_experiment.py` | Determines the correct strandedness setting for counting |
| Gene-body coverage and transcript integrity | RSeQC `geneBody_coverage.py`, TIN | 3′ bias indicates degradation or oligo(dT) priming |
| rRNA fraction | Alignment to rRNA sequences, Picard | Depletion efficiency |
| Duplication | dupRadar | Distinguishes expression-driven duplication from technical over-amplification |
| Junction saturation | RSeQC | Whether depth is sufficient to detect junctions |
| Sample identity | Sex-linked genes (for example, XIST), SNP fingerprinting | Detects sample swaps |

#### Counting Reads per Gene

**featureCounts** and **HTSeq-count** assign aligned fragments to annotated features. The strandedness option must match the library (for featureCounts, `-s 0` unstranded, `-s 1` forward-stranded, `-s 2` reverse-stranded). Multi-mapping reads and reads overlapping multiple genes are handled by configurable rules, and the default of discarding them can underestimate expression of paralogous gene families.

```bash
featureCounts -p --countReadPairs -s 2 -T 8 -a genes.gtf \
              -o counts.txt sample.Aligned.sortedByCoord.out.bam
```

#### Transcript-Level Quantification with Pseudoalignment

**Salmon** and **kallisto** determine which transcripts each read or fragment is compatible with, without producing base-level alignments. This is much faster than full alignment and estimates abundance at the transcript level. Salmon in selective-alignment mode, with a decoy-aware index, reduces false assignments.

```bash
# Build a decoy-aware index (genome sequences appended to the transcriptome)
salmon index -t gentrome.fa -d decoys.txt -i salmon_index -p 8

# Quantify (library type auto-detected)
salmon quant -i salmon_index -l A \
             -1 clean_R1.fq.gz -2 clean_R2.fq.gz \
             --validateMappings --gcBias --seqBias \
             -p 8 -o quant/sample
```

Isoform-level quantification is an ambiguity problem, because many reads are compatible with several overlapping isoforms. It is solved by an **expectation–maximization (EM)** algorithm. Let $\rho_t$ be the fraction of fragments originating from transcript $t$ and $P(f\mid t)$ the probability of generating fragment $f$ from $t$ (depending on fragment length, position, and optional bias models). The likelihood is:

$$L(\rho)=\prod_{f}\sum_{t}\rho_t\,P(f\mid t)$$

EM alternates between assigning fragments fractionally to transcripts and updating abundances:

$$\gamma_{ft}=\frac{\rho_t\,P(f\mid t)}{\sum_{t'}\rho_{t'}\,P(f\mid t')},\qquad \rho_t\leftarrow\frac{1}{F}\sum_{f}\gamma_{ft}$$

Here $F$ is the number of fragments. Because assignment is fractional, estimated counts are not necessarily integers, and abundance estimates carry uncertainty, which can be assessed through bootstrap or Gibbs resampling (for example, Salmon `--numBootstraps` or `--numGibbsSamples`).

**RSEM** is an alternative EM-based quantifier that works from alignments to a transcriptome.

#### Alignment-Based versus Alignment-Free

| Aspect | Genome alignment (STAR, HISAT2) | Pseudoalignment (Salmon, kallisto) |
| --- | --- | --- |
| Speed and memory | Slower, more memory | Much faster, lightweight |
| Output | BAM files for visualization, variant calling, novel junction discovery | Transcript abundance estimates |
| Novel transcripts | Can detect unannotated junctions and genes | Limited to the supplied transcriptome |
| QC | Rich alignment-based metrics | Fewer direct QC metrics (mapping rate, fragment length distribution) |
| Combination | Often used together in pipelines to get both QC and fast quantification |  |

#### Importing Transcript Estimates for Gene-Level Analysis

The `tximport` package summarizes transcript-level estimates to genes while correcting for changes in average transcript length across samples, which otherwise bias gene-level counts when isoform usage differs between conditions.

### Expression Units and Normalization

#### Why Raw Counts Are Not Directly Comparable

Raw counts depend on **sequencing depth** (total reads in the library), **gene or transcript length** (longer transcripts yield more fragments), and **library composition** (a few highly expressed genes can consume a large share of reads and distort the apparent expression of all others).

#### Common Units

$$\text{CPM}_i=\frac{c_i}{\sum_j c_j}\times 10^{6}$$



$$\text{FPKM}_i=\frac{c_i}{\left(\ell_i/10^{3}\right)\left(N/10^{6}\right)}$$



$$\text{TPM}_i=\frac{c_i/\tilde\ell_i}{\sum_j c_j/\tilde\ell_j}\times 10^{6}$$

Here $c_i$ is the count for gene $i$, $N$ is total mapped fragments, $\ell_i$ is feature length, and $\tilde\ell_i$ is the **effective length** (feature length minus mean fragment length plus one, so that only positions where a fragment could start are counted).

- **CPM** corrects for depth only and is suitable for comparing the same gene across samples when length does not change, or for filtering low-expressed genes.
- **RPKM/FPKM** correct for depth and length, but the sum across genes differs between samples, so values are not directly comparable across libraries.
- **TPM** always sums to one million within a sample, so it expresses the proportion of transcripts and is suitable for within-sample comparison and for visualization across samples with caution.

All of these are relative, compositional measures. For differential expression, count-based methods should use raw integer counts (or length-corrected counts from `tximport`) with internal normalization, and should not be given TPM or FPKM.

**Example**

Three genes with counts 500, 1500, and 1000, and lengths 1000, 3000, and 500 bp:

```python
counts = {"A": 500, "B": 1500, "C": 1000}
length_kb = {"A": 1.0, "B": 3.0, "C": 0.5}

N = sum(counts.values())
cpm = {g: counts[g] / N * 1e6 for g in counts}

rpk = {g: counts[g] / length_kb[g] for g in counts}
scale = sum(rpk.values())
tpm = {g: rpk[g] / scale * 1e6 for g in rpk}

for g in counts:
    print(g, round(cpm[g], 2), round(tpm[g], 2))
```

**Output**

```text
A 166666.67 166666.67
B 500000.0 166666.67
C 333333.33 666666.67
```

By CPM, gene B appears the most abundant because it is long and yields many fragments. After length correction, genes A and B have equal transcript abundance, and gene C, the shortest, is the most abundant.

#### Between-Sample Normalization

Methods used inside testing frameworks estimate a per-sample scaling factor that is robust to composition effects. They assume most genes are not differentially expressed.

**Median-of-ratios** (DESeq2) computes a size factor for sample $j$:

$$\hat{s}_j=\operatorname*{median}_{i}\ \frac{K_{ij}}{\left(\prod_{v=1}^{m}K_{iv}\right)^{1/m}}$$

Here $K_{ij}$ is the count of gene $i$ in sample $j$, $m$ is the number of samples, and the median is over genes with a nonzero geometric mean. **TMM** (trimmed mean of M-values, edgeR) trims extreme log-ratios and extreme abundances relative to a reference sample before computing a weighted mean, and yields normalization factors that adjust effective library size.

For visualization, clustering, and PCA, counts are transformed to stabilize variance with the **variance-stabilizing transformation (VST)** or **regularized log (rlog)** (DESeq2), or `log2(CPM + prior)` with `voom` or `cpm(log=TRUE)`. These transformed values are not used as input to count-based differential tests.

#### Filtering Lowly Expressed Genes

Genes with very few counts carry little information and increase the multiple-testing burden. A typical rule keeps genes with at least a minimum count (for example, 10) in at least as many samples as the smallest group. `edgeR::filterByExpr` formalizes this, and DESeq2 applies independent filtering on the mean of normalized counts when computing adjusted p-values.

### Exploratory Analysis

Before testing, examine the data globally.

- **PCA** on VST or log-CPM values shows whether the dominant variance corresponds to the biological contrast, to batch, or to outliers.
- **Sample-to-sample distance heatmaps and hierarchical clustering** assess replicate concordance.
- **Library size and detected-gene plots** reveal depth imbalances and failed libraries.
- **Mean–variance plots** check that the variance model fits.
- **Known marker genes** (for example, sex-specific or tissue-specific genes) verify sample identity and metadata.

**Batch effects** appear as clustering by processing date, lane, operator, or kit rather than by condition. When batch is balanced across conditions, include it as a covariate in the model (preferred over adjusting the data beforehand). When unknown sources of variation exist, surrogate variable analysis (`sva`) or `RUVSeq` estimate hidden factors, and `ComBat-seq` adjusts counts. If batch is perfectly confounded with condition, no method can separate them.

### Differential Expression Analysis

#### Statistical Model

RNA-seq counts for a gene in replicates vary more than Poisson sampling alone would predict, because of biological variability. The counts are modeled by a **negative binomial (NB) distribution**:

$$K_{ij}\sim\mathrm{NB}(\mu_{ij},\alpha_i),\qquad \mu_{ij}=s_j\,q_{ij},\qquad \log_2 q_{ij}=\sum_r x_{jr}\beta_{ir}$$



$$\mathrm{Var}(K_{ij})=\mu_{ij}+\alpha_i\,\mu_{ij}^{2}$$

Here $\alpha_i$ is the gene-specific **dispersion**, $s_j$ is the size factor, $x_{jr}$ is the design matrix, and $\beta_{ir}$ are the coefficients, among which is the log2 fold change of interest. With few replicates, per-gene dispersion estimates are unstable, so they are **shrunk toward a trend** fitted across genes by empirical Bayes methods, which gains power and stability.

| Tool | Model and test | Notes |
| --- | --- | --- |
| DESeq2 | NB GLM, shrunken dispersion, Wald test or likelihood ratio test (LRT) | Offers `lfcShrink` for effect-size shrinkage, Cook's distance outlier handling, independent filtering |
| edgeR | NB GLM, quasi-likelihood F-test (`glmQLFit`, `glmQLFTest`) or likelihood ratio test | Works well with small samples and complex designs |
| limma-voom | Log-CPM with precision weights from the mean–variance trend, linear model with moderated t-statistics | Fast, flexible for complex designs and larger cohorts |
| dream (variancePartition) | Linear mixed models with random effects | Repeated measures and correlated samples |
| Pseudobulk aggregation | Aggregate single-cell counts per sample and cell type, then apply bulk methods | Respects biological replicates in single-cell studies |

#### DESeq2 Workflow

**Example**

Function arguments may vary across package versions.

```r
library(tximport)
library(DESeq2)

samples <- read.csv("samples.csv")            # columns: sample, condition, batch
files <- file.path("quant", samples$sample, "quant.sf")
names(files) <- samples$sample

txi <- tximport(files, type = "salmon", tx2gene = tx2gene)
samples$condition <- factor(samples$condition, levels = c("ctrl", "treated"))

dds <- DESeqDataSetFromTximport(txi, colData = samples,
                                design = ~ batch + condition)
dds <- dds[rowSums(counts(dds) >= 10) >= 3, ]
dds <- DESeq(dds)

res <- results(dds, contrast = c("condition", "treated", "ctrl"), alpha = 0.05)
summary(res)

res_shrunk <- lfcShrink(dds, coef = "condition_treated_vs_ctrl", type = "apeglm")
vsd <- vst(dds, blind = FALSE)
plotPCA(vsd, intgroup = "condition")
```

The results table reports `baseMean`, `log2FoldChange`, its standard error, the test statistic, `pvalue`, and `padj` (Benjamini–Hochberg adjusted p-value). Shrunken log fold changes are suitable for ranking and visualization, while the unshrunk Wald statistic is used for testing.

#### edgeR Workflow

**Example**

```r
library(edgeR)

group <- factor(c("ctrl", "ctrl", "ctrl", "treated", "treated", "treated"))
design <- model.matrix(~ group)

y <- DGEList(counts = counts, group = group)
keep <- filterByExpr(y, design)
y <- y[keep, , keep.lib.sizes = FALSE]
y <- calcNormFactors(y)
y <- estimateDisp(y, design)

fit <- glmQLFit(y, design)
qlf <- glmQLFTest(fit, coef = 2)
topTags(qlf, n = 20)
```

#### Multiple-Testing Control

Testing about $10^4$ genes at $p<0.05$ would give hundreds of false positives. The **false discovery rate (FDR)** is the expected proportion of false discoveries among rejected hypotheses. The Benjamini–Hochberg adjusted p-value for the $i$-th smallest of $m$ p-values is:

$$p^{\text{adj}}_{(i)}=\min_{k\ge i}\ \min\!\left(1,\ \frac{m\,p_{(k)}}{k}\right)$$

Typical hit calling uses an adjusted p-value below 0.05 together with a minimum effect size threshold (for example, $|\log_2\text{FC}|>1$ if biologically justified), or tests against a nonzero threshold directly (`lfcThreshold` in DESeq2, `glmTreat` in edgeR).

#### Complex Designs

| Design | Approach |
| --- | --- |
| Multiple groups | Fit a model with a factor and extract contrasts, or use an omnibus LRT to test any difference |
| Interaction (for example, treatment × genotype) | Include an interaction term and test it, to find genes whose response differs between groups |
| Paired or repeated measures | Include subject as a blocking factor, or use mixed models |
| Time course | Include time as factor or spline, test with LRT, or use tools such as `maSigPro`, `ImpulseDE2` |
| Continuous covariate (for example, age, dose) | Include as numeric term and test the coefficient |
| Cell-type composition effects in bulk tissue | Include estimated proportions as covariates or use deconvolution methods (for example, CIBERSORTx, MuSiC) |

### Splicing, Isoforms, and Transcript Structure

#### Levels of Analysis

| Question | Approach | Example tools |
| --- | --- | --- |
| Does the gene change expression overall? | Differential gene expression | DESeq2, edgeR, limma-voom |
| Does a specific isoform change abundance? | Differential transcript expression | Salmon + tximport + DESeq2/edgeR, Swish (fishpond) |
| Does the proportion of isoforms within a gene change, regardless of total gene expression? | Differential transcript usage | DRIMSeq, DEXSeq, satuRn |
| Does a splicing event change inclusion? | Differential splicing of events (exon skipping, alternative 5′ or 3′ splice sites, mutually exclusive exons, intron retention) | rMATS, SUPPA2, MAJIQ, Whippet |
| Does intron usage change without annotated events? | Annotation-free intron clustering | LeafCutter |
| Does differential exon usage occur? | Exon-bin counting | DEXSeq |

#### Percent Spliced In (PSI)

For a cassette exon, the inclusion level compares reads supporting inclusion and skipping, normalized by the number of distinct junctions that can support each:

$$\Psi=\frac{I/\ell_I}{I/\ell_I+S/\ell_S}$$

Here $I$ and $S$ are the read counts supporting inclusion and skipping, and $\ell_I$ and $\ell_S$ are the number of unique junction positions (effective lengths) supporting each isoform.

**Example**

Suppose 60 reads support the two inclusion junctions (upstream and downstream, so $\ell_I=2$) and 10 reads support the single skipping junction ($\ell_S=1$):

```python
I, L_I = 60, 2
S, L_S = 10, 1
psi = (I / L_I) / (I / L_I + S / L_S)
print(round(psi, 3))
```

**Output**

```text
0.75
```

The exon is included in about 75% of transcripts. The change between conditions, $\Delta\Psi$, is the quantity tested, and replicate variability must be modeled for significance.

#### Transcript Assembly and Annotation

- **Reference-guided assembly** (StringTie2, Cufflinks as an older tool) reconstructs transcripts from alignments, optionally guided by annotation. Assembled models are merged across samples (for example, `stringtie --merge`) and compared with reference annotation (`gffcompare`) to classify novel isoforms and genes.
- **De novo assembly** (Trinity, rnaSPAdes) builds transcripts without a reference genome by assembling reads into contigs from de Bruijn graphs. It is used for non-model organisms and requires redundancy reduction (for example, clustering with CD-HIT or Corset), ORF prediction (TransDecoder), and quality evaluation (BUSCO completeness, read back-mapping rates, ExN50 statistics).
- **Long-read isoform analysis** (minimap2 with `-ax splice`, FLAIR, Bambu, IsoQuant, StringTie2 long-read mode, SQANTI3 for classification and QC) provides full-length transcript structures, with the main challenges being error correction, degraded or truncated molecules, and distinguishing true novel isoforms from artifacts.

### Beyond Standard Bulk Gene Expression

#### Single-Cell and Single-Nucleus RNA-seq

Single-cell RNA-seq (scRNA-seq) resolves cell types, states, and trajectories. Cells or nuclei are captured, barcoded, and sequenced, with UMIs to count molecules. Important analysis steps are:

1. Cell calling and QC (genes and UMIs per cell, mitochondrial fraction, doublets, ambient RNA).
2. Normalization and selection of highly variable genes.
3. Dimensionality reduction (PCA), graph-based clustering (Leiden), and embedding (UMAP, t-SNE).
4. Marker gene detection and cell type annotation.
5. Integration across batches or donors (Harmony, scVI, Seurat anchors).
6. Differential expression between conditions with **pseudobulk** aggregation, so that donors or samples, not cells, are the unit of replication.

Single-cell data are sparse, which results from both low capture efficiency and true absence of expression, and whether special zero-inflated models are required is debated [Inference]. Single-nucleus RNA-seq (snRNA-seq) is used for frozen or hard-to-dissociate tissues and yields many intronic reads.

#### Spatial Transcriptomics

Spatial methods retain tissue coordinates. Sequencing-based platforms (for example, Visium) capture RNA on spatially barcoded spots that may contain several cells. Imaging-based platforms (for example, MERFISH, seqFISH, Xenium) detect targeted gene panels at subcellular resolution. Analysis includes spatial clustering, identification of spatially variable genes, and deconvolution of mixed spots.

#### Translation and Ribosome Profiling

**Ribo-seq** sequences ribosome-protected fragments (about 28–30 nt in mammals), revealing which transcripts are translated, translation efficiency (ribosome footprint density relative to RNA abundance), and the positions of open reading frames, including upstream and small ORFs. The characteristic three-nucleotide periodicity of footprints within coding regions supports frame assignment.

#### Other Specialized Applications

| Application | Description |
| --- | --- |
| Small RNA-seq | miRNA, piRNA, and other small RNA profiling, with miRDeep2 or miRge for annotation and quantification |
| Fusion transcript detection | Chimeric or split reads identify gene fusions (for example, STAR-Fusion, Arriba) in cancer, requiring filtering of artifacts |
| Allele-specific expression | Counts at heterozygous SNPs measure imbalance between alleles, requiring correction of reference mapping bias (for example, WASP filtering) |
| Variant calling and RNA editing | Variants can be called from RNA-seq (for example, GATK best practices with split-read handling), and A-to-I editing sites appear as A-to-G mismatches |
| 3′-end and polyadenylation site profiling | Alternative polyadenylation analysis from 3′-end sequencing |
| TSS profiling (CAGE, 5′ RNA-seq) | Promoter usage and transcription start site mapping |
| Dual RNA-seq and metatranscriptomics | Simultaneous profiling of host and pathogen or community gene expression, which requires separating or jointly mapping to several references |
| Nascent RNA (PRO-seq, GRO-seq, TT-seq) | Active transcription and RNA synthesis and decay rates |
| Direct RNA modification detection | Nanopore signal analysis detects modifications such as m6A, with detection accuracy depending on the model and the training data [Inference] |

### Functional Interpretation

A list of differentially expressed genes is interpreted through annotation resources such as the Gene Ontology (a hierarchy of biological process, molecular function, and cellular component terms), pathway collections (Reactome, KEGG, WikiPathways), and curated signature collections (MSigDB Hallmark sets).

**Over-representation analysis (ORA)** tests whether a gene set of size $K$ overlaps a list of $n$ significant genes more than expected, from a universe of $N$ genes. The hypergeometric p-value for an overlap of at least $k$ is:

$$P(X\ge k)=\sum_{i=k}^{\min(n,K)}\frac{\binom{K}{i}\binom{N-K}{n-i}}{\binom{N}{n}}$$

The universe $N$ should contain only genes that could have been detected in the experiment.

**Gene set enrichment analysis (GSEA)** uses all genes ranked by a statistic (for example, the DESeq2 Wald statistic) and tests whether members of a gene set cluster at either end of the ranking using a running-sum enrichment score, with significance from permutation.

**Example**

```r
library(clusterProfiler)
library(org.Hs.eg.db)

# ORA with a defined background universe
ego <- enrichGO(gene = sig_entrez, universe = all_tested_entrez,
                OrgDb = org.Hs.eg.db, ont = "BP",
                pAdjustMethod = "BH", qvalueCutoff = 0.05)

# GSEA on a ranked statistic (named numeric vector, decreasing order)
gse <- gseGO(geneList = ranked_stats, OrgDb = org.Hs.eg.db,
             ont = "BP", pAdjustMethod = "BH")
```

Co-expression network methods such as **WGCNA** group genes into modules with correlated expression across samples and correlate module eigengenes with traits. Regulatory network inference methods (for example, SCENIC, GENIE3) combine expression with motif or accessibility data. Co-expression and enrichment results are associative and do not establish regulatory causality.

### Orthogonal Validation: RT-qPCR

Quantitative reverse-transcription PCR remains a common way to confirm RNA-seq findings. Relative expression is commonly computed by the **$2^{-\Delta\Delta C_t}$ method**, where $C_t$ is the cycle at which the fluorescence crosses a threshold:

$$\Delta C_t=C_t^{\text{target}}-C_t^{\text{reference}},\qquad \Delta\Delta C_t=\Delta C_t^{\text{treated}}-\Delta C_t^{\text{control}},\qquad \text{fold change}=2^{-\Delta\Delta C_t}$$

This assumes about 100% amplification efficiency for target and reference assays, and reference genes must be stable across conditions (ideally several validated reference genes).

**Example**

```python
ct_target_treated, ct_ref_treated = 24.0, 18.0
ct_target_control, ct_ref_control = 26.0, 18.0

d_ct_treated = ct_target_treated - ct_ref_treated   # 6.0
d_ct_control = ct_target_control - ct_ref_control   # 8.0
dd_ct = d_ct_treated - d_ct_control                 # -2.0
print(2 ** (-dd_ct))
```

**Output**

```text
4.0
```

The target is expressed four-fold higher in the treated condition. Validation should use independent biological samples whenever possible.

### Reproducible Pipelines and Standards

Community pipelines such as **nf-core/rnaseq** combine QC, alignment, quantification, and reporting in a containerized, versioned workflow.

```bash
# Options may vary by pipeline version
nextflow run nf-core/rnaseq \
    --input samplesheet.csv \
    --outdir results \
    --genome GRCh38 \
    -profile docker
```

The sample sheet typically has columns `sample`, `fastq_1`, `fastq_2`, and `strandedness` (`auto`, `forward`, `reverse`, or `unstranded`).

| File type | Content |
| --- | --- |
| FASTQ | Raw reads with qualities |
| BAM / CRAM | Aligned reads (CRAM is reference-compressed) |
| GTF / GFF3 | Gene annotation |
| `quant.sf` | Salmon transcript quantification (Name, Length, EffectiveLength, TPM, NumReads) |
| Count matrix (TSV/CSV) | Genes by samples integer counts |
| bigWig / bedGraph | Coverage tracks for browsers (IGV, UCSC) |
| h5ad, loom, Seurat object, MTX | Single-cell matrices |
| BED, BED12 | Intervals and gene models |

Reporting should follow community standards (MINSEQE) and data should be deposited in public repositories (NCBI GEO and SRA, ENA, ArrayExpress) along with metadata, software versions, reference versions, and parameters.

### Common Pitfalls

1. **Using the wrong strandedness setting.** A wrong setting during counting can discard most reads or assign them to the wrong gene, so infer it from the data.
2. **Feeding TPM, FPKM, or normalized values into count-based tests.** Use raw (or length-corrected) counts with the tool's own normalization.
3. **Confounding batch with condition.** Cannot be fixed by statistics, so randomize and balance in the design.
4. **Pseudoreplication.** Treating cells, technical replicates, or repeated measures as independent biological replicates inflates significance.
5. **Ignoring RNA quality differences.** Systematic RIN differences between groups produce 3′ bias artifacts that look like differential expression.
6. **Genomic DNA contamination and unprocessed pre-mRNA.** High intronic and intergenic fractions distort quantification.
7. **Annotation and reference mismatches.** Different genome and annotation versions or chromosome naming produce silent errors.
8. **Discarding multi-mapping reads without consideration.** Paralogous gene families and repeat-derived transcripts are under-counted.
9. **Overinterpreting small fold changes in low-count genes.** Use shrinkage, filtering, and effect-size thresholds.
10. **Wrong background in enrichment analysis.** Use the detected or testable genes as the universe.
11. **Removing duplicates indiscriminately.** In bulk RNA-seq without UMIs, duplicates of highly expressed genes are expected, and removal biases quantification.
12. **Assuming RNA level equals protein level or activity.** Translation, protein stability, and post-translational regulation decouple them.
13. **Composition effects.** When a few genes change massively (for example, a global transcriptional amplification), assumptions of most-genes-unchanged normalization fail, and spike-ins or other strategies may be needed.
14. **Misinterpreting bulk results from mixed tissues.** Differences may reflect changes in cell-type proportions rather than changes in per-cell expression.

### Best Practices

- Define the hypothesis, contrasts, and statistical plan before generating data.
- Use biological replication with balanced, randomized batches and include appropriate controls and spike-ins where needed.
- Choose the enrichment protocol (poly(A) or rRNA depletion) to match RNA quality, organism, and RNA classes of interest, and prefer stranded libraries.
- Apply QC at each stage (RNA integrity, read quality, mapping rate, strandedness, gene-body coverage, rRNA and intronic fractions, sample identity) and set pre-specified exclusion criteria.
- Use well-matched, versioned reference genomes and annotations, and record them.
- Use count-based models with shrinkage and FDR control, include known covariates in the design, and report effect sizes with uncertainty.
- Inspect PCA and clustering before and after modeling to detect outliers and batch effects.
- Interpret results through enrichment with a proper background and through network analysis, treating output as hypothesis generating.
- Validate key findings with independent methods and independent samples.
- Use containerized, workflow-managed pipelines and deposit data, metadata, and code in public repositories.

**Key Points**

- RNA-seq converts RNA to cDNA, sequences it, and quantifies relative abundance of genes, isoforms, splice junctions, and other transcript features.
- Library preparation choices (poly(A) selection, rRNA depletion, strandedness, UMIs, input amount) shape which RNAs are captured and which biases appear.
- Alignment-based and pseudoalignment-based quantification are complementary, and EM algorithms resolve multi-isoform read ambiguity.
- Normalization must correct for depth, length, and composition, and differential expression relies on negative binomial or precision-weighted linear models with FDR control.
- Splicing, isoform usage, transcript assembly, single-cell, spatial, long-read, and ribosome-profiling methods extend transcriptomics beyond gene-level counts.
- Rigorous design (replication, randomization, batch handling), assay-specific QC, and orthogonal validation determine the reliability of conclusions.

**Related Topics**

- Next-generation sequencing platforms and base calling
- Read alignment algorithms (Burrows–Wheeler transform, seed-and-extend) and splice-aware mapping
- Negative binomial regression, empirical Bayes shrinkage, and multiple-testing correction
- Single-cell RNA-seq analysis, trajectory inference, and RNA velocity
- Spatial transcriptomics and tissue deconvolution
- Alternative splicing regulation and splicing code
- Long-read transcriptomics and isoform discovery
- Ribosome profiling and translational control
- Small RNA biology and miRNA target prediction
- Gene Ontology, pathway enrichment, and GSEA
- Co-expression networks and gene regulatory network inference
- Expression quantitative trait loci and allele-specific expression
- RNA modifications (epitranscriptomics) and direct RNA sequencing
- Reproducible workflow systems (Nextflow, Snakemake) and data repositories
- Proteomics and multi-omics integration
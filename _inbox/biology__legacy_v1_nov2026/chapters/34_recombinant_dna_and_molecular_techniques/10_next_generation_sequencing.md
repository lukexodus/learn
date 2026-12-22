## Next Generation Sequencing


### Overview

**Next-generation sequencing (NGS)**, also called **massively parallel sequencing** or **high-throughput sequencing**, is a group of technologies that sequence millions to billions of DNA or RNA molecules simultaneously. Each molecule, or each clonal cluster derived from a single molecule, is read in its own spatially separated reaction. The result is vastly more data per run, at a far lower cost per base, than the capillary-based **Sanger sequencing** method (a chain-termination method that reads one fragment per capillary per reaction).

NGS converts a biological question into a counting problem. Sequence reads are generated, mapped or assembled, and counted to infer genome sequence, variants, gene expression, chromatin state, microbial composition, and many other properties.

**Key Points**

- NGS reads are produced in parallel from a **library**, a population of fragments carrying platform-specific **adapters** at both ends.
- **Short-read platforms** (for example, Illumina, MGI/DNBSEQ, Element, Ultima, Ion Torrent) produce reads of about 50–600 bases with high per-base accuracy. **Long-read platforms** (PacBio, Oxford Nanopore) produce reads of kilobases to megabases.
- Accuracy comes from **depth**: the same position is covered by many independent reads, and a consensus or statistical model separates true variants from errors.
- The workflow has four stages: sample and library preparation, sequencing, primary and secondary data analysis (QC, alignment or assembly, quantification, variant calling), and biological interpretation.
- Platform specifications (read length, output, accuracy, cost) change quickly and vary by instrument, kit, and chemistry version, so vendor documentation should be consulted for current values.

---

### Generations of Sequencing Technology

| Generation | Representative technologies | Defining features |
| --- | --- | --- |
| **First** | Sanger capillary sequencing | One read per reaction; about 500–1000 bases; very high accuracy; low throughput |
| **Second** | 454 pyrosequencing (retired), Illumina sequencing by synthesis, SOLiD ligation (retired), Ion Torrent, MGI DNBSEQ, Element AVITI, Ultima | Clonal amplification of templates, then parallel sequencing of millions of clusters; short reads |
| **Third** | PacBio single-molecule real-time (SMRT) sequencing, Oxford Nanopore sequencing | Single-molecule reads without clonal amplification; long reads; native detection of base modifications |

The labels "next-generation" and "second-generation" are often used interchangeably for short-read methods, while "third-generation" or "long-read" sequencing refers to single-molecule technologies. Many people today use "NGS" to cover all massively parallel methods.

---

### General Workflow

```mermaid
flowchart TD
    A["Define question: genome, exome, transcriptome, epigenome, metagenome"] --> B["Extract DNA or RNA and assess quality"]
    B --> C["Library preparation: fragment, adapters, indexes, enrichment"]
    C --> D["Library QC: size distribution, concentration, molarity"]
    D --> E["Pool indexed libraries and load instrument"]
    E --> F["Clonal amplification or single-molecule capture"]
    F --> G["Sequencing: cyclic chemistry, current, or polymerase kinetics"]
    G --> H["Base calling and demultiplexing"]
    H --> I["Read QC and trimming"]
    I --> J{"Reference available?"}
    J -->|Yes| K["Align reads to reference genome"]
    J -->|No| L["De novo assembly"]
    K --> M["Downstream analysis: variants, expression, peaks, abundance"]
    L --> M
    M --> N["Annotation, interpretation, and validation"]
```

---

### Library Preparation

A **sequencing library** is a set of DNA fragments (derived from DNA, or from RNA converted to complementary DNA by reverse transcription) with known adapter sequences ligated or tagmented onto both ends. The adapters contain sequences for surface binding or circularization, sequencing primer binding sites, and optional **index (barcode)** sequences.

#### Core steps

1. **Fragmentation** by acoustic shearing, enzymatic fragmentation, or transposase-based **tagmentation** (the Tn5 transposase cuts DNA and inserts adapters in one step).
2. **End repair and A-tailing** to create blunt, 5′-phosphorylated ends with a single 3′ adenine.
3. **Adapter ligation** to the A-tailed fragments using adapters with a 3′ thymine overhang.
4. **Size selection** with magnetic beads (solid-phase reversible immobilization, SPRI) or gel purification.
5. **Amplification** with a limited number of PCR cycles (or PCR-free workflows for even coverage).
6. **Quality control** of fragment size (microfluidic or capillary electrophoresis), concentration (fluorometry), and molar concentration (quantitative PCR with adapter primers).

#### Indexing and multiplexing

**Multiplexing** pools many libraries into one sequencing run. Each library carries a unique index, and software **demultiplexes** reads by index after sequencing.

| Strategy | Description | Notes |
| --- | --- | --- |
| **Single index** | One index read per cluster | Simple; more vulnerable to index misassignment |
| **Dual index (combinatorial)** | Two indexes (i7 and i5) | Reduces cross-sample misassignment |
| **Unique dual index (UDI)** | Every library has a unique i7 and i5 pair | Recommended for patterned flow cells, where index hopping is more frequent, and for sensitive applications |
| **Unique molecular identifiers (UMIs)** | Random short sequences tag each original molecule | Allow collapse of PCR duplicates and error suppression |

#### Enrichment strategies

| Method | Principle | Use |
| --- | --- | --- |
| **Hybrid capture** | Biotinylated probes hybridize to target regions in the library, which are pulled down with streptavidin beads | Exomes, large panels |
| **Amplicon sequencing** | PCR primers amplify specific targets with adapter tails | Small panels, 16S rRNA gene profiling |
| **Poly(A) selection** | Oligo(dT) captures polyadenylated RNA | Messenger RNA sequencing |
| **rRNA depletion** | Probes remove ribosomal RNA | Total RNA, bacterial RNA, degraded samples |
| **Immunoprecipitation** | Antibody enriches protein-bound DNA | ChIP-seq, CUT&RUN |

---

### Short-Read Sequencing Platforms

#### Illumina sequencing by synthesis

**Sequencing by synthesis (SBS)** with **reversible terminator** chemistry is the most widely used short-read method.

**Clonal amplification on a flow cell**

1. Library fragments hybridize to oligonucleotides covalently attached to a glass **flow cell** surface.
2. Each fragment is amplified in place by **bridge amplification** (on random or older flow cells) or by **exclusion amplification (ExAmp)** (on **patterned flow cells**, where nanowells at fixed positions each seed a single cluster).
3. The result is a **cluster** of about 1000 identical copies of one original fragment. The reverse strands are cleaved and washed away, leaving single-stranded forward templates.

**Cycle chemistry**

1. A primer anneals to the adapter sequence.
2. A polymerase adds a single **fluorescently labeled, 3′-blocked nucleotide** to every cluster. The 3′ block prevents addition of a second base.
3. Unincorporated nucleotides are washed away, and the flow cell is imaged. The color (or color combination) identifies the added base.
4. The fluorophore and the 3′ block are chemically removed, and the next cycle begins.

The number of cycles sets the read length. Reads from both ends of a fragment (**paired-end sequencing**) are obtained by regenerating the reverse strand and repeating the process.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 800 400" width="100%" role="img" aria-label="Sequencing by synthesis cycle with reversible terminators">
<title>Sequencing by Synthesis Cycle (svg_diagram)</title>
<rect x="0" y="0" width="800" height="400" fill="#ffffff" />
<text x="400" y="28" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#111111">Sequencing by Synthesis Cycle (svg_diagram)</text>
<rect x="30" y="60" width="160" height="150" rx="10" fill="#eef4ff" stroke="#2b6cb0" stroke-width="2" />
<text x="110" y="85" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">1. Incorporate</text>
<text x="110" y="110" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Polymerase adds one</text>
<text x="110" y="126" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">labeled, 3'-blocked</text>
<text x="110" y="142" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">nucleotide per cluster</text>
<text x="110" y="180" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#333333">Only one base added</text>
<rect x="220" y="60" width="160" height="150" rx="10" fill="#fdf3e1" stroke="#c07a00" stroke-width="2" />
<text x="300" y="85" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">2. Wash and image</text>
<text x="300" y="110" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Remove free nucleotides;</text>
<text x="300" y="126" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">excite dyes and record</text>
<text x="300" y="142" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">fluorescence of each cluster</text>
<text x="300" y="180" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#333333">Color identifies the base</text>
<rect x="410" y="60" width="160" height="150" rx="10" fill="#e9f7ec" stroke="#2f855a" stroke-width="2" />
<text x="490" y="85" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">3. Cleave</text>
<text x="490" y="110" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Chemically remove the dye</text>
<text x="490" y="126" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">and the 3' blocking group,</text>
<text x="490" y="142" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">regenerating a free 3'-OH</text>
<text x="490" y="180" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#333333">Ready for next cycle</text>
<rect x="600" y="60" width="170" height="150" rx="10" fill="#f6eefb" stroke="#6b46c1" stroke-width="2" />
<text x="685" y="85" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">4. Repeat</text>
<text x="685" y="110" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">N cycles give reads</text>
<text x="685" y="126" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">of length N bases</text>
<text x="685" y="142" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">for millions of clusters</text>
<text x="685" y="180" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#333333">in parallel</text>
<line x1="190" y1="135" x2="218" y2="135" stroke="#111111" stroke-width="2" />
<polygon points="218,130 228,135 218,140" fill="#111111" />
<line x1="380" y1="135" x2="408" y2="135" stroke="#111111" stroke-width="2" />
<polygon points="408,130 418,135 408,140" fill="#111111" />
<line x1="570" y1="135" x2="598" y2="135" stroke="#111111" stroke-width="2" />
<polygon points="598,130 608,135 598,140" fill="#111111" />

<text x="400" y="260" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="`#111111`">Flow cell: each cluster is a clonal population of one library fragment</text>

<text x="400" y="285" text-anchor="middle" font-family="Courier New, monospace" font-size="12" fill="`#111111`">Cluster 1: A C G T T A ... Cluster 2: G G A C T C ... Cluster 3: T A C C G A ...</text>

<text x="400" y="330" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="`#333333`">Two-channel chemistries encode bases with two dyes; a base with no signal is called G</text>

<text x="400" y="350" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="`#333333`">(schematic; actual chemistry varies by instrument and kit)</text>

</svg>

**Illumina-specific considerations**

- **Phasing and prephasing:** In a cluster, a small fraction of molecules fall behind (missed incorporation) or run ahead (incomplete blocking removal) each cycle, so the signal becomes less pure as cycles accumulate. This is a main reason base quality declines toward the read end.
- **Two-channel chemistry:** Some instruments use two dyes instead of four, calling a base as G when no signal is seen. Loss of signal at the end of a fragment, or on adapter-only molecules, can therefore produce artifactual **poly-G** tails that are trimmed during QC.
- **Index hopping:** On patterned flow cells, free index-containing adapters or primers can be incorporated into the wrong library during ExAmp, assigning a few reads to the wrong sample. Unique dual indexes let software discard these reads.
- **PhiX control:** A small percentage of PhiX phage DNA is spiked into runs to supply sequence diversity and a calibration control for low-diversity libraries (for example, amplicons).

#### Ion Torrent semiconductor sequencing

DNA templates are clonally amplified on beads by emulsion PCR, and the beads are loaded into wells over an ion-sensitive field-effect transistor. Nucleotides are flowed sequentially (one type at a time). Incorporation of a nucleotide releases a hydrogen ion, causing a pH change that is detected electrically. No optics or labeled nucleotides are used.

- Strengths: fast runs, relatively low instrument complexity.
- Limitation: **homopolymer errors**, because the signal for a run of identical bases is proportional to run length and becomes harder to resolve for long runs, leading to insertion and deletion errors.

#### MGI DNBSEQ

Library fragments are circularized and amplified by **rolling circle amplification** into **DNA nanoballs (DNBs)**, which are loaded onto a patterned array. Sequencing uses **combinatorial probe-anchor synthesis (cPAS)** or related chemistries with fluorescent probes. Because DNBs are amplified linearly from circular templates, the amplification path differs from PCR-based cluster formation, and the platform is reported to have a low duplicate rate and low index-hopping rate. [Inference] Comparative performance depends on kit versions and library types.

#### Newer short-read approaches

| Platform | Distinguishing chemistry (summary) |
| --- | --- |
| **Element AVITI** | Avidity-based sequencing with multivalent fluorescent nucleotide polymer substrates (avidites), designed to improve signal and accuracy |
| **Ultima Genomics** | High-throughput sequencing on open silicon wafers with flow-based chemistry, designed for low-cost whole-genome and single-cell applications |
| **Roche SBX and other emerging systems** | New sequencing-by-expansion and related chemistries announced or under development [Unverified: specifications and availability should be checked with the vendor] |

#### Legacy methods

**454 pyrosequencing** (detection of pyrophosphate release by luciferase-generated light) and **SOLiD** (sequencing by ligation with two-base encoding) were important early NGS platforms but are no longer supported commercially. Their data remain in public archives.

---

### Long-Read Sequencing Platforms

#### PacBio single-molecule real-time (SMRT) sequencing

A single DNA polymerase is immobilized at the bottom of a nanoscale well called a **zero-mode waveguide (ZMW)**, whose small volume lets the instrument detect only fluorescently labeled nucleotides held in the polymerase active site. Each nucleotide incorporation produces a fluorescence pulse that is recorded in real time.

- Templates are **SMRTbell** molecules: double-stranded DNA with hairpin adapters on both ends, forming a topologically circular template.
- The polymerase reads around the circle repeatedly, producing multiple passes of the same insert. **Circular consensus sequencing (CCS)** combines the passes into a **HiFi read** (about 10–25 kb long with accuracy typically above 99.9%).
- Kinetic information (pulse width and interpulse duration) allows direct detection of some base modifications, such as 5-methylcytosine in CpG context and 6-methyladenine.

#### Oxford Nanopore sequencing

Single DNA or RNA molecules pass through protein **nanopores** embedded in an electrically resistant membrane. A motor protein (helicase) controls translocation speed. As bases pass through the pore constriction, they disturb the ionic current in a sequence-dependent way. A neural network **basecaller** converts the raw current signal into bases.

| Feature | Description |
| --- | --- |
| Read length | Limited mainly by the length of the input DNA; reads of hundreds of kilobases and, in specialized protocols, over one megabase are reported |
| **Direct RNA sequencing** | RNA is sequenced without conversion to cDNA, preserving RNA modifications and full-length isoforms |
| **Native modification detection** | 5mC, 5hmC, and 6mA can be inferred from signal differences without bisulfite treatment |
| **Duplex reads** | Both strands of a molecule are read, and the two reads are combined to raise accuracy |
| Real-time analysis | Data are available while the run proceeds; **adaptive sampling** can enrich or deplete targets during the run |
| Device range | From portable single-flow-cell devices to high-throughput benchtop instruments |

Raw accuracy and consensus accuracy have improved with newer pore designs, chemistries, and basecalling models. [Inference] Reported accuracy depends on kit version, basecalling model, and sample type, so recent vendor benchmarks should be consulted.

#### Comparison of short-read and long-read sequencing

| Feature | Short-read (for example, Illumina-type) | Long-read (PacBio HiFi, Nanopore) |
| --- | --- | --- |
| Typical read length | About 50–300 bases per read (paired-end gives two reads per fragment) | About 1 kb to over 100 kb |
| Per-base accuracy | Very high (commonly above 99.9% in good reads) | HiFi above 99.9% after consensus; Nanopore improving, with duplex approaching HiFi-level accuracy for some chemistries |
| Throughput per run | Very high, up to many terabases on the largest instruments | Lower to moderate, increasing |
| Cost per base | Lowest | Higher, decreasing |
| Resolving repeats and structural variants | Limited | Strong |
| Phasing of variants (haplotypes) | Limited, needs statistical or linked-read methods | Direct, across single reads |
| Full-length transcript isoforms | Inferred from short fragments | Sequenced directly |
| Base modification detection | Requires chemical conversion (bisulfite, enzymatic) | Native detection possible |
| DNA input and integrity | Tolerates fragmented DNA | Benefits from high-molecular-weight DNA |
| Typical use | Variant calling, expression profiling, large cohorts | Genome assembly, structural variants, isoforms, epigenetics |

---

### Sequencing Strategies

| Strategy | Description | Typical applications |
| --- | --- | --- |
| **Single-end sequencing** | One read per fragment from one end | RNA-seq counting, ChIP-seq, small RNA |
| **Paired-end sequencing** | Reads from both ends of each fragment; insert size known approximately | Variant calling, structural variant detection, splice junction detection, de novo assembly |
| **Mate-pair sequencing** | Long fragments are circularized to bring distant ends together before sequencing | Scaffolding, structural variants (largely replaced by long reads) |
| **Whole-genome sequencing (WGS)** | Entire genome | Variant discovery, genome assembly |
| **Whole-exome sequencing (WES)** | Exons captured by hybridization (about 1–2% of the human genome) | Mendelian disease, cohort studies |
| **Targeted panel sequencing** | Selected genes or hotspots by capture or amplicons | Clinical genetic testing, oncology, high-depth variant detection |
| **Metagenomic shotgun sequencing** | Total DNA from a community | Taxonomic and functional profiling |
| **Amplicon sequencing** | Marker genes (for example, 16S rRNA, ITS, COI) | Microbial community profiling, barcoding |

---

### Quantitative Planning and Metrics

#### Coverage and depth

**Coverage (depth)** is the average number of reads covering each base of the target:

$$c = \frac{N \times L}{G}$$

where $N$ is the number of reads, $L$ is the read length, and $G$ is the size of the target (genome or captured region).

Under the **Lander-Waterman** model (random, independent read placement), the number of reads covering a position follows a Poisson distribution with mean $c$. The fraction of the target covered by at least one read is approximately:

$$f = 1 - e^{-c}$$

**Example**

How many reads are needed for 30× coverage of a 3.1 Gb human genome using 150-base reads?

$$N = \frac{c \times G}{L} = \frac{30 \times 3.1 \times 10^{9}}{150} = 6.2 \times 10^{8}$$

**Output**

About 620 million reads, or 310 million read pairs with paired-end sequencing. At $c = 5$, the expected fraction of positions with zero coverage under the Poisson model is $e^{-5} \approx 0.0067$ (about 0.7%). At 30×, the Poisson expectation for zero coverage is $e^{-30} \approx 9 \times 10^{-14}$. In practice, coverage is **not** uniform, because GC content, mappability, and capture efficiency create dropouts, so real coverage distributions are broader than Poisson.

#### Depth and heterozygous variant detection

At a heterozygous site in a diploid sample, each read comes from either allele with probability about 0.5. The probability that all $d$ reads come from one allele (so the variant is missed) is:

$$P_{miss} = 2 \times (0.5)^{d}$$

**Example**

For $d = 10$: $P_{miss} = 2 \times 0.5^{10} \approx 0.002$. For $d = 30$: $P_{miss} = 2 \times 0.5^{30} \approx 1.9 \times 10^{-9}$.

**Output**

Increasing depth from 10× to 30× reduces the chance of missing a heterozygous variant by random sampling alone from about 0.2% to a negligible value. Calling is also limited by mapping ambiguity and base errors, so practical thresholds are higher than this simple model suggests.

#### Depth guidance by application (approximate and study-dependent)

| Application | Typical target depth |
| --- | --- |
| Germline whole genome | About 30× |
| Germline exome | About 80–150× on target |
| Somatic tumor sequencing | About 60–100× (genome) to several hundred× (exome or panels) |
| Low-frequency variant detection (liquid biopsy) | Often 1000× to over 10,000×, usually with UMIs |
| Bulk RNA-seq (gene-level differential expression) | About 10–30 million reads per sample |
| Single-cell RNA-seq | About 20,000–100,000 reads per cell |
| ChIP-seq (transcription factors) | About 20–40 million reads |
| Metagenomics | Depends on complexity and goals |

[Inference] These values are common community guidance. Required depth depends on the biological question, effect size, and experimental design.

#### Library molarity and pooling

**Example**

A library has a concentration of 2 ng/µL and a mean fragment length of 450 bp. The molar concentration is:

$$C\ (\text{nM}) = \frac{C_{mass}\ (\text{ng/µL}) \times 10^{6}}{660\ \text{g/mol} \times L\ (\text{bp})}$$



$$C = \frac{2 \times 10^{6}}{660 \times 450} = \frac{2 \times 10^{6}}{297{,}000} \approx 6.7\ \text{nM}$$

**Output**

The library is about 6.7 nM. To pool libraries equimolarly, each is diluted to a common molarity before mixing. To dilute to a loading concentration of 2 nM in 100 µL, use $C_1V_1 = C_2V_2$: $V_1 = \frac{2 \times 100}{6.7} \approx 30\ \mu L$ of library plus 70 µL of diluent.

**Example: multiplexing capacity**

A run produces about 400 million reads passing filter. If each RNA-seq sample requires 25 million reads, the number of samples that can be pooled is:

$$\frac{400}{25} = 16\ \text{samples}$$

In practice, pools include a safety margin for imbalances in library representation and for lower-than-expected output.

#### Base quality and error

Base-calling software assigns each base a **Phred quality score** $Q$, which relates to the estimated error probability $P_{err}$:

$$Q = -10 \log_{10}(P_{err})$$

| Q score | Error probability | Accuracy |
| --- | --- | --- |
| 20 | 1 in 100 | 99% |
| 30 | 1 in 1,000 | 99.9% |
| 40 | 1 in 10,000 | 99.99% |

**Q30** is a common benchmark: vendors typically report the percentage of bases at or above Q30, with values above about 85–90% considered healthy for many short-read runs.

#### Common quality metrics

| Metric | Meaning |
| --- | --- |
| **Cluster density / loading** | Number of clusters per area; too low wastes capacity, too high causes overlapping clusters and quality loss |
| **Percent passing filter (PF)** | Fraction of clusters with sufficiently pure signal |
| **Percent ≥ Q30** | Fraction of bases with estimated error ≤ 0.1% |
| **Percent aligned** | Fraction of reads mapping to the reference |
| **Duplicate rate** | Fraction of reads that are copies of the same original molecule |
| **Insert size distribution** | Fragment length distribution, from paired alignments |
| **GC bias** | Dependence of coverage on local GC content |
| **Mean and uniformity of coverage** | Average depth and fraction of target above a threshold (for example, 20×) |
| **On-target rate** | Fraction of reads falling in the capture region |
| **Mapped reads in cells (single-cell)** | Fraction of reads assigned to valid cell barcodes |

---

### File Formats

| Format | Content | Notes |
| --- | --- | --- |
| **BCL / base call files** | Raw per-cycle intensity or base calls from the instrument | Converted to FASTQ by vendor software |
| **FASTQ** | Read sequence plus per-base quality (Phred, ASCII-encoded) | Four lines per read; the standard raw-read format |
| **SAM / BAM / CRAM** | Alignments of reads to a reference | BAM is compressed binary SAM; CRAM compresses further by referencing the genome |
| **FASTA** | Sequences without qualities | Reference genomes, assembled contigs |
| **VCF / gVCF / BCF** | Variant calls (and reference blocks in gVCF) | Standard variant exchange format |
| **BED / GFF / GTF** | Genomic intervals and annotations | Targets, peaks, gene models |
| **BigWig / bedGraph** | Coverage tracks | Genome browser visualization |
| **Count matrices (for example, MTX, H5AD, loom)** | Gene by sample or gene by cell counts | Expression analysis, single-cell workflows |

---

### Data Analysis Pipeline

#### Primary analysis

Instrument software converts raw signals to base calls, assigns quality scores, **demultiplexes** reads by index, and outputs FASTQ files. For long-read platforms, basecalling often runs on GPUs and may be repeated with improved models.

#### Quality control and preprocessing

- Assess per-base quality, adapter content, GC content, duplication, and overrepresented sequences (tools such as FastQC and MultiQC summarize these).
- **Trim** adapters, low-quality tails, and poly-G artifacts; filter very short reads (for example, with fastp, Cutadapt, or Trimmomatic).
- For UMI-based libraries, group reads by UMI and mapping position to build consensus reads.

#### Alignment and assembly

| Task | Common tools | Notes |
| --- | --- | --- |
| Short-read DNA alignment | BWA-MEM, Bowtie2, DRAGEN | Seed-and-extend or FM-index methods map reads to a reference |
| Long-read alignment | minimap2, pbmm2 | Handle long reads with higher error rates |
| Spliced RNA alignment | STAR, HISAT2 | Split reads across introns |
| Pseudoalignment and quantification | Salmon, kallisto | Fast transcript quantification without full alignment |
| De novo assembly (short reads) | SPAdes, MEGAHIT, ABySS | De Bruijn graph approaches |
| De novo assembly (long reads) | hifiasm, Flye, Canu, Shasta | Overlap-layout-consensus or string graph approaches; HiFi plus ultra-long reads enable near-complete assemblies |
| Scaffolding | Hi-C, optical maps | Order and orient contigs to chromosome scale |

A key alignment metric is **mapping quality (MAPQ)**, a Phred-scaled estimate of the probability that the read is mapped to the wrong location. Reads in repetitive regions often have low MAPQ.

#### Post-alignment processing and variant calling

1. Sort and index the alignment file.
2. **Mark duplicates** to avoid counting PCR or optical duplicates as independent evidence (with UMIs, collapse instead).
3. Optionally recalibrate base quality scores and realign around indels (older GATK best practices; many modern callers do local reassembly internally).
4. **Call variants.**

| Variant type | Typical approach and tools |
| --- | --- |
| Germline SNVs and small indels | Local reassembly and genotype likelihood models (GATK HaplotypeCaller, FreeBayes, DeepVariant, DRAGEN) |
| Somatic SNVs and indels | Models for tumor-normal pairs and low allele fractions (Mutect2, Strelka2) |
| Structural variants | Read pair, split read, depth, and assembly signals (Manta, DELLY, LUMPY, Sniffles, pbsv, cuteSV) |
| Copy number variants | Read depth and B-allele frequency (CNVkit, GATK gCNV, ASCAT) |
| Tandem repeats and complex loci | Specialized tools, often requiring long reads |

5. **Filter** variants using quality metrics (for example, depth, allele balance, strand bias, mapping quality), machine-learning recalibration, or population frequency.
6. **Annotate** variants for gene effect and population frequency (for example, with VEP, ANNOVAR, SnpEff) and interpret using standardized guidelines in clinical settings.

#### RNA-seq analysis

1. Align reads or pseudoalign, and quantify reads per gene or transcript.
2. Normalize for sequencing depth and gene length (see below).
3. Test for differential expression using count-based statistical models (DESeq2, edgeR, limma-voom).
4. Interpret with pathway and gene set enrichment analysis.

**Transcripts per million (TPM)** normalizes first for gene length and then for depth:

$$TPM_i = \frac{r_i / l_i}{\sum_j (r_j / l_j)} \times 10^{6}$$

where $r_i$ is the number of reads assigned to transcript $i$ and $l_i$ is its effective length.

**Example**

A sample has two transcripts. Transcript A has 1000 reads and effective length 2 kb. Transcript B has 1000 reads and effective length 0.5 kb.

$$\frac{r_A}{l_A} = 500, \qquad \frac{r_B}{l_B} = 2000, \qquad \text{sum} = 2500$$



$$TPM_A = \frac{500}{2500} \times 10^{6} = 200{,}000 \qquad TPM_B = \frac{2000}{2500} \times 10^{6} = 800{,}000$$

**Output**

Although both transcripts received equal read counts, B has four times the TPM because it is four times shorter, meaning a higher molecular abundance. Raw counts (not TPM) are used as input for differential expression statistics.

---

### Applications

| Area | Examples |
| --- | --- |
| **Genomics** | Whole-genome and exome sequencing, de novo genome assembly, population genomics, pangenomes |
| **Clinical genetics** | Diagnosis of rare disease, carrier screening, pharmacogenomics, newborn screening, rapid diagnostic sequencing |
| **Oncology** | Tumor profiling, minimal residual disease monitoring, circulating tumor DNA (liquid biopsy), fusion detection |
| **Prenatal screening** | Noninvasive prenatal testing from cell-free DNA in maternal plasma |
| **Transcriptomics** | Bulk RNA-seq, single-cell and spatial RNA-seq, long-read isoform sequencing, small RNA-seq |
| **Epigenomics** | ChIP-seq, CUT&RUN, CUT&Tag, ATAC-seq, bisulfite or enzymatic methylation sequencing, Hi-C chromatin conformation |
| **Microbiology and infectious disease** | Outbreak tracing, antimicrobial resistance profiling, viral genomic surveillance, clinical metagenomics |
| **Microbiome and environmental biology** | 16S/ITS amplicon profiling, shotgun metagenomics, metatranscriptomics, environmental DNA |
| **Immunology** | T-cell and B-cell receptor repertoire sequencing, antibody discovery |
| **Functional genomics** | CRISPR screen readout, massively parallel reporter assays, deep mutational scanning, barcoded lineage tracing |
| **Agriculture and conservation** | Crop and livestock genomics, genotyping by sequencing, ancient DNA |
| **Forensics and identity** | Massively parallel STR and SNP typing |

---

### Troubleshooting

| Symptom | Likely causes | Remedies |
| --- | --- | --- |
| Low cluster density or low output | Library under-quantified; inaccurate molarity; inhibitors; degraded adapters | Re-quantify by qPCR; verify fragment size; re-purify library |
| Overclustering, low percent passing filter | Library over-loaded | Reduce loading concentration |
| Low-diversity library failure (amplicons) | Identical sequences at the same cycle cause poor cluster identification and calibration | Add PhiX (typically 10–20% or more), use staggered primers, or use diversity-adding designs |
| Adapter dimer peak (about 120–170 bp) | Excess adapters relative to insert; inefficient cleanup | Titrate adapters; repeat bead cleanup; gel-purify |
| High duplicate rate | Low input; excessive PCR cycles; low library complexity; overclustering (optical duplicates) | Increase input; reduce PCR cycles; use UMIs; reduce loading |
| Strong GC bias | Fragmentation or PCR bias | Use PCR-free or lower-bias polymerases; adjust fragmentation; correct computationally |
| Quality drops sharply late in read 2 | Phasing and reagent aging; instrument fluidics issue | Check reagent lots and run metrics; trim reads; re-run if severe |
| Poly-G tails | Loss of signal on two-color chemistry (short inserts reading into empty cycles) | Trim poly-G; avoid very short inserts |
| Index hopping or sample cross-talk | Free adapters on patterned flow cells; poor bead cleanup | Use unique dual indexes; remove free adapters before pooling |
| Low mapping rate | Contamination; wrong reference; adapters not trimmed; degraded sample | Check species with k-mer tools; trim; verify reference build |
| Unexpected coverage dropouts | GC-rich regions; low-mappability repeats; capture probe gaps | Use long reads or alternative capture; interpret with mappability tracks |
| Elevated false-positive variants | Oxidation artifacts, FFPE damage, mapping errors in repeats | Use damage-aware filters; deeper coverage; orthogonal validation |
| Reference bias | Reads with alternative alleles map poorly | Use graph or pangenome references, or alternate-aware aligners |
| Long-read yields low or reads short | Fragmented input DNA; pore blockage; contaminants | Use high-molecular-weight DNA and gentle handling; clean up inhibitors |
| Batch effects between runs | Different lots, dates, or operators | Randomize samples across batches; include controls; correct statistically |

---

### Limitations and Pitfalls

- **Errors are platform-specific.** Substitution errors, homopolymer indels, and context-dependent errors differ across technologies. Calling variants with data from more than one chemistry, or confirming critical findings by an orthogonal method, reduces platform artifacts.
- **Reference genomes are imperfect.** Gaps, collapsed repeats, and population-specific variation affect alignment and variant calling. Telomere-to-telomere and pangenome references improve resolution in difficult regions.
- **Short reads struggle with repeats.** Segmental duplications, tandem repeats, and highly polymorphic loci (for example, HLA) are difficult to map and phase.
- **Low-frequency variants are limited by error rate.** Distinguishing a variant at about 0.1% frequency from sequencing error generally requires duplex or UMI-based error correction.
- **Bias at every step.** Fragmentation, adapter ligation, PCR, capture, and sequencing each introduce bias that affects representation, so comparisons should be made between samples processed identically.
- **Detection of presence is not function.** A sequence or variant observed in reads does not by itself establish expression, pathogenicity, or viability of an organism.
- **Data volume and compute needs are substantial.** A 30× human genome produces on the order of 100 GB or more of raw data, requiring planning for storage, backup, and processing.
- **Contamination and sample swaps** can arise anywhere from collection to sequencing, so sample identity checks (for example, genotype concordance, sex check, relatedness) are good practice.

---

### Ethics, Privacy, and Regulation

- Human sequence data are **inherently identifying**, even when names are removed. Access control, secure storage, and appropriate consent are necessary.
- Research use, clinical use, and direct-to-consumer use have different regulatory frameworks, and requirements vary by country and institution. Clinical sequencing is typically performed in accredited laboratories with validated workflows and quality management.
- Return of incidental or secondary findings, data sharing, and use of data from populations with historical research harms raise ethical questions that should be addressed in study design and consent.
- Work with pathogen samples, toxin genes, or human-derived samples requires appropriate biosafety review and institutional approval.

---

### Conclusion

Next-generation sequencing reads enormous numbers of DNA or RNA molecules in parallel, turning biological questions about sequence, expression, structure, and modification into quantitative data. Short-read platforms provide high accuracy and low cost per base for counting and variant calling, while long-read platforms resolve repeats, structural variation, haplotypes, and full-length transcripts and can detect base modifications directly. Reliable results depend on careful library preparation, appropriate depth and design, unique indexing, rigorous quality control, well-chosen alignment or assembly strategies, and statistically sound analysis. Platform specifications, chemistries, and software evolve rapidly, so vendor documentation and current benchmarks should guide final protocol and analysis decisions.

---

**Related Topics**

- Sequencing library preparation chemistries and tagmentation
- Illumina, MGI, Element, and Ultima platform chemistries
- PacBio HiFi and Oxford Nanopore sequencing and basecalling
- Read alignment algorithms and the Burrows-Wheeler transform
- Variant calling, genotype likelihood models, and variant annotation
- De novo genome assembly and pangenome graphs
- RNA-seq experimental design and differential expression statistics
- Single-cell and spatial transcriptomics
- ChIP-seq, ATAC-seq, CUT&RUN, and methylation sequencing
- Metagenomics and 16S rRNA profiling
- Liquid biopsy, UMIs, and error-suppressed sequencing
- Clinical genomics, variant interpretation guidelines, and data privacy